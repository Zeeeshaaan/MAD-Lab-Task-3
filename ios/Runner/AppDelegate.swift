import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let flutterVC = window?.rootViewController as! FlutterViewController

    let deviceInfoChannel = FlutterMethodChannel(
        name: "platformchannel.companyname.com/deviceinfo",
        binaryMessenger: flutterVC
    )

    deviceInfoChannel.setMethodCallHandler { call, result in
      if call.method == "getDeviceInfo" {
        self.getDeviceInfo(result: result)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func getDeviceInfo(result: FlutterResult) {
    let device = UIDevice.current
    var deviceInfo = ""

    deviceInfo = "\nName: \(device.name)"
    deviceInfo += "\nModel: \(device.model)"
    deviceInfo += "\nSystem: \(device.systemName) \(device.systemVersion)"
    deviceInfo += "\nProximity Monitoring Enabled: \(device.isProximityMonitoringEnabled)"
    deviceInfo += "\nMultitasking Supported: \(device.isMultitaskingSupported)"

    result(deviceInfo)
  }
}
