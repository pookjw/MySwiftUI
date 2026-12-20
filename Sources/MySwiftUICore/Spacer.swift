public import CoreGraphics

@frozen public struct Spacer {
    public var minLength: CGFloat?
    
    @inlinable public init(minLength: CGFloat? = nil) {
        self.minLength = minLength
    }
    
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    public typealias Body = Never
}

extension Spacer : PrimitiveView {}

extension Spacer : Sendable {}

extension Spacer : BitwiseCopyable {}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
@frozen public struct _TextBaselineRelativeSpacer {
    public var minLength: CGFloat?
    
    @inlinable public init(minLength: CGFloat? = nil) {
        self.minLength = minLength
    }
    
    @available(macOS 11.0, iOS 14.0, tvOS 14.0, watchOS 7.0, *)
    public typealias Body = Never
}

extension _TextBaselineRelativeSpacer : PrimitiveView {}

extension _TextBaselineRelativeSpacer : Sendable {}

extension _TextBaselineRelativeSpacer : BitwiseCopyable {}

@frozen public struct _HSpacer {
    public var minWidth: CGFloat?
    
    @inlinable public init(minWidth: CGFloat? = nil) {
        self.minWidth = minWidth
    }
    
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    public typealias Body = Never
}

extension _HSpacer : PrimitiveView {}

extension _HSpacer : Sendable {}

extension _HSpacer : BitwiseCopyable {}

@frozen public struct _VSpacer {
    public var minHeight: CGFloat?
    
    @inlinable public init(minHeight: CGFloat? = nil) {
        self.minHeight = minHeight
    }
    
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    public typealias Body = Never
}

extension _VSpacer : PrimitiveView {}

extension _VSpacer : Sendable {}

extension _VSpacer : BitwiseCopyable {}
