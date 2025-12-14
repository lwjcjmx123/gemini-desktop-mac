# Gemini Desktop for macOS

## Project Overview
Gemini Desktop is an unofficial, native macOS wrapper for the Google Gemini web application (`https://gemini.google.com/app`). It provides a seamless desktop experience with system-level integrations like a global hotkey and a floating chat bar, while relying on the official web interface for core AI functionality.

**Key Features:**
*   **Floating Chat Bar:** A quick-access overlay window for instant queries.
*   **Global Hotkey:** Configurable keyboard shortcut to toggle the chat bar from anywhere.
*   **Native Integration:** macOS menu bar app, dock icon control, and file download management.
*   **Privacy Focused:** Direct connection to Google's servers via standard WebKit; no credential interception.

## Tech Stack
*   **Language:** Swift
*   **UI Framework:** SwiftUI, AppKit
*   **Web Engine:** WebKit (`WKWebView`)
*   **Dependencies:** `KeyboardShortcuts` (Swift Package Manager)

## Architecture

The application follows a Coordinator pattern to manage window state and the shared WebView instance.

### Core Components

*   **`App/GeminiDesktopApp.swift`**: The main entry point. Sets up the application lifecycle, menu bar extra, and global keyboard shortcuts.
*   **`Coordinators/AppCoordinator.swift`**: The central brain of the app.
    *   Manages the singleton `WKWebView` instance.
    *   Handles navigation logic (Back, Forward, Home, Reload).
    *   Controls window visibility (toggling between the main window and the floating chat bar).
    *   Manages zoom levels and user preferences.
*   **`Views/GeminiWebView.swift`**: A `NSViewRepresentable` wrapper around `WKWebView`.
    *   Includes a `Coordinator` class acting as `WKNavigationDelegate`, `WKUIDelegate`, and `WKDownloadDelegate`.
    *   Handles file downloads, JavaScript alerts/prompts, and media capture permissions.
    *   Dynamically attaches the `WKWebView` to the active window to support the "floating" vs. "main window" modes.
*   **`Views/`**: Contains SwiftUI views for the main window (`MainWindowView`), chat bar (`ChatBarView`), settings (`SettingsView`), and menu bar (`MenuBarView`).

### Window Management
The app switches between two modes:
1.  **Main Window:** A standard macOS window for full browsing.
2.  **Chat Bar:** A floating panel (`NSPanel`) for quick interactions.

*Crucially, the `WKWebView` instance is reparented between these two view hierarchies depending on which one is active, preserving the session state.*

## Building and Running

### Prerequisites
*   macOS (Recent version)
*   Xcode 15+

### Steps
1.  **Open Project:**
    Open `GeminiDesktop.xcodeproj` in Xcode.
2.  **Dependencies:**
    Xcode should automatically resolve the `KeyboardShortcuts` package. If not, go to `File > Packages > Resolve Package Versions`.
3.  **Build & Run:**
    Select the `GeminiDesktop` scheme and press `Cmd + R`.

### Distribution
A script is provided to package the application into a DMG file.
```bash
./scripts/create-dmg.sh
```
*Note: The script expects the built application to be located at `$HOME/Downloads/GeminiDesktop/Gemini Desktop.app`.*

## Development Conventions
*   **Style:** Idiomatic Swift and SwiftUI.
*   **State Management:** `AppCoordinator` is the primary source of truth, marked with `@Observable` (Observation framework).
*   **WebView Configuration:**
    *   User Agent is spoofed to appear as Safari on macOS to ensure the best compatibility with the Gemini web app.
    *   Downloads are routed to the user's Downloads directory with automatic renaming for duplicates.
