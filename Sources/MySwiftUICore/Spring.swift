public import Foundation

public struct Spring : Hashable, Sendable {
    public init(duration: TimeInterval = 0.5, bounce: Double = 0.0) {
        assertUnimplemented()
    }
}

extension Spring {
    public var duration: TimeInterval {
        assertUnimplemented()
    }
    
    public var bounce: Double {
        assertUnimplemented()
    }
}

extension Spring {
    public init(response: Double, dampingRatio: Double) {
        assertUnimplemented()
    }
    
    public var response: Double {
        assertUnimplemented()
    }
    
    public var dampingRatio: Double {
        assertUnimplemented()
    }
}

extension Spring {
    public init(mass: Double = 1.0, stiffness: Double, damping: Double, allowOverDamping: Bool = false) {
        assertUnimplemented()
    }
    
    public var mass: Double {
        assertUnimplemented()
    }
    
    public var stiffness: Double {
        assertUnimplemented()
    }
    
    public var damping: Double {
        assertUnimplemented()
    }
}

extension Spring {
    public init(settlingDuration: TimeInterval, dampingRatio: Double, epsilon: Double = 0.001) {
        assertUnimplemented()
    }
}

extension Spring {
    public var settlingDuration: TimeInterval {
        assertUnimplemented()
    }
    
    public func settlingDuration<V>(target: V, initialVelocity: V = .zero, epsilon: Double) -> TimeInterval where V : VectorArithmetic {
        assertUnimplemented()
    }
    
    public func value<V>(target: V, initialVelocity: V = .zero, time: TimeInterval) -> V where V : VectorArithmetic {
        assertUnimplemented()
    }
    
    public func velocity<V>(target: V, initialVelocity: V = .zero, time: TimeInterval) -> V where V : VectorArithmetic {
        assertUnimplemented()
    }
    
    public func update<V>(value: inout V, velocity: inout V, target: V, deltaTime: TimeInterval) where V : VectorArithmetic {
        assertUnimplemented()
    }
    
    public func force<V>(target: V, position: V, velocity: V) -> V where V : VectorArithmetic {
        assertUnimplemented()
    }
}

extension Spring {
    public func settlingDuration<V>(fromValue: V, toValue: V, initialVelocity: V, epsilon: Double) -> TimeInterval where V : Animatable {
        assertUnimplemented()
    }
    
    public func value<V>(fromValue: V, toValue: V, initialVelocity: V, time: TimeInterval) -> V where V : Animatable {
        assertUnimplemented()
    }
    
    public func velocity<V>(fromValue: V, toValue: V, initialVelocity: V, time: TimeInterval) -> V where V : Animatable {
        assertUnimplemented()
    }
    
    public func force<V>(fromValue: V, toValue: V, position: V, velocity: V) -> V where V : Animatable {
        assertUnimplemented()
    }
}

extension Spring {
    @_alwaysEmitIntoClient public static var smooth: Spring {
        smooth()
    }
    
    @_alwaysEmitIntoClient public static func smooth(duration: TimeInterval = 0.5, extraBounce: Double = 0.0) -> Spring {
        Self(duration: duration, bounce: extraBounce)
    }
    
    @_alwaysEmitIntoClient public static var snappy: Spring {
        snappy()
    }
    
    @_alwaysEmitIntoClient public static func snappy(duration: TimeInterval = 0.5, extraBounce: Double = 0.0) -> Spring {
        Self(duration: duration, bounce: 0.15 + extraBounce)
    }
    
    @_alwaysEmitIntoClient public static var bouncy: Spring {
        bouncy()
    }
    
    @_alwaysEmitIntoClient public static func bouncy(duration: TimeInterval = 0.5, extraBounce: Double = 0.0) -> Spring {
        Self(duration: duration, bounce: 0.3 + extraBounce)
    }
}
