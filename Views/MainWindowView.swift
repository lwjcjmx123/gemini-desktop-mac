//
//  MainWindowContent.swift
//  GeminiDesktop
//
//  Created by alexcding on 2025-12-13.
//

import SwiftUI
import AppKit

struct MainWindowView: View {
    @Binding var coordinator: AppCoordinator
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        HStack(spacing: 0) {
            SidebarView(coordinator: $coordinator)
            
            GeminiWebView(webView: coordinator.webView)
        }
        .onAppear {
            coordinator.openWindowAction = { id in
                openWindow(id: id)
            }
        }
        .toolbar {
            if coordinator.canGoBack {
                ToolbarItem(placement: .navigation) {
                    Button {
                        coordinator.goBack()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                    .help("Back")
                }
            }

            ToolbarItem(placement: .principal) {
                // We can put the title or current service name here if we want
                // For now, let's keep it empty or show the service name
                Text(coordinator.currentService.name)
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            ToolbarItem(placement: .primaryAction) {
                Button {
                    minimizeToPrompt()
                } label: {
                    Image(systemName: "arrow.down.right.and.arrow.up.left")
                }
                .help("Minimize to Prompt Panel")
            }
        }
    }

    private func minimizeToPrompt() {
        // Close main window and show chat bar
        if let window = NSApp.windows.first(where: { $0.identifier?.rawValue == AppCoordinator.Constants.mainWindowIdentifier || $0.title == AppCoordinator.Constants.mainWindowTitle }) {
            if !(window is NSPanel) {
                window.orderOut(nil)
            }
        }
        coordinator.showChatBar()
    }
}