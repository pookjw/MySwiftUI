public import CoreGraphics

extension Shape where Self == RoundedRectangle {
    @_alwaysEmitIntoClient public static func rect(cornerSize: CGSize, style: RoundedCornerStyle = .continuous) -> Self {
        return .init(cornerSize: cornerSize, style: style)
    }
    
    @_alwaysEmitIntoClient public static func rect(cornerRadius: CGFloat, style: RoundedCornerStyle = .continuous) -> Self {
        return .init(cornerRadius: cornerRadius, style: style)
    }
}

@frozen public struct RoundedRectangle : Shape {
    public var cornerSize: CGSize
    public var style: RoundedCornerStyle
    
    @inlinable public init(cornerSize: CGSize, style: RoundedCornerStyle = .continuous) {
        self.cornerSize = cornerSize
        self.style = style
    }
    
    @inlinable public init(cornerRadius: CGFloat, style: RoundedCornerStyle = .continuous) {
        let cornerSize = CGSize(width: cornerRadius, height: cornerRadius)
        self.init(cornerSize: cornerSize, style: style)
    }
    
    nonisolated public func path(in rect: CGRect) -> Path {
        assertUnimplemented()
    }
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    nonisolated public var layoutDirectionBehavior: LayoutDirectionBehavior {
        assertUnimplemented()
    }
    
    nonisolated public var animatableData: CGSize.MSUI_AnimatableData {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    public typealias AnimatableData = CGSize.MSUI_AnimatableData
    
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    public typealias Body = _ShapeView<RoundedRectangle, ForegroundStyle>
}

extension RoundedRectangle : InsettableShape {
    @inlinable nonisolated public func inset(by amount: CGFloat) -> some InsettableShape {
        return _Inset(base: self, amount: amount)
    }
    
    @usableFromInline
    @frozen internal struct _Inset : InsettableShape {
        @usableFromInline
        internal var base: RoundedRectangle
        @usableFromInline
        internal var amount: CGFloat
        
        @inlinable internal init(base: RoundedRectangle, amount: CGFloat) {
            (self.base, self.amount) = (base, amount)
        }
        
        @usableFromInline
        nonisolated internal func path(in rect: CGRect) -> Path {
            assertUnimplemented()
        }
        
        @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
        @usableFromInline
        nonisolated internal var layoutDirectionBehavior: LayoutDirectionBehavior {
            assertUnimplemented()
        }
        
        @usableFromInline
        internal var animatableData: AnimatablePair<RoundedRectangle.AnimatableData, CGFloat> {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        @inlinable nonisolated internal func inset(by amount: CGFloat) -> RoundedRectangle._Inset {
            var copy = self
            copy.amount += amount
            return copy
        }
        
        @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
        @usableFromInline
        internal typealias AnimatableData = AnimatablePair<RoundedRectangle.AnimatableData, CGFloat>
        
        @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
        @usableFromInline
        internal typealias Body = _ShapeView<RoundedRectangle._Inset, ForegroundStyle>
        
        @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
        @usableFromInline
        internal typealias InsetShape = RoundedRectangle._Inset
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension RoundedRectangle : RoundedRectangularShape {
    public func corners(in size: CGSize?) -> RoundedRectangle.Corners? {
        assertUnimplemented()
    }
}
