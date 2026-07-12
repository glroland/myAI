import AppKit

@MainActor
final class SidebarWindow: NSWindow {
  static let width: CGFloat = 400

  init(screen: NSScreen? = .main) {
    let frame = Self.frame(on: screen)

    super.init(
      contentRect: frame,
      styleMask: [.borderless],
      backing: .buffered,
      defer: false
    )

    configureWindowBehavior()
    configureVisualEffectView(size: frame.size)
  }

  /// Computes the right-edge-anchored, full-height frame for the sidebar on the given screen.
  static func frame(on screen: NSScreen?) -> NSRect {
    guard let visibleFrame = screen?.visibleFrame else {
      return NSRect(x: 0, y: 0, width: width, height: 0)
    }

    return NSRect(
      x: visibleFrame.maxX - width,
      y: visibleFrame.minY,
      width: width,
      height: visibleFrame.height
    )
  }

  private func configureWindowBehavior() {
    isOpaque = false
    backgroundColor = .clear
    hasShadow = false
    level = .floating
    collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
    isMovable = false
    isReleasedWhenClosed = false
  }

  private func configureVisualEffectView(size: NSSize) {
    let effectView = NSVisualEffectView(frame: NSRect(origin: .zero, size: size))
    effectView.material = .hudWindow
    effectView.blendingMode = .behindWindow
    effectView.state = .active
    effectView.autoresizingMask = [.width, .height]

    contentView = effectView
  }
}
