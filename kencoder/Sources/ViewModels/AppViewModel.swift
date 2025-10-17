//
//  AppViewModel.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import SwiftUI
import Combine

/// ViewModel principal de l'application
/// Gère l'état global et la coordination entre les services
class AppViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    /// Service de gestion des fichiers
    @Published var fileService: FileService
    
    /// Documents ouverts (pour le système d'onglets - à implémenter plus tard)
    @Published var openDocuments: [FileDocument] = []
    
    /// Document actuellement actif
    @Published var activeDocument: FileDocument?
    
    /// Indique si l'éditeur doit être visible (vs welcome screen)
    @Published var showEditor: Bool = false
    
    /// Dossier du projet ouvert (optionnel)
    @Published var projectFolder: URL?
    
    // MARK: - Private Properties
    
    private var cancellables = Set<AnyCancellable>()
    private let sessionManager = SessionManager()
    
    // MARK: - Initialization
    
    init() {
        self.fileService = FileService()
        setupObservers()
        restoreSession()
    }
    
    deinit {
        saveSession()
    }
    
    // MARK: - Public Methods
    
    /// Crée un nouveau fichier vide
    func createNewFile() {
        let newDoc = FileDocument()
        openDocuments.append(newDoc)
        activeDocument = newDoc
        showEditor = true
    }
    
    /// Ouvre un fichier via dialogue de sélection
    func openFile() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if let url = self.fileService.openFile() {
                self.openDocumentFromURL(url)
            }
        }
    }
    
    /// Ouvre plusieurs fichiers
    func openFiles() {
        let urls = fileService.openFiles()
        for url in urls {
            openDocumentFromURL(url)
        }
    }
    
    /// Ouvre un document depuis une URL
    /// - Parameter url: URL du fichier
    func openDocumentFromURL(_ url: URL) {
        do {
            let content = try fileService.readFile(from: url)
            let document = FileDocument(url: url, content: content, isDirty: false)
            
            // Vérifier si le document est déjà ouvert
            if let existingDoc = openDocuments.first(where: { $0.url == url }) {
                activeDocument = existingDoc
            } else {
                openDocuments.append(document)
                activeDocument = document
            }
            
            showEditor = true
        } catch {
            print("Erreur lors de l'ouverture du fichier: \(error)")
        }
    }
    
    /// Ouvre un dossier de projet
    func openFolder() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if let url = self.fileService.openFolder() {
                self.projectFolder = url
                self.showEditor = true
                print("📂 Dossier de projet ouvert: \(url.path)")
                
                // Charger automatiquement les fichiers du dossier
                self.loadFilesFromProjectFolder()
            }
        }
    }
    
    /// Charge les fichiers depuis le dossier de projet
    private func loadFilesFromProjectFolder() {
        guard let folder = projectFolder else { return }
        
        do {
            let fileManager = FileManager.default
            let files = try fileManager.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
            
            // Filtrer pour ne garder que les fichiers (pas les dossiers)
            let regularFiles = files.filter { url in
                var isDirectory: ObjCBool = false
                fileManager.fileExists(atPath: url.path, isDirectory: &isDirectory)
                return !isDirectory.boolValue
            }
            
            print("📄 \(regularFiles.count) fichier(s) trouvé(s) dans le dossier")
            
            // Ouvrir automatiquement le premier fichier si disponible
            if let firstFile = regularFiles.first {
                print("🔄 Ouverture automatique du premier fichier: \(firstFile.lastPathComponent)")
                openDocumentFromURL(firstFile)
            }
            
        } catch {
            print("⚠️ Erreur lors de la lecture du dossier: \(error)")
        }
    }
    
    /// Sauvegarde le document actif
    func saveActiveDocument() {
        guard let document = activeDocument else { return }
        
        if let url = document.url {
            // Sauvegarde normale
            do {
                try fileService.writeFile(to: url, content: document.content)
                updateDocument(document, isDirty: false)
            } catch {
                print("Erreur lors de la sauvegarde: \(error)")
            }
        } else {
            // Sauvegarde sous...
            saveActiveDocumentAs()
        }
    }
    
    /// Sauvegarde le document actif sous un nouveau nom
    func saveActiveDocumentAs() {
        guard let document = activeDocument else { return }
        
        if let url = fileService.saveFileAs(content: document.content) {
            updateDocument(document, url: url, isDirty: false)
        }
    }
    
    /// Ferme un document
    /// - Parameter document: Document à fermer
    func closeDocument(_ document: FileDocument) {
        // TODO: Vérifier si le document est modifié et demander confirmation
        openDocuments.removeAll { $0.id == document.id }
        
        if activeDocument?.id == document.id {
            activeDocument = openDocuments.first
        }
        
        if openDocuments.isEmpty {
            showEditor = false
        }
    }
    
    /// Met à jour un document existant
    private func updateDocument(_ document: FileDocument, url: URL? = nil, content: String? = nil, isDirty: Bool? = nil) {
        guard let index = openDocuments.firstIndex(where: { $0.id == document.id }) else {
            return
        }
        
        var updatedDoc = openDocuments[index]
        
        if let url = url {
            updatedDoc.url = url
        }
        if let content = content {
            updatedDoc.content = content
        }
        if let isDirty = isDirty {
            updatedDoc.isDirty = isDirty
        }
        
        openDocuments[index] = updatedDoc
        
        if activeDocument?.id == document.id {
            activeDocument = updatedDoc
        }
    }
    
    /// Marque le document actif comme modifié
    func markActiveDocumentDirty() {
        guard let document = activeDocument else { return }
        updateDocument(document, isDirty: true)
    }
    
    // MARK: - Private Methods
    
    /// Configure les observers pour les changements de FileService
    private func setupObservers() {
        // Observer les changements du FileService
        fileService.$currentFile
            .sink { _ in
                // Réactions aux changements de fichier
            }
            .store(in: &cancellables)
        
        // Sauvegarder la session quand les documents changent
        $openDocuments
            .debounce(for: .seconds(1), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.saveSession()
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Session Management
    
    /// Sauvegarde la session actuelle
    func saveSession() {
        sessionManager.saveSession(
            openDocuments: openDocuments,
            activeDocument: activeDocument,
            projectFolder: projectFolder
        )
    }
    
    /// Restaure la session précédente
    func restoreSession() {
        guard let sessionState = sessionManager.restoreSession() else {
            return
        }
        
        // Restaurer les documents
        let documents = sessionManager.loadDocumentsFromSession(sessionState)
        if !documents.isEmpty {
            openDocuments = documents
            
            // Restaurer le document actif
            if let activeIndex = sessionState.activeFileIndex,
               activeIndex < documents.count {
                activeDocument = documents[activeIndex]
            } else {
                activeDocument = documents.first
            }
            
            showEditor = true
        }
        
        // Restaurer le dossier projet
        if let projectFolder = sessionManager.getProjectFolder(from: sessionState) {
            self.projectFolder = projectFolder
        }
    }
    
    /// Efface la session sauvegardée
    func clearSession() {
        sessionManager.clearSession()
    }
}

