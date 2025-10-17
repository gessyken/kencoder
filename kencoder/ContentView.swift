//
//  ContentView.swift
//  kencoder
//
//  Created by Aurel KENNE on 17/10/2025.
//

import SwiftUI

/// Vue principale de l'application KenCoder
/// Sert de conteneur pour la navigation et l'état global de l'app
struct ContentView: View {
    @StateObject private var viewModel = AppViewModel()
    
    var body: some View {
        ZStack {
            if viewModel.showEditor {
                // Afficher l'éditeur principal avec sidebar et onglets
                MainEditorView(viewModel: viewModel)
                    .transition(.opacity)
            } else {
                // Afficher la page d'accueil
                WelcomeView(viewModel: viewModel)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.showEditor)
    }
}

#Preview {
    ContentView()
}
