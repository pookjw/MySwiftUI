public import CoreGraphics

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct TextProxy {
    private var text: ResolvedStyledText
    
    init(text: ResolvedStyledText) {
        self.text = text
    }
    
    public func sizeThatFits(_ proposal: ProposedViewSize) -> CGSize {
        assertUnimplemented()
    }
    
    var drawingMargins: EdgeInsets {
        assertUnimplemented()
    }
}

@available(*, unavailable)
extension TextProxy : Sendable {}
