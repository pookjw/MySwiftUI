@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
public struct UnitCurve {
    public static func bezier(startControlPoint: UnitPoint, endControlPoint: UnitPoint) -> UnitCurve {
        assertUnimplemented()
    }
    
    public func value(at progress: Double) -> Double {
        assertUnimplemented()
    }
    
    public func velocity(at progress: Double) -> Double {
        assertUnimplemented()
    }
    
    public var inverse: UnitCurve {
        assertUnimplemented()
    }
    
    var function: UnitCurve.Function {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
}

extension UnitCurve {
    @available(*, deprecated, message: "Use easeInOut instead")
    public static let easeInEaseOut: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let easeInOut: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let easeIn: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let easeOut: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let linear: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let circularEaseIn: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let circularEaseOut: UnitCurve = {
        assertUnimplemented()
    }()
    
    public static let circularEaseInOut: UnitCurve = {
        assertUnimplemented()
    }()
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension UnitCurve : Sendable {
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension UnitCurve : Hashable {}

extension UnitCurve {
    struct CubicSolver : Hashable, ProtobufEncodableMessage, ProtobufDecodableMessage {
        private var ax: Double
        private var bx: Double
        private var cx: Double
        private var ay: Double
        private var by: Double
        private var cy: Double
        
        init(startControlPoint: UnitPoint, endControlPoint: UnitPoint) {
            let startX = Double(startControlPoint.x)
            let startY = Double(startControlPoint.y)
            let endX = Double(endControlPoint.x)
            let endY = Double(endControlPoint.y)
            
            self.cx = startX * 3
            self.bx = (endX - startX) * 3 - self.cx
            self.ax = 1 - self.cx - self.bx
            self.cy = startY * 3
            self.by = (endY - startY) * 3 - self.cy
            self.ay = 1 - self.cy - self.by
        }
        
        func encode(to encoder: inout ProtobufEncoder) throws {
            assertUnimplemented()
        }
        
        init(from decoder: inout ProtobufDecoder) throws {
            assertUnimplemented()
        }
        
        var startControlPoint: UnitPoint {
            assertUnimplemented()
        }
        
        var endControlPoint: UnitPoint {
            assertUnimplemented()
        }
        
        func value(at progress: Double) -> Double {
            assertUnimplemented()
        }
        
        func velocity(at progress: Double) -> Double {
            assertUnimplemented()
        }
    }
    
    enum Function: Hashable {
        case linear
        case circularEaseIn
        case circularEaseOut
        case circularEaseInOut
        case bezier(startControlPoint: UnitPoint, endControlPoint: UnitPoint)
    }
}
