# Claude Code Project Guidelines: AI Audio Sidebar

## Tech Stack & Architecture
- **Language**: Swift 6, macOS SDK (Targeting macOS 14+)
- **UI Framework**: SwiftUI embedded inside an AppKit `NSWindow` lifecycle
- **Dependencies**: `sindresorhus/KeyboardShortcuts` (Managed strictly via SPM)
- **LLM Endpoint**: OpenAI API via streaming native `URLSession` (No heavy third-party AI wrappers)

## Rigid Architecture Commands
- Never display a Dock Icon (`LSUIElement` must stay active).
- Never allow the sidebar window to lose visibility across Spaces. Always use `.canJoinAllSpaces` and `.fullScreenAuxiliary`.
- Handle microphone and transcription permissions gracefully via async/await permission blocks; do not let the app crash on first launch.

## Command Primitives
- **Build**: `xcodebuild -scheme AIAudioSidebar -configuration Debug`
- **Test**: `xcodebuild test -scheme AIAudioSidebarTests`
- **Format**: `swift format` (if installed)
