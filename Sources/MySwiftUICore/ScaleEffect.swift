public import CoreGraphics
#if os(visionOS)
public import Spatial
#endif

@frozen public struct _ScaleEffect : GeometryEffect, Equatable {
    public var scale: CGSize
    
    public var anchor: UnitPoint
    
    @inlinable nonisolated public init(scale: CGSize, anchor: UnitPoint = .center) {
        self.scale = scale
        self.anchor = anchor
    }
    
    nonisolated public func effectValue(size: CGSize) -> ProjectionTransform {
        assertUnimplemented()
    }
    
    public typealias AnimatableData = AnimatablePair<CGSize.MSUI_AnimatableData, UnitPoint.AnimatableData>
    
    public var animatableData: AnimatableData {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    public typealias Body = Never
}

extension _ScaleEffect : Sendable {}

extension _ScaleEffect : BitwiseCopyable {}

extension View {
    @inlinable nonisolated public func scaleEffect(_ scale: CGSize, anchor: UnitPoint = .center) -> some View {
        modifier(_ScaleEffect(scale: scale, anchor: anchor))
    }
    
    #if os(visionOS)
    @inlinable nonisolated public func scaleEffect(_ s: CGFloat, anchor: UnitPoint = .center) -> ModifiedContent<Self, _UniformScaleEffect> {
        modifier(_UniformScaleEffect(scale: s, anchor: anchor))
    }
    #else
    @inlinable nonisolated public func scaleEffect(_ s: CGFloat, anchor: UnitPoint = .center) -> some View {
        scaleEffect(CGSize(width: s, height: s), anchor: anchor)
    }
    #endif
    
    @inlinable nonisolated public func scaleEffect(x: CGFloat = 1, y: CGFloat = 1, anchor: UnitPoint = .center) -> some View {
        scaleEffect(CGSize(width: x, height: y), anchor: anchor)
    }
}

#if os(visionOS)
@frozen public struct _UniformScaleEffect : Equatable {
    public var scale: CGFloat
    
    public var anchor: UnitPoint
    
    @inlinable nonisolated public init(scale: CGFloat, anchor: UnitPoint = .center) {
        self.scale = scale
        self.anchor = anchor
    }
    
    nonisolated public func effectValue(size: Size3D) -> AffineTransform3D {
        assertUnimplemented()
    }
    
    public typealias AnimatableData = AnimatablePair<CGFloat, UnitPoint.AnimatableData>
    
    nonisolated public var animatableData: AnimatableData {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    public typealias Body = Never
}

extension _UniformScaleEffect : ViewModifier {}

extension _UniformScaleEffect : VisualEffect {
    nonisolated public static func _makeVisualEffect(effect: _GraphValue<Self>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
}

extension _UniformScaleEffect : BitwiseCopyable {}
#endif
