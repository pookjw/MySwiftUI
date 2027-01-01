// 16C39F04401F65ECECDD878223AA3E56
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
        if (size.width == nil) && (size.height == nil) {
            return child.size(in: size)
        }
        
        let effectiveRatio = self.effectiveRatio(child: child)
        
        let scaledSize: CGSize
        switch self.contentMode {
        case .fit:
            scaledSize = effectiveRatio.scaledToFit(size)
        case .fill:
            scaledSize = effectiveRatio.scaledToFill(size)
        }
        
        return child.size(in: _ProposedSize(scaledSize))
    }
    
    nonisolated func layoutPriority(child: LayoutProxy) -> Double {
        assertUnimplemented()
    }
    
    nonisolated func ignoresAutomaticPadding(child: LayoutProxy) -> Bool {
        assertUnimplemented()
    }
}

extension _AspectRatioLayout {
    fileprivate nonisolated func effectiveRatio(child: LayoutProxy) -> CGSize {
        let ratio: CGSize
        if let aspectRatio {
            // <+92>
            if aspectRatio.isInfinite {
                ratio = CGSize(width: 1, height: 0)
            } else {
                ratio = CGSize(width: aspectRatio, height: 1)
            }
        } else {
            ratio = child.size(in: .unspecified)
        }

        // <+124>
        if ratio.width == ratio.height {
            return CGSize(width: 1, height: 1)
        } else {
            return ratio
        }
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
