import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
  private var statusItem: NSStatusItem?
  private var sidebarWindow: SidebarWindow?

  func applicationDidFinishLaunching(_ notification: Notification) {
    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    item.button?.image = NSImage(
      systemSymbolName: "waveform", accessibilityDescription: "AI Audio Sidebar")
    item.menu = makeMenu()
    statusItem = item

    let window = SidebarWindow()
    window.orderFrontRegardless()
    sidebarWindow = window
  }

  private func makeMenu() -> NSMenu {
    let menu = NSMenu()

    let clearItem = NSMenuItem(
      title: "Clear Chat History", action: #selector(clearChatHistory), keyEquivalent: "")
    clearItem.target = self
    menu.addItem(clearItem)

    menu.addItem(.separator())

    let quitItem = NSMenuItem(
      title: "Quit", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
    quitItem.target = NSApp
    menu.addItem(quitItem)

    return menu
  }

  @objc private func clearChatHistory() {
    // Chat history persistence lands in a later milestone.
  }
}
