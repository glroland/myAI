# Claude Code Project Guidelines: AI Audio Sidebar

## Spec-Driven Workflow
The `spec/` folder holds the living requirements — it is the source of truth; code follows specs, never the reverse. New features are defined by cloning `spec/00_TEMPLATE.md` to `spec/NN_<feature>.md`. Work flows through four skills, each consuming the previous one's artifact in `spec/_work/`:
1. `/spec-rationalize` — audit all specs for conflicts, ambiguities, gaps
2. `/spec-gap` — diff specs vs. codebase → `implementation-request.md`
3. `/spec-plan` — technical plan for the request → `implementation-plan.md`
4. `/spec-implement` — execute the plan (the only skill that writes code), then archive the cycle
Do not implement spec'd features outside this pipeline unless the user explicitly asks.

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
