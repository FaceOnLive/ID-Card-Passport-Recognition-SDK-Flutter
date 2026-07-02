import Foundation
import AVFoundation
import Flutter

@available(iOS 10.0, *)
class IDCardDetectionFlutterView : NSObject, FlutterPlatformView, AVCaptureVideoDataOutputSampleBufferDelegate, AVCapturePhotoCaptureDelegate{
    let channel: FlutterMethodChannel
    let frame: CGRect
    let captureSession = AVCaptureSession()

    var cameraLens: AVCaptureDevice.Position!
    var cameraRunning: Bool = false
    var cameraViewInited: Bool = false
    var startTime: Double = 0

    var cameraView : UIView!
    let dummyLayout = CAShapeLayer()

    init(registrar: FlutterPluginRegistrar, viewId: Int64, frame: CGRect) {
        self.channel = FlutterMethodChannel(name: "idcarddetectionview_" + String(viewId), binaryMessenger: registrar.messenger())
        self.frame = frame
     }
       
    public func setMethodHandler() {
        self.channel.setMethodCallHandler({ (FlutterMethodCall,  FlutterResult) in
                let args = FlutterMethodCall.arguments
                let myArgs = args as? [String: Any]
                if FlutterMethodCall.method == "startCamera" {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.startCamera(cameraLens: (myArgs?["cameraLens"] ) as! Int)
                    }
                } else if FlutterMethodCall.method == "stopCamera" {
                    self.stopCamera()
                } 
            })
    }   
    
    func view() -> UIView {
        if cameraView == nil {
            self.cameraView = UIView(frame: frame)
        }

        return cameraView
    }
    
    func startCamera(cameraLens: Int) {
        if(cameraRunning == true) { return } 

        self.cameraLens = cameraLens == 1 ? .front : .back

        captureSession.sessionPreset = .high
        guard let captureDevice = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back) else { return }
        
        guard let input = try? AVCaptureDeviceInput(device: captureDevice) else { return }
        captureSession.addInput(input)
        
        if(cameraViewInited == false) {
            let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)

            let path = UIBezierPath(roundedRect: CGRect(x: 0, y: 0, width: self.cameraView.bounds.width, height: self.cameraView.bounds.height), cornerRadius: 0)
            dummyLayout.path = path.cgPath
            dummyLayout.fillColor = UIColor.black.cgColor
            dummyLayout.frame = cameraView.frame

            self.cameraView.layer.addSublayer(previewLayer)
            self.cameraView.layer.addSublayer(dummyLayout)

            previewLayer.frame = self.cameraView.frame

            let dataOutput = AVCaptureVideoDataOutput()
            dataOutput.setSampleBufferDelegate(self, queue: DispatchQueue(label: "videoQueue"))
            captureSession.addOutput(dataOutput)

            cameraViewInited = true
        }

        cameraRunning = true
        startTime = Date().timeIntervalSince1970

        captureSession.startRunning()
    }

    func stopCamera() {
        captureSession.stopRunning()
        for input in captureSession.inputs {
            captureSession.removeInput(input)
        }

        cameraRunning = false
        self.dummyLayout.fillColor = UIColor.black.cgColor
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        DispatchQueue.main.async {
            self.dummyLayout.fillColor = UIColor.clear.cgColor
        }

       if(Date().timeIntervalSince1970 - startTime <= 0.5) {
            return
        }

        guard let pixelBuffer: CVPixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
               
        CVPixelBufferLockBaseAddress(pixelBuffer, CVPixelBufferLockFlags.readOnly)
        let ciImage = CIImage(cvPixelBuffer: pixelBuffer).oriented(CGImagePropertyOrientation.right)
        
        let context = CIContext(options: nil)
        guard let cgImage = context.createCGImage(ciImage, from: ciImage.extent) else {
            CVPixelBufferUnlockBaseAddress(pixelBuffer, CVPixelBufferLockFlags.readOnly)
            return
        }
        
        let capturedImage = UIImage(cgImage: cgImage, scale: 1.0, orientation: .upMirrored).fixOrientation()
        CVPixelBufferUnlockBaseAddress(pixelBuffer, CVPixelBufferLockFlags.readOnly)
        
        var data: [String: Any] = [:]
        let result = IDSDK.idcardRecognition(capturedImage) as NSDictionary
        if result.count > 0 {
            do {
                // Convert NSDictionary to JSON Data
                let jsonData = try JSONSerialization.data(withJSONObject: result, options: [])
    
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

        data["frameWidth"] = NSInteger(capturedImage.size.width)
        data["frameHeight"] = NSInteger(capturedImage.size.height)

        DispatchQueue.main.async {
            self.channel.invokeMethod("onIDCardResult", arguments: data)
        }
    }    
}
