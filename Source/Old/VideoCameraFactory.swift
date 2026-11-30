//
// Copyright (c) 2017 Shakuro (https://shakuro.com/)
// Sergey Laschuk
//

import AVFoundation
import Foundation
#if canImport(Shakuro_CommonTypes)
import Shakuro_CommonTypes
#else
import CommonTypes
#endif

public class VideoCameraFactory {

    private init() {}

    /**
     Designated constructor.

     - Parameter simulatedImage: used, when running on simulator. **Required on simulator**. Will be displayed in preview view and returned as a taken photo.
     */
    @MainActor
    public static func createCamera(configuration: VideoCameraConfiguration) -> VideoCamera {
        let camera: VideoCamera
#if targetEnvironment(simulator)
        do {
            camera = try SimulatorCamera(configuration: configuration)
        } catch let error as VideoCameraError {
            fatalError("VideoCamera: " + error.localizedDescription)
        } catch let error {
            fatalError("VideoCamera: " + error.localizedDescription)
        }
#else
        camera = DeviceCamera(configuration: configuration)
#endif
        return camera
    }

    public static func authorizationStatusForVideo() -> AVAuthorizationStatus {
        return AVCaptureDevice.authorizationStatus(for: AVMediaType.video)
    }

    public static func authorizationStatusForAudio() -> AVAuthorizationStatus {
        return AVCaptureDevice.authorizationStatus(for: AVMediaType.audio)
    }

    public static func requestAuthorizationForVideo(completion: @escaping @Sendable (_ authGranted: Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: AVMediaType.video, completionHandler: { (authGranted) in
            completion(authGranted) // TODO: <<- check isolated fail
        })
    }

    public static func requestAuthorizationForAudio(completion: @escaping @Sendable (_ authGranted: Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: AVMediaType.audio, completionHandler: { (authGranted) in
            completion(authGranted)
        })
    }

}
