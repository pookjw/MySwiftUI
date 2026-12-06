internal import Foundation
internal import UIFoundation
internal import CoreGraphics

struct ParagraphStyleResolutionContext {
    var textJustification: TextJustification
    var paragraphTypesetting: ParagraphTypesetting
    var avoidsOrphans: Bool
    var bodyHeadOutdent: CGFloat
    var writingMode: Text.WritingMode
    var textWritingDirection: Text.WritingDirectionStrategy
    var layoutDirection: LayoutDirection
    var allowsTightening: Bool
    var lineHeight: AttributedString.LineHeight?
    var truncationMode: Text.TruncationMode
    var lineSpacing: CGFloat
    var lineHeightMultiple: CGFloat
    var maximumLineHeight: CGFloat
    var minimumLineHeight: CGFloat
    var hyphenationFactor: CGFloat
    var hyphenationDisabled: Bool
    var multilineTextAlignment: TextAlignment
    var textAlignmentStrategy: Text.AlignmentStrategy
    
    init(_ environemnt: EnvironmentValues) {
        assertUnimplemented()
    }
}

func makeParagraphStyle(
    context: ParagraphStyleResolutionContext,
    alignment: AttributedString.TextAlignment?,
    fallbackAlignment: Text.AlignmentStrategy.Storage,
    writingDirection: AttributedString.WritingDirection?,
    fallbackWritingDirection: Text.WritingDirectionStrategy.Storage,
    lineHeight: AttributedString.LineHeight?
) -> NSMutableParagraphStyle {
    assertUnimplemented()
}

struct ParagraphTypesetting : Equatable {
    static var automatic: ParagraphTypesetting {
        return ParagraphTypesetting(storage: .automatic)
    }
    
    static var balanced: ParagraphTypesetting {
        return ParagraphTypesetting(storage: .balanced)
    }
    
    private var storage: ParagraphTypesetting.Storage
}

extension ParagraphTypesetting {
    enum Storage : Hashable {
        case automatic
        case balanced
    }
}
