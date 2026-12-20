public import CoreGraphics

@frozen public struct _ShadowEffect : EnvironmentalModifier, Equatable {
    public var color: Color
    public var radius: CGFloat
    public var offset: CGSize
    
    @inlinable nonisolated public init(color: Color, radius: CGFloat, offset: CGSize) {
        self.color = color
        self.radius = radius
        self.offset = offset
    }
    
    nonisolated public func resolve(in environment: EnvironmentValues) -> _ShadowEffect._Resolved {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public static var _requiresMainThread: Bool {
        assertUnimplemented()
    }
    
    @usableFromInline
    internal var _requiresMainThread: Bool {
        assertUnimplemented()
    }
    
    public struct _Resolved {
        private var style: ResolvedShadowStyle
        
        public typealias AnimatableData = AnimatablePair<AnimatablePair<Float, AnimatablePair<Float, AnimatablePair<Float, Float>>>, AnimatablePair<CGFloat, CGSize.MSUI_AnimatableData>>
        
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
    
    public static func == (a: _ShadowEffect, b: _ShadowEffect) -> Bool {
        assertUnimplemented()
    }
    
    public typealias Body = Never
    public typealias ResolvedModifier = _ShadowEffect._Resolved
}

@available(*, unavailable)
extension _ShadowEffect : Sendable {}

@available(*, unavailable)
extension _ShadowEffect._Resolved : Sendable {}

extension _ShadowEffect._Resolved : Animatable {}

extension _ShadowEffect._Resolved : ViewModifier {}

extension _ShadowEffect._Resolved : RendererEffect {
    nonisolated func effectValue(size: CGSize) -> DisplayList.Effect {
        assertUnimplemented()
    }
}

extension View {
    @inlinable nonisolated public func shadow(color: Color = Color(.sRGBLinear, white: 0, opacity: 0.33), radius: CGFloat, x: CGFloat = 0, y: CGFloat = 0) -> some View {
        return modifier(_ShadowEffect(color: color, radius: radius, offset: CGSize(width: x, height: y)))
    }
}
