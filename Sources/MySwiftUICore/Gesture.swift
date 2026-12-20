@preconcurrency @MainActor public protocol Gesture<Value> {
    associatedtype Value
    
    associatedtype Body : Gesture = Never
    
    var body: Body { get }
}

extension Gesture where Body == Never {
    public var body: Never {
        bodyError()
    }
}

extension Gesture {
    package func bodyError() -> Never {
        assertUnimplemented()
    }
}

extension Gesture {
    nonisolated public func onEnded(_ action: @escaping (Value) -> Void) -> _EndedGesture<Self> {
        assertUnimplemented()
    }
}

extension Gesture where Value : Equatable {
    nonisolated public func onChanged(_ action: @escaping (Value) -> Void) -> _ChangedGesture<Self> {
        assertUnimplemented()
    }
}

nonisolated public struct _EndedGesture<Content : Gesture> {}

extension _EndedGesture : Gesture {
    public typealias Value = Content.Value
}

nonisolated public struct _ChangedGesture<Content : Gesture> where Content.Value : Equatable {}

extension _ChangedGesture : Gesture {
    public typealias Value = Content.Value
}

@frozen public struct GestureMask : OptionSet, Sendable {
    public let rawValue: UInt32
    
    public init(rawValue: UInt32) {
        assertUnimplemented()
    }
    
    public static let none: Self = {
        assertUnimplemented()
    }()
    
    public static let gesture: Self = {
        assertUnimplemented()
    }()
    
    public static let subviews: Self = {
        assertUnimplemented()
    }()
    
    public static let all: Self = {
        assertUnimplemented()
    }()
}

public struct GestureInputKinds : OptionSet, Sendable {
    public let rawValue: Int8
    
    public init(rawValue: Int8) {
        assertUnimplemented()
    }
    
    public static let directTouch: Self = {
        assertUnimplemented()
    }()
    
    public static let indirectTouch: Self = {
        assertUnimplemented()
    }()
    
    public static let pencil: Self = {
        assertUnimplemented()
    }()
    
    public static let pointer: Self = {
        assertUnimplemented()
    }()
    
    public static let all: Self = {
        assertUnimplemented()
    }()
}

extension Never : Gesture {
    public typealias Value = Never
}

package protocol PrimitiveGesture : Gesture where Body == Never {}

package struct __MSUI_UnimplementedGesture<T> : PrimitiveGesture {
    package typealias Value = T
    
    package nonisolated init() {
        assertUnimplemented()
    }
}
