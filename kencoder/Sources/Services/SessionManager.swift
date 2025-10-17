//
//  SessionManager.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation

/// Gestionnaire de session pour sauvegarder et restaurer l'état de l'application
class SessionManager {
    
    // MARK: - Constants
    
    private enum UserDefaultsKeys {
        static let openFiles = "kencoder.session.openFiles"
        static let activeFileIndex = "kencoder.session.activeFileIndex"
        static let projectFolder = "kencoder.session.projectFolder"
        static let windowFrame = "kencoder.session.windowFrame"
    }
    
    // MARK: - Session State
    
    /// État de session à sauvegarder
    struct SessionState: Codable {
        var openFilePaths: [String]
        var activeFileIndex: Int?
        var projectFolderPath: String?
        
        init(openFilePaths: [String] = [], activeFileIndex: Int? = nil, projectFolderPath: String? = nil) {
            self.openFilePaths = openFilePaths
            self.activeFileIndex = activeFileIndex
            self.projectFolderPath = projectFolderPath
        }
    }
    
    // MARK: - Public Methods
    
    /// Sauvegarde l'état de session actuel
    /// - Parameters:
    ///   - openDocuments: Documents actuellement ouverts
    ///   - activeDocument: Document actuellement actif
    ///   - projectFolder: Dossier du projet (optionnel)
    func saveSession(openDocuments: [FileDocument], activeDocument: FileDocument?, projectFolder: URL?) {
        // Extraire les chemins des fichiers ouverts
        let filePaths = openDocuments.compactMap { $0.url?.path }
        
        // Trouver l'index du fichier actif
        let activeIndex = activeDocument.flatMap { activeDoc in
            openDocuments.firstIndex(where: { $0.id == activeDoc.id })
        }
        
        // Créer l'état de session
        let sessionState = SessionState(
            openFilePaths: filePaths,
            activeFileIndex: activeIndex,
            projectFolderPath: projectFolder?.path
        )
        
        // Encoder et sauvegarder
        if let encoded = try? JSONEncoder().encode(sessionState) {
            UserDefaults.standard.set(encoded, forKey: UserDefaultsKeys.openFiles)
        }
        
        print("💾 Session sauvegardée: \(filePaths.count) fichier(s)")
    }
    
    /// Restaure l'état de session précédent
    /// - Returns: État de session restauré, ou nil si aucune session à restaurer
    func restoreSession() -> SessionState? {
        guard let data = UserDefaults.standard.data(forKey: UserDefaultsKeys.openFiles),
              let sessionState = try? JSONDecoder().decode(SessionState.self, from: data) else {
            print("ℹ️ Aucune session à restaurer")
            return nil
        }
        
        print("📂 Session restaurée: \(sessionState.openFilePaths.count) fichier(s)")
        return sessionState
    }
    
    /// Efface la session sauvegardée
    func clearSession() {
        UserDefaults.standard.removeObject(forKey: UserDefaultsKeys.openFiles)
        print("🗑️ Session effacée")
    }
    
    /// Charge les documents depuis l'état de session
    /// - Parameter sessionState: État de session
    /// - Returns: Tableau de FileDocument restaurés
    func loadDocumentsFromSession(_ sessionState: SessionState) -> [FileDocument] {
        var documents: [FileDocument] = []
        
        for filePath in sessionState.openFilePaths {
            let url = URL(fileURLWithPath: filePath)
            
            // Vérifier que le fichier existe toujours
            guard FileManager.default.fileExists(atPath: filePath) else {
                print("⚠️ Fichier introuvable, ignoré: \(filePath)")
                continue
            }
            
            do {
                // Charger le contenu
                let content = try String(contentsOf: url, encoding: .utf8)
                let document = FileDocument(url: url, content: content, isDirty: false)
                documents.append(document)
            } catch {
                print("⚠️ Erreur lors du chargement de \(filePath): \(error)")
            }
        }
        
        return documents
    }
    
    /// Récupère le dossier de projet depuis la session
    /// - Parameter sessionState: État de session
    /// - Returns: URL du dossier projet, ou nil
    func getProjectFolder(from sessionState: SessionState) -> URL? {
        guard let path = sessionState.projectFolderPath else {
            return nil
        }
        
        let url = URL(fileURLWithPath: path)
        
        // Vérifier que le dossier existe toujours
        var isDirectory: ObjCBool = false
        guard FileManager.default.fileExists(atPath: path, isDirectory: &isDirectory),
              isDirectory.boolValue else {
            print("⚠️ Dossier projet introuvable: \(path)")
            return nil
        }
        
        return url
    }
}

