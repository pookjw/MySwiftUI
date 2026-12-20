public import CoreGraphics

@frozen public struct _AspectRatioLayout {
    public var aspectRatio: CGFloat?
    public var contentMode: ContentMode
    
    @inlinable public init(aspectRatio: CGFloat? = nil, contentMode: ContentMode) {
        self.aspectRatio = aspectRatio
        self.contentMode = contentMode
    }
    
    public typealias AnimatableData = EmptyAnimatableData
    public typealias Body = Never
}

extension _AspectRatioLayout : Animatable {}
extension _AspectRatioLayout : ViewModifier {}
extension _AspectRatioLayout : Sendable {}
extension _AspectRatioLayout : BitwiseCopyable {}

extension _AspectRatioLayout : UnaryLayout {
    nonisolated func spacing(in context: SizeAndSpacingContext, child: LayoutProxy) -> Spacing {
        assertUnimplemented()
    }
    
    nonisolated func placement(of proxy: LayoutProxy, in context: PlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    nonisolated func sizeThatFits(in size: _ProposedSize, context: SizeAndSpacingContext, child: LayoutProxy) -> CGSize {
        assertUnimplemented()
    }
    
    nonisolated func layoutPriority(child: LayoutProxy) -> Double {
        assertUnimplemented()
    }
    
    nonisolated func ignoresAutomaticPadding(child: LayoutProxy) -> Bool {
        assertUnimplemented()
    }
}

extension View {
    @inlinable nonisolated public func aspectRatio(_ aspectRatio: CGFloat? = nil, contentMode: ContentMode) -> some View {
        return modifier(_AspectRatioLayout(
            aspectRatio: aspectRatio, contentMode: contentMode))
    }
    
    @inlinable nonisolated public func aspectRatio(_ aspectRatio: CGSize, contentMode: ContentMode) -> some View {
        return self.aspectRatio(
            aspectRatio.width / aspectRatio.height, contentMode: contentMode)
    }
    
    @inlinable nonisolated public func scaledToFit() -> some View {
        return aspectRatio(contentMode: .fit)
    }
    
    @inlinable nonisolated public func scaledToFill() -> some View {
        return aspectRatio(contentMode: .fill)
    }
}
