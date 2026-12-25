import Cocoa
import FlutterMacOS

@main
class AppDelegate: FlutterAppDelegate {
  override func applicationWillFinishLaunching(_ notification: Notification) {
    super.applicationWillFinishLaunching(notification)
    (mainFlutterWindow as? MainFlutterWindow)?.configureTitlebar()
  }

  private var exitRequested = false
  private var exitReady = false

  /// Quitting shuts down all Flutter engines, also those that still play. Let
  /// the main engine close the player windows first (`AppExit` in Dart). Like
  /// Flutter's own handling, this cancels and terminates again when done.
  override func applicationShouldTerminate(_ sender: NSApplication)
    -> NSApplication.TerminateReply
  {
    if exitReady { return .terminateNow }
    guard let window = mainFlutterWindow as? MainFlutterWindow,
      let controller = window.contentViewController as? FlutterViewController
    else { return .terminateNow }
    if exitRequested { return .terminateCancel }
    exitRequested = true
    let finish = { [weak self] in
      guard let self = self, !self.exitReady else { return }
      self.exitReady = true
      sender.terminate(nil)
    }
    FlutterMethodChannel(
      name: "openplayx/app_exit", binaryMessenger: controller.engine.binaryMessenger
    ).invokeMethod("prepare", arguments: nil) { _ in finish() }
    // Quit even when Dart does not answer; its own limit is 8 seconds.
    DispatchQueue.main.asyncAfter(deadline: .now() + 10, execute: finish)
    return .terminateCancel
  }

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }
}
