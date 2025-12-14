//
//  AIService.swift
//  GeminiDesktop
//
//  Created by Gemini CLI on 2025-12-15.
//

import Foundation

enum AIService: String, CaseIterable, Identifiable {
    case gemini
    case chatgpt
    case claude

    var id: String { rawValue }

    var name: String {
        switch self {
        case .gemini: return "Gemini"
        case .chatgpt: return "ChatGPT"
        case .claude: return "Claude"
        }
    }

    var url: URL {
        switch self {
        case .gemini: return URL(string: "https://gemini.google.com/app")!
        case .chatgpt: return URL(string: "https://chatgpt.com")!
        case .claude: return URL(string: "https://claude.ai")!
        }
    }

    var host: String {
        return url.host ?? ""
    }
    
    // For determining if we are "at home" (root of the app)
    var homePath: String {
        switch self {
        case .gemini: return "/app"
        case .chatgpt: return "/"
        case .claude: return "/" // or /chats
        }
    }
    
    var iconName: String {
        switch self {
        case .gemini: return "sparkles"
        case .chatgpt: return "message.fill" 
        case .claude: return "brain.head.profile"
        }
    }
}
