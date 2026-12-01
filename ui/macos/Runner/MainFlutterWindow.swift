import Cocoa
import FlutterMacOS

// Maharajah_ui's window (macos/Runner/MainFlutterWindow.swift): 1024 x 768 content,
// never smaller, resizable.
class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    super.awakeFromNib()

    let flutterViewController = FlutterViewController()
    let windowSize = NSSize(width: 1024, height: 768)
    self.contentViewController = flutterViewController
    self.setContentSize(windowSize)
    self.minSize = windowSize
    self.maxSize = NSSize(width: CGFloat.greatestFiniteMagnitude, height: CGFloat.greatestFiniteMagnitude)
    self.styleMask.insert(.resizable)

    RegisterGeneratedPlugins(registry: flutterViewController)
  }
}
