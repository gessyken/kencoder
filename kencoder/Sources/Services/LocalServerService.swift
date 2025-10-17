//
//  LocalServerService.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation
import Combine

/// Service pour gérer un serveur HTTP local simple
class LocalServerService: ObservableObject {
    
    @Published var isRunning = false
    @Published var serverURL: URL?
    
    private var serverProcess: Process?
    
    // MARK: - Public Methods
    
    /// Démarre un serveur HTTP local dans un dossier
    /// - Parameter directory: Dossier à servir
    /// - Parameter port: Port (par défaut 8000)
    func startServer(in directory: URL, port: Int = 8000) {
        guard !isRunning else {
            print("⚠️ Serveur déjà en cours d'exécution")
            return
        }
        
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
        process.arguments = ["-m", "http.server", "\(port)", "--directory", directory.path]
        
        // Rediriger la sortie
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        
        do {
            try process.run()
            serverProcess = process
            isRunning = true
            serverURL = URL(string: "http://localhost:\(port)")
            
            print("✅ Serveur HTTP démarré sur le port \(port)")
            print("📂 Dossier servi: \(directory.path)")
            print("🌐 URL: http://localhost:\(port)")
            
        } catch {
            print("❌ Erreur lors du démarrage du serveur: \(error)")
        }
    }
    
    /// Arrête le serveur HTTP local
    func stopServer() {
        guard let process = serverProcess, isRunning else {
            return
        }
        
        process.terminate()
        serverProcess = nil
        isRunning = false
        serverURL = nil
        
        print("🛑 Serveur HTTP arrêté")
    }
    
    /// Redémarre le serveur
    func restartServer(in directory: URL, port: Int = 8000) {
        stopServer()
        
        // Attendre un peu avant de redémarrer
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.startServer(in: directory, port: port)
        }
    }
    
    deinit {
        stopServer()
    }
}

