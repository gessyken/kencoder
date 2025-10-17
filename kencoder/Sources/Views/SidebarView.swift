//
//  SidebarView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI

/// Sidebar affichant l'arborescence du projet
struct SidebarView: View {
    @ObservedObject var viewModel: AppViewModel
    @State private var fileTree: [FileTreeNode] = []
    @State private var expandedFolders: Set<String> = []
    
    var body: some View {
        VStack(spacing: 0) {
            // En-tête
            HStack {
                Text(viewModel.projectFolder?.lastPathComponent ?? "EXPLORATEUR")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(KenCoderTheme.lineNumber)
                    .textCase(.uppercase)
                
                Spacer()
                
                if viewModel.projectFolder != nil {
                    Button(action: {
                        viewModel.projectFolder = nil
                        fileTree = []
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 10))
                            .foregroundColor(KenCoderTheme.lineNumber)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(KenCoderTheme.gutter)
            
            Divider()
                .background(Color(hex: "253340"))
            
            // Arborescence de fichiers
            if let projectFolder = viewModel.projectFolder {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        ForEach(fileTree) { node in
                            FileTreeRow(
                                node: node,
                                level: 0,
                                expandedFolders: $expandedFolders,
                                onSelectFile: { url in
                                    viewModel.openDocumentFromURL(url)
                                }
                            )
                        }
                    }
                    .padding(.vertical, 4)
                }
                .onAppear {
                    loadFileTree(from: projectFolder)
                }
            } else {
                // Message quand aucun projet ouvert
                VStack(spacing: 16) {
                    Spacer()
                    
                    Image(systemName: "folder.badge.questionmark")
                        .font(.system(size: 48))
                        .foregroundColor(KenCoderTheme.lineNumber)
                    
                    Text("Aucun dossier ouvert")
                        .font(.system(size: 13))
                        .foregroundColor(KenCoderTheme.foreground)
                    
                    Button("Ouvrir un dossier") {
                        viewModel.openFolder()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(KenCoderTheme.accent)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(minWidth: 200, idealWidth: 250, maxWidth: 400)
        .background(KenCoderTheme.gutter)
    }
    
    /// Charge l'arborescence de fichiers depuis un dossier
    private func loadFileTree(from folder: URL) {
        do {
            let contents = try FileManager.default.contentsOfDirectory(
                at: folder,
                includingPropertiesForKeys: [.isDirectoryKey],
                options: [.skipsHiddenFiles]
            )
            
            fileTree = contents.compactMap { url -> FileTreeNode? in
                let isDirectory = (try? url.resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory ?? false
                return FileTreeNode(url: url, isDirectory: isDirectory)
            }.sorted { node1, node2 in
                // Dossiers en premier, puis fichiers alphabétiquement
                if node1.isDirectory != node2.isDirectory {
                    return node1.isDirectory
                }
                return node1.name.localizedCaseInsensitiveCompare(node2.name) == .orderedAscending
            }
        } catch {
            print("Erreur lors du chargement de l'arborescence: \(error)")
        }
    }
}

/// Nœud de l'arborescence de fichiers
struct FileTreeNode: Identifiable {
    let id = UUID()
    let url: URL
    let isDirectory: Bool
    var children: [FileTreeNode]?
    
    var name: String {
        url.lastPathComponent
    }
    
    init(url: URL, isDirectory: Bool) {
        self.url = url
        self.isDirectory = isDirectory
        
        if isDirectory {
            // Charger les enfants si c'est un dossier
            do {
                let contents = try FileManager.default.contentsOfDirectory(
                    at: url,
                    includingPropertiesForKeys: [.isDirectoryKey],
                    options: [.skipsHiddenFiles]
                )
                
                self.children = contents.compactMap { childURL -> FileTreeNode? in
                    let childIsDirectory = (try? childURL.resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory ?? false
                    return FileTreeNode(url: childURL, isDirectory: childIsDirectory)
                }.sorted { node1, node2 in
                    if node1.isDirectory != node2.isDirectory {
                        return node1.isDirectory
                    }
                    return node1.name.localizedCaseInsensitiveCompare(node2.name) == .orderedAscending
                }
            } catch {
                self.children = []
            }
        } else {
            self.children = nil
        }
    }
}

/// Ligne de l'arborescence de fichiers
struct FileTreeRow: View {
    let node: FileTreeNode
    let level: Int
    @Binding var expandedFolders: Set<String>
    let onSelectFile: (URL) -> Void
    
    @State private var isHovering = false
    
    private var isExpanded: Bool {
        expandedFolders.contains(node.url.path)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Ligne actuelle
            HStack(spacing: 4) {
                // Indentation
                Rectangle()
                    .fill(Color.clear)
                    .frame(width: CGFloat(level * 16))
                
                // Icône expand/collapse pour dossiers
                if node.isDirectory {
                    Button(action: {
                        toggleExpansion()
                    }) {
                        Image(systemName: isExpanded ? "chevron.down" : "chevron.right")
                            .font(.system(size: 10))
                            .foregroundColor(KenCoderTheme.lineNumber)
                            .frame(width: 12)
                    }
                    .buttonStyle(PlainButtonStyle())
                } else {
                    Rectangle()
                        .fill(Color.clear)
                        .frame(width: 12)
                }
                
                // Icône de fichier/dossier
                Image(systemName: node.isDirectory ? "folder.fill" : "doc.text.fill")
                    .font(.system(size: 12))
                    .foregroundColor(node.isDirectory ? KenCoderTheme.accent : KenCoderTheme.lineNumber)
                
                // Nom
                Text(node.name)
                    .font(.system(size: 12))
                    .foregroundColor(KenCoderTheme.foreground)
                    .lineLimit(1)
                
                Spacer()
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(isHovering ? Color(hex: "1C2433") : Color.clear)
            .contentShape(Rectangle())
            .onTapGesture {
                if node.isDirectory {
                    toggleExpansion()
                } else {
                    onSelectFile(node.url)
                }
            }
            .onHover { hovering in
                isHovering = hovering
            }
            
            // Enfants si dossier expansé
            if node.isDirectory && isExpanded, let children = node.children {
                ForEach(children) { child in
                    FileTreeRow(
                        node: child,
                        level: level + 1,
                        expandedFolders: $expandedFolders,
                        onSelectFile: onSelectFile
                    )
                }
            }
        }
    }
    
    private func toggleExpansion() {
        if isExpanded {
            expandedFolders.remove(node.url.path)
        } else {
            expandedFolders.insert(node.url.path)
        }
    }
}

#Preview {
    SidebarView(viewModel: {
        let vm = AppViewModel()
        vm.projectFolder = URL(fileURLWithPath: "/tmp")
        return vm
    }())
}

