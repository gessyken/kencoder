//
//  GitService.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import Foundation

/// Service pour les opérations Git basiques
class GitService {
    
    // MARK: - Git Status
    
    /// Récupère le statut Git d'un dossier
    /// - Parameter directory: Dossier du repository
    /// - Returns: Dictionnaire [fichier: statut]
    func getStatus(in directory: URL) -> [String: GitFileStatus] {
        let output = runGitCommand(["status", "--porcelain"], in: directory)
        
        var statuses: [String: GitFileStatus] = [:]
        
        let lines = output.components(separatedBy: .newlines)
        for line in lines where !line.isEmpty {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard trimmed.count > 3 else { continue }
            
            let statusCode = String(trimmed.prefix(2))
            let filePath = String(trimmed.dropFirst(3))
            
            let status = GitFileStatus.from(code: statusCode)
            statuses[filePath] = status
        }
        
        return statuses
    }
    
    /// Vérifie si un dossier est un repository Git
    /// - Parameter directory: Dossier à vérifier
    /// - Returns: true si c'est un repo Git
    func isGitRepository(_ directory: URL) -> Bool {
        let gitDir = directory.appendingPathComponent(".git")
        var isDirectory: ObjCBool = false
        return FileManager.default.fileExists(atPath: gitDir.path, isDirectory: &isDirectory) && isDirectory.boolValue
    }
    
    // MARK: - Git Operations
    
    /// Initialise un nouveau repository Git
    /// - Parameter directory: Dossier où initialiser
    /// - Returns: true si succès
    @discardableResult
    func initRepository(in directory: URL) -> Bool {
        let output = runGitCommand(["init"], in: directory)
        return output.contains("Initialized")
    }
    
    /// Ajoute des fichiers au staging
    /// - Parameters:
    ///   - files: Fichiers à ajouter (chemins relatifs)
    ///   - directory: Dossier du repository
    /// - Returns: true si succès
    @discardableResult
    func addFiles(_ files: [String], in directory: URL) -> Bool {
        var args = ["add"]
        args.append(contentsOf: files)
        
        let output = runGitCommand(args, in: directory)
        return !output.contains("error")
    }
    
    /// Créé un commit
    /// - Parameters:
    ///   - message: Message du commit
    ///   - directory: Dossier du repository
    /// - Returns: true si succès
    @discardableResult
    func commit(message: String, in directory: URL) -> Bool {
        let output = runGitCommand(["commit", "-m", message], in: directory)
        return output.contains("files changed") || output.contains("file changed") || output.contains("create mode")
    }
    
    /// Récupère le nom de la branche actuelle
    /// - Parameter directory: Dossier du repository
    /// - Returns: Nom de la branche
    func getCurrentBranch(in directory: URL) -> String? {
        let output = runGitCommand(["branch", "--show-current"], in: directory)
        let branch = output.trimmingCharacters(in: .whitespacesAndNewlines)
        return branch.isEmpty ? nil : branch
    }
    
    /// Récupère la liste des branches
    /// - Parameter directory: Dossier du repository
    /// - Returns: Liste des branches
    func getBranches(in directory: URL) -> [String] {
        let output = runGitCommand(["branch"], in: directory)
        return output
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespaces).replacingOccurrences(of: "* ", with: "") }
            .filter { !$0.isEmpty }
    }
    
    // MARK: - Private Methods
    
    /// Exécute une commande Git
    /// - Parameters:
    ///   - arguments: Arguments de la commande
    ///   - directory: Dossier de travail
    /// - Returns: Sortie de la commande
    private func runGitCommand(_ arguments: [String], in directory: URL) -> String {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/git")
        process.arguments = arguments
        process.currentDirectoryURL = directory
        
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        
        do {
            try process.run()
            process.waitUntilExit()
            
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            return String(data: data, encoding: .utf8) ?? ""
        } catch {
            print("❌ Erreur Git: \(error)")
            return ""
        }
    }
}

// MARK: - Git File Status

/// Statut d'un fichier dans Git
enum GitFileStatus: String {
    case untracked = "??"
    case modified = "M"
    case added = "A"
    case deleted = "D"
    case renamed = "R"
    case copied = "C"
    case updated = "U"
    case unmodified = " "
    
    static func from(code: String) -> GitFileStatus {
        let trimmed = code.trimmingCharacters(in: .whitespaces)
        switch trimmed {
        case "??": return .untracked
        case "M", " M", "M ": return .modified
        case "A", " A": return .added
        case "D", " D": return .deleted
        case "R": return .renamed
        case "C": return .copied
        case "U": return .updated
        default: return .unmodified
        }
    }
    
    var displayName: String {
        switch self {
        case .untracked: return "Non suivi"
        case .modified: return "Modifié"
        case .added: return "Ajouté"
        case .deleted: return "Supprimé"
        case .renamed: return "Renommé"
        case .copied: return "Copié"
        case .updated: return "Mis à jour"
        case .unmodified: return "Non modifié"
        }
    }
    
    var icon: String {
        switch self {
        case .untracked: return "questionmark.circle"
        case .modified: return "pencil.circle"
        case .added: return "plus.circle"
        case .deleted: return "minus.circle"
        case .renamed: return "arrow.triangle.2.circlepath"
        case .copied: return "doc.on.doc"
        case .updated: return "arrow.up.circle"
        case .unmodified: return "checkmark.circle"
        }
    }
}

