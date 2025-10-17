//
//  HTMLPreviewView.swift
//  kencoder
//
//  Created by Cursor AI on 17/10/2025.
//

import SwiftUI
import WebKit

/// Vue de prévisualisation HTML live avec WKWebView
struct HTMLPreviewView: View {
    @Binding var htmlContent: String
    @State private var isRefreshing = false
    let baseURL: URL?
    
    var body: some View {
        VStack(spacing: 0) {
            // Barre d'outils du preview
            HStack {
                Label("Aperçu HTML", systemImage: "eye.fill")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(KenCoderTheme.foreground)
                
                Spacer()
                
                // Bouton refresh
                Button(action: refreshPreview) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 14))
                        .foregroundColor(isRefreshing ? KenCoderTheme.accent : KenCoderTheme.lineNumber)
                        .rotationEffect(.degrees(isRefreshing ? 360 : 0))
                }
                .buttonStyle(PlainButtonStyle())
                .help("Actualiser l'aperçu")
                
                // Bouton ouvrir dans navigateur
                Button(action: openInBrowser) {
                    Image(systemName: "safari")
                        .font(.system(size: 14))
                        .foregroundColor(KenCoderTheme.lineNumber)
                }
                .buttonStyle(PlainButtonStyle())
                .help("Ouvrir dans Safari")
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(KenCoderTheme.gutter)
            
            Divider()
                .background(Color(hex: "253340"))
            
            // WebView
            WebView(htmlContent: htmlContent, baseURL: baseURL)
                .background(Color.white)
        }
    }
    
    /// Actualise l'aperçu
    private func refreshPreview() {
        withAnimation(.linear(duration: 0.5)) {
            isRefreshing = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isRefreshing = false
        }
    }
    
    /// Ouvre le contenu dans Safari
    private func openInBrowser() {
        // Créer un fichier temporaire
        let tempDir = FileManager.default.temporaryDirectory
        let tempFile = tempDir.appendingPathComponent("preview.html")
        
        do {
            try htmlContent.write(to: tempFile, atomically: true, encoding: .utf8)
            NSWorkspace.shared.open(tempFile)
        } catch {
            print("Erreur lors de l'ouverture dans Safari: \(error)")
        }
    }
}

/// Wrapper SwiftUI pour WKWebView
struct WebView: NSViewRepresentable {
    let htmlContent: String
    let baseURL: URL?
    
    func makeNSView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.preferences.setValue(true, forKey: "developerExtrasEnabled")
        
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        
        return webView
    }
    
    func updateNSView(_ webView: WKWebView, context: Context) {
        // Charger le contenu HTML
        if let baseURL = baseURL {
            webView.loadHTMLString(htmlContent, baseURL: baseURL)
        } else {
            webView.loadHTMLString(htmlContent, baseURL: nil)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // Injecter du CSS pour le scrollbar (optionnel)
            let js = """
            document.body.style.margin = '16px';
            document.body.style.fontFamily = '-apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif';
            """
            webView.evaluateJavaScript(js)
        }
    }
}

#Preview {
    HTMLPreviewView(
        htmlContent: .constant("""
        <!DOCTYPE html>
        <html>
        <head>
            <title>Test Preview</title>
            <style>
                body { font-family: sans-serif; padding: 20px; }
                h1 { color: #59C2FF; }
            </style>
        </head>
        <body>
            <h1>Aperçu HTML en direct</h1>
            <p>Ceci est un aperçu du contenu HTML.</p>
        </body>
        </html>
        """),
        baseURL: nil
    )
    .frame(width: 600, height: 400)
}

