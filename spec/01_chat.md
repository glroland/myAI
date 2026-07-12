# Developer Specification: AI Audio Sidebar App for macOS

## 1. Project Intent
A lightweight, fast, stealthy native macOS application built with Swift. It provides a real-time, voice-to-text pipeline to an OpenAI-compatible LLM API, displaying responses inside a translucent chat-bubble sidebar. 
* **Zero Audio Output:** The app has NO text-to-speech capabilities. It is strictly a visual text display engine.
* **Meeting Deconfliction:** The user must be able to hold down a key to record and pass audio to the app without having their voice leak into active background web meetings (Zoom, Meet, Teams, WebEx).

---

## 2. System Architecture & Lifecycle

### 2.1 Agent Mode Configuration
* **No Dock Icon:** Set `LSUIElement` to `YES` in `Info.plist`. The app must not appear in the macOS Dock or the `Cmd + Tab` app switcher.
* **Menu Bar Entry:** Use `NSStatusItem` and `NSStatusBar` to place a simple icon in the system menu bar. This menu provides basic configurations: "Settings/Hotkeys", "Clear Chat History", and "Quit".

### 2.2 Window Architecture (`NSWindow` + `SwiftUI`)
* **Sidebar Geometry:** A borderless vertical panel permanently anchored to the rightmost edge of the primary display (`NSScreen.main`). 
* **Dimensions:** Width fixed at approximately `400px`. Height occupies `100%` of the available screen height.
* **Window Properties:**
  * No standard window title bar, window controls (close/minimize), or window shadows.
  * `backgroundColor = .clear`
  * `level = .floating` (Keeps the sidebar layered on top of other full-screen applications and web meeting browser tabs).
* **Translucency (Vibrancy):** Wrap the window contents inside an AppKit `NSVisualEffectView`. Configure it with a system material (e.g., `.hudWindow` or `.sidebar`) to match native macOS dark/light blurred backgrounds.

---

## 3. UI/UX Features & Layout

### 3.1 Transparent Bubble Chat View
Inside the translucent window, build a SwiftUI vertical scrolling view containing a conversational chat structure:

* **User Prompt Bubbles:** 
  * Right-aligned layout.
  * Solid background tint (e.g., system blue accent color) with sharp text contrast.
  * Rounded corners with explicit text margins.
* **AI Response Bubbles:** 
  * Left-aligned layout.
  * Translucent contrast background color (e.g., highly transparent gray) to guarantee text readability against moving video elements behind the sidebar.
* **Typing/Recording State:**
  * While the user is holding down the key to record, show a clear visual indicator (e.g., a pulsating microphone ring or live text stream placeholder).
  * While waiting for the LLM to reply, show a clean, native scrolling typing indicator.

---

## 4. Hardware Interaction & Audio Routing

### 4.1 Global Hotkeys
Integrate the following behaviors using open-source Swift packages (`sindresorhus/KeyboardShortcuts` or `soffes/HotKey`):
1. **Shortcut A (Toggle Visibility):** A configurable keyboard shortcut (e.g., `Cmd + Option + Space`) that toggles the sidebar window between fully hidden and visible.
2. **Shortcut B (Push-to-Talk Recording):** A global event tap that tracks a modifier key (e.g., holding down the `Right Option` key) while the sidebar is open.

### 4.2 Push-to-Talk Mechanic & Meeting Mute Execution
To prevent voice overlap with active web meetings running simultaneously on the machine, implement **Option A** as the primary solution:

* **Option A (App-Level Mute Toggling via AppleScript):**
  * **On Key Down:** `AVAudioEngine` begins pulling raw PCM audio frames from the default system microphone. Simultaneously, fire an asynchronous AppleScript or Accessibility API command to automatically mute active meeting applications (e.g., sending a global mute macro to Zoom or Microsoft Teams).
  * **On Key Release:** Stop recording immediately. Fire a secondary AppleScript event to unmute the background web meeting window so the user can instantly rejoin their conversation. Send the cached audio buffer to the text transcription workflow.

---

## 5. Transcription & Intelligence Engines

### 5.1 Text Transcription
* **Framework Engine:** Utilize Apple's native, on-device `Speech` framework (`SFSpeechRecognizer`).
* **Performance Targets:** Must execute entirely local to the device utilizing the Apple Silicon Neural Engine to minimize latency and preserve user privacy. 
* **Data Loop:** The transcribed string outputs live directly into the active SwiftUI user message block. Once the shortcut key is released, the complete text block is packaged for the LLM pipeline.

### 5.2 Network Layer (OpenAI API Integration)
* **Architecture:** Utilize native `URLSession` inside a dedicated network service actor/class to manage JSON requests. Avoid unnecessary, heavy external third-party SDK dependencies.
* **API Endpoints:** Build the client using standard OpenAI Chat Completions formatting (`https://openai.com`). Securely load the `Authorization: Bearer <API_KEY>` from the user settings configuration.
* **Response Handling (Streaming):** Configure `URLSessionDataDelegate` to handle server-sent events (`text/event-stream`). As the OpenAI JSON chunks stream back to the machine, immediately parse the text snippet delta (`choices[0].delta.content`) and feed it directly into the active SwiftUI AI chat bubble in real-time.
* **Security:** Provide a lightweight secure input field inside the Menu Bar Settings view to save the API key natively into the macOS **Keychain**. Do not store the API Key in plain text configurations.

---

## 6. Implementation Milestones for Claude Code

When writing this app, build the codebase sequentially in the following steps:

1. **Milestone 1:** Initialize the AppKit project workspace, inject `LSUIElement` rules, and successfully render the placeholder status bar button.
2. **Milestone 2:** Implement the custom AppKit floating `NSWindow` class. Combine it with `NSVisualEffectView` and test window boundary math to ensure it locks to the right screen edge cleanly.
3. **Milestone 3:** Embed the SwiftUI hierarchy into the custom window. Build out the scrolling list layout with dummy user and AI chat bubbles.
4. **Milestone 4:** Add package dependencies for tracking global hotkeys. Implement visibility toggles and verify the key-held state logic registers correctly in background system threads.
5. **Milestone 5:** Connect `AVAudioEngine` to `SFSpeechRecognizer`. Pipe the audio transcription live into the UI view model on key hold, and plug in the meeting automation scripts.
6. **Milestone 6:** Write the OpenAI network layer. Wire up `URLSession` data streaming to dynamically print incoming LLM response tokens directly into the SwiftUI AI text bubble layout.
