import Foundation
import Flutter

@available(iOS 10.0, *)
class IDCardDetectionViewFactory : NSObject, FlutterPlatformViewFactory {
    
    let registrar:FlutterPluginRegistrar
    
    func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
        let idcardDetectionFlutterView = IDCardDetectionFlutterView(registrar: self.registrar, viewId: viewId, frame: frame)
        idcardDetectionFlutterView.setMethodHandler()
        return idcardDetectionFlutterView
    }
   
    init(registrar: FlutterPluginRegistrar) {
        self.registrar = registrar
    }
}
