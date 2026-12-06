// D39DBD719189F2769C15C168465CE407
internal import Foundation
internal import UIFoundation
internal import CoreGraphics

struct ParagraphStyleResolutionContext : Equatable {
    static func == (lhs: ParagraphStyleResolutionContext, rhs: ParagraphStyleResolutionContext) -> Bool {
        assertUnimplemented()
    }
    
    var textJustification: TextJustification // 0x0
    var paragraphTypesetting: ParagraphTypesetting // 0x2
    var avoidsOrphans: Bool // 0x3
    var bodyHeadOutdent: CGFloat // 0x8
    var writingMode: Text.WritingMode // 0x10
    var textWritingDirection: Text.WritingDirectionStrategy // 0x11
    var layoutDirection: LayoutDirection // 0x12
    var allowsTightening: Bool // 0x13
    var lineHeight: AttributedString.LineHeight? // 0x30 (offset field)
    var truncationMode: Text.TruncationMode // 0x34 (offset field)
    var lineSpacing: CGFloat // 0x38 (offset field)
    var lineHeightMultiple: CGFloat // 0x3c (offset field)
    var maximumLineHeight: CGFloat // 0x40 (offset field)
    var minimumLineHeight: CGFloat // 0x44 (offset field)
    var hyphenationFactor: CGFloat // 0x48 (offset field)
    var hyphenationDisabled: Bool // 0x4c (offset field)
    var multilineTextAlignment: TextAlignment // 0x50 (offset field)
    var textAlignmentStrategy: Text.AlignmentStrategy // 0x54 (offset field)
    
    init(_ environemnt: EnvironmentValues) {
        self.textJustification = environemnt.textJustification
        self.paragraphTypesetting = environemnt.paragraphTypesetting
        
        let avoidsOrphans = environemnt.avoidsOrphans
        let bodyHeadOutdent = environemnt.bodyHeadOutdent
        
        self.writingMode = environemnt.writingMode
        self.textWritingDirection = environemnt.textWritingDirection
        self.layoutDirection = environemnt.layoutDirection
        
        let allowsTightening = environemnt.allowsTightening
        
        self.lineHeight = environemnt.lineHeight
        self.truncationMode = environemnt.truncationMode
        
        let lineSpacing = environemnt.lineSpacing
        let lineHeightMultiple = environemnt.lineHeightMultiple
        let maximumLineHeight = environemnt.maximumLineHeight
        let minimumLineHeight = environemnt.minimumLineHeight
        let hyphenationFactor = environemnt.hyphenationFactor
        let hyphenationDisabled = environemnt.hyphenationDisabled
        let multilineTextAlignment = environemnt.multilineTextAlignment
        
        self.textAlignmentStrategy = environemnt.textAlignment
        self.avoidsOrphans = avoidsOrphans
        self.bodyHeadOutdent = bodyHeadOutdent
        self.allowsTightening = allowsTightening
        self.lineSpacing = lineSpacing
        self.lineHeightMultiple = lineHeightMultiple
        self.maximumLineHeight = maximumLineHeight
        self.minimumLineHeight = minimumLineHeight
        self.hyphenationFactor = hyphenationFactor
        self.hyphenationDisabled = hyphenationDisabled
        self.multilineTextAlignment = multilineTextAlignment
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

extension EnvironmentValues {
    var paragraphTypesetting: ParagraphTypesetting {
        get {
            return self[ParagraphTypesettingKey.self]
        }
        set {
            self[ParagraphTypesettingKey.self] = newValue
        }
    }
}

fileprivate struct ParagraphTypesettingKey : EnvironmentKey {
    static var defaultValue: ParagraphTypesetting {
        return .automatic
    }
}
