//
//  SidebarView.swift
//  GeminiDesktop
//
//  Created by Gemini CLI on 2025-12-15.
//

import SwiftUI

struct SidebarView: View {
    @Binding var coordinator: AppCoordinator

    var body: some View {
        VStack(spacing: 12) {
            ForEach(AIService.allCases) { service in
                Button(action: {
                    coordinator.switchToService(service)
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: service.iconName)
                            .font(.system(size: 20))
                        Text(service.name)
                            .font(.caption)
                            .fontWeight(.medium)
                    }
                    .frame(width: 60, height: 60)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .background(coordinator.currentService == service ? Color.accentColor.opacity(0.2) : Color.clear)
                .cornerRadius(8)
                .help("Switch to \(service.name)")
            }
            
            Spacer()
        }
        .padding(.top, 20)
        .padding(.horizontal, 8)
        .frame(width: 80)
        .background(Color(NSColor.windowBackgroundColor))
        .overlay(
            Rectangle()
                .frame(width: 1)
                .foregroundColor(Color(NSColor.separatorColor)),
            alignment: .trailing
        )
    }
}
