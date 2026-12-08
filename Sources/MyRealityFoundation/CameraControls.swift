@available(iOS 18.0, macCatalyst 18.0, macOS 15.0, visionOS 2.0, *)
@available(tvOS, unavailable)
public struct CameraControls : Hashable, Sendable {
    public static var none: CameraControls {
        get {
            assertUnimplemented()
        }
    }
    
    public static var tilt: CameraControls {
        get {
            assertUnimplemented()
        }
    }
    
    public static var pan: CameraControls {
        get {
            assertUnimplemented()
        }
    }
    
    public static var orbit: CameraControls {
        get {
            assertUnimplemented()
        }
    }
    
    public static var dolly: CameraControls {
        get {
            assertUnimplemented()
        }
    }
    
    var interactionMode: CameraControls.InteractionMode? {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    enum InteractionMode : Hashable, CaseIterable {
        case fly
        case orbitAngleMapping
        case orbitTurntable
        case orbitArcball
        case orbitCenteredArcball
        case pan
        case truck
        
        static func == (a: CameraControls.InteractionMode, b: CameraControls.InteractionMode) -> Bool {
            assertUnimplemented()
        }
        
        func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
        
        var hashValue: Int {
            get {
                assertUnimplemented()
            }
        }
    }
    
    public static func == (a: CameraControls, b: CameraControls) -> Bool {
        assertUnimplemented()
    }
    
    public func hash(into hasher: inout Hasher) {
        assertUnimplemented()
    }
    
    public var hashValue: Int {
        get {
            assertUnimplemented()
        }
    }
}
