import Flutter
import UIKit

public class IDsdkPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "idsdk_plugin", binaryMessenger: registrar.messenger())
    let instance = IDsdkPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)

    registrar.register(IDCardDetectionViewFactory(registrar: registrar), withId: "idcarddetectionview")
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments
    let myArgs = args as? [String: Any]
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "setActivation":
      let license = myArgs?["license"] as! String
      print("args: ", license)
      var ret = IDSDK.setActivation(license)
      result(ret)
    case "init":
      var ret = IDSDK.initSDK()
      result(ret)
    case "idcardRecognition":
      let imagePath = myArgs?["imagePath"] as! String
      var data: [String: Any] = [:]
      guard let image = UIImage(contentsOfFile: imagePath)?.fixOrientation() as? UIImage else {
        result(data)
        return
      }

      let idresult = IDSDK.idcardRecognition(image) as NSDictionary
      if idresult.count > 0 {
          do {
              // Convert NSDictionary to JSON Data
              let jsonData = try JSONSerialization.data(withJSONObject: idresult, options: [])
  
              // Convert JSON Data to String for easy viewing (Optional)
              if let jsonString = String(data: jsonData, encoding: .utf8) {
                  data["results"] = jsonString
              }
          } catch {
              print("Error converting NSDictionary to JSON: \(error.localizedDescription)")
              data["results"] = NSNull()
          }
      } else {
          data["results"] = NSNull()
      }

      data["frameWidth"] = NSInteger(image.size.width)
      data["frameHeight"] = NSInteger(image.size.height)

      result(data)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

