// FlutterMethodNotImplemented is a constant sentinel that C exports as a
// mutable global; @preconcurrency keeps references to it from being flagged.
@preconcurrency import Flutter
import UIKit
import Network
import Darwin

@main
// Flutter calls the implicit engine delegate on the main thread; the
// @preconcurrency conformance checks that at run time.
@objc class AppDelegate: FlutterAppDelegate, @preconcurrency FlutterImplicitEngineDelegate {
  private let networkMonitor = NWPathMonitor()
  private let networkQueue = DispatchQueue(label: "openplayx.network-policy")
  private var networkChannel: FlutterMethodChannel?
  private var sourceAccess: SourceAccess?
  private var orientationStream: DeviceOrientationStream?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    networkMonitor.start(queue: networkQueue)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXScreenAwake") {
      FlutterMethodChannel(name: "openplayx/screen_awake", binaryMessenger: registrar.messenger())
        .setMethodCallHandler { call, result in
          if call.method == "isEnabled" {
            result(UIApplication.shared.isIdleTimerDisabled)
            return
          }
          guard call.method == "setEnabled" else { result(FlutterMethodNotImplemented); return }
          guard let enabled = call.arguments as? Bool else {
            result(FlutterError(code: "invalid_arguments", message: "Expected a boolean", details: nil))
            return
          }
          UIApplication.shared.isIdleTimerDisabled = enabled
          result(nil)
        }
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXDeviceOrientation") {
      let stream = DeviceOrientationStream()
      orientationStream = stream
      FlutterEventChannel(name: "openplayx/device_orientation", binaryMessenger: registrar.messenger())
        .setStreamHandler(stream)
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXSourceAccess") {
      sourceAccess = SourceAccess(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXTransferStorage") {
      FlutterMethodChannel(name: "openplayx/transfer_storage", binaryMessenger: registrar.messenger())
        .setMethodCallHandler { call, result in
          guard call.method == "availableBytes" else { result(FlutterMethodNotImplemented); return }
          do {
            let attrs = try FileManager.default.attributesOfFileSystem(forPath: NSTemporaryDirectory())
            result((attrs[.systemFreeSize] as? NSNumber)?.int64Value)
          } catch { result(FlutterError(code: "storage_unavailable", message: "Unable to check cache space", details: nil)) }
        }
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXLocalNetwork") {
      FlutterMethodChannel(name: "openplayx/local_network", binaryMessenger: registrar.messenger())
        .setMethodCallHandler { call, result in
          guard call.method == "request" else { result(FlutterMethodNotImplemented); return }
          requestLocalNetworkAccess()
          result(nil)
        }
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "OpenPlayXNetworkPolicy") {
      let channel = FlutterMethodChannel(name: "openplayx/network_policy", binaryMessenger: registrar.messenger())
      networkChannel = channel
      networkMonitor.pathUpdateHandler = { [weak self] _ in
        Task { @MainActor [weak self] in
          self?.networkChannel?.invokeMethod("networkChanged", arguments: nil)
        }
      }
      channel.setMethodCallHandler { [weak self] call, result in
        guard call.method == "usingCellular" else { result(FlutterMethodNotImplemented); return }
        guard let self = self else { result(FlutterError(code: "network_unknown", message: "Network state unavailable", details: nil)); return }
        let path = self.networkMonitor.currentPath
        guard path.status == .satisfied else { result(FlutterError(code: "network_unknown", message: "Network is not ready", details: nil)); return }
        result(path.usesInterfaceType(.cellular))
      }
    }
  }
}

// Device notifications continue while the interface orientation is locked.
// Flutter calls the stream handler on the main thread; the @preconcurrency
// conformance checks that at run time.
@MainActor
private final class DeviceOrientationStream: NSObject, @preconcurrency FlutterStreamHandler {
  private var observer: NSObjectProtocol?
  private var events: FlutterEventSink?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    UIDevice.current.beginGeneratingDeviceOrientationNotifications()
    self.events = events
    observer = NotificationCenter.default.addObserver(
      forName: UIDevice.orientationDidChangeNotification, object: nil, queue: .main
    ) { [weak self] _ in MainActor.assumeIsolated { self?.emit() } }
    emit()
    return nil
  }

  private func emit() {
    guard let events = events else { return }
    switch UIDevice.current.orientation {
    case .portrait: events("portraitUp")
    case .portraitUpsideDown: events("portraitDown")
    case .landscapeLeft: events("landscapeLeft")
    case .landscapeRight: events("landscapeRight")
    default: break // Face-up/down and unknown readings have no screen direction.
    }
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    if let observer = observer { NotificationCenter.default.removeObserver(observer) }
    observer = nil
    events = nil
    UIDevice.current.endGeneratingDeviceOrientationNotifications()
    return nil
  }
}

// Best-effort LAN privacy trigger following Apple TN3179. Connecting UDP
// sends no packets; the OS owns the prompt and remembers the user's decision.
private func requestLocalNetworkAccess() {
  var interfaces: UnsafeMutablePointer<ifaddrs>?
  guard getifaddrs(&interfaces) == 0, let first = interfaces else { return }
  defer { freeifaddrs(first) }
  for entry in sequence(first: first, next: { $0.pointee.ifa_next }) {
    guard entry.pointee.ifa_flags & UInt32(IFF_BROADCAST) != 0,
          let raw = entry.pointee.ifa_addr,
          raw.pointee.sa_family == UInt8(AF_INET6),
          Int(raw.pointee.sa_len) >= MemoryLayout<sockaddr_in6>.size else { continue }
    let original = UnsafeRawPointer(raw).load(as: sockaddr_in6.self)
    let bytes = original.sin6_addr.__u6_addr.__u6_addr8
    guard bytes.0 == 0xfe, bytes.1 & 0xc0 == 0x80 else { continue }
    for _ in 0..<2 {
      var address = original
      address.sin6_port = UInt16(9).bigEndian
      withUnsafeMutableBytes(of: &address.sin6_addr) { buffer in
        for index in 8..<16 { buffer[index] = UInt8.random(in: 0...255) }
      }
      let descriptor = socket(AF_INET6, SOCK_DGRAM, 0)
      guard descriptor >= 0 else { continue }
      withUnsafePointer(to: address) { pointer in
        pointer.withMemoryRebound(to: sockaddr.self, capacity: 1) {
          _ = connect(descriptor, $0, socklen_t($0.pointee.sa_len))
        }
      }
      close(descriptor)
    }
  }
}
