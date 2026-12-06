// D39DBD719189F2769C15C168465CE407
internal import Foundation
internal import UIFoundation
internal import CoreGraphics
private import _CoreTextPrivate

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
    /*
     context -> x0 -> x23
     alignment -> x1 -> x29 - 0xa0
     fallbackAlignment -> x2 -> x20
     writingDirection -> w3 -> x29 - 0xa4
     fallbackWritingDirection -> x4 -> x24 -> x29 - 0xa8
     lineHeight -> x5 -> x29 - 0x98
     */
    let paragraphStyle = NSMutableParagraphStyle()
    
    if let alignment {
        // <+640>
        switch alignment {
        case .left:
            paragraphStyle.setHorizontalAlignment(.left)
        case .center:
            paragraphStyle.setHorizontalAlignment(.center)
        case .right:
            paragraphStyle.setHorizontalAlignment(.right)
        default:
            fatalError("Unknown CoreText text alignment")
        }
    } else {
        // <+544>
        let w8 = (context.textAlignmentStrategy.storage ?? fallbackAlignment)
        let w9 = context.multilineTextAlignment
        
        if w8 == .layoutBased {
            // <+752>
            let textAlignment: AttributedString.TextAlignment
            
            if context.writingMode == .verticalRightToLeft {
                // <+764>
                
                if w9 == .leading {
                    // <+908>
                    textAlignment = .left
                    // <+980>
                } else if w9 == .center {
                    // <+784>
                    textAlignment = .center
                    // <+980>
                } else {
                    // <+944>
                    textAlignment = .right
                    // <+980>
                }
                
                // <+980>
            } else {
                // <+876>
                let w8 = context.layoutDirection
                
                if w9 == .leading {
                    // <+924>
                    if w8 == .rightToLeft {
                        textAlignment = .right
                    } else {
                        textAlignment = .left
                    }
                } else if w9 == .center {
                    // <+896>
                    textAlignment = .center
                } else {
                    // <+960>
                    if w8 == .leftToRight {
                        textAlignment = .right
                    } else {
                        textAlignment = .left
                    }
                }
                
                // <+980>
            }
            
            // <+980>
            if textAlignment == .left {
                paragraphStyle.setHorizontalAlignment(.left)
            } else if textAlignment == .center {
                paragraphStyle.setHorizontalAlignment(.center)
            } else if textAlignment == .right {
                paragraphStyle.setHorizontalAlignment(.right)
            } else {
                fatalError("Unknown CoreText text alignment")
            }
        } else if w9 == .leading {
            paragraphStyle.setHorizontalAlignment(.leading)
        } else if w9 == .center {
            paragraphStyle.setHorizontalAlignment(.center)
        } else {
            paragraphStyle.setHorizontalAlignment(.trailing)
        }
    }
    
    // <+1140>
    var spansAllLines = (context.paragraphTypesetting == .balanced)
    
    switch context.textJustification.storage {
    case .none:
        // <+1172>
        paragraphStyle.setFullyJustified(false)
        // <+1216>
    case .full(let full):
        // <+1188>
        paragraphStyle.setFullyJustified(true)
        spansAllLines = full.allLines || spansAllLines
        // <+1216>
    }
    
    paragraphStyle.setSpansAllLines(spansAllLines)
    
    switch context.truncationMode {
    case .head:
        paragraphStyle.lineBreakMode = .byTruncatingHead
    case .tail:
        paragraphStyle.lineBreakMode = .byTruncatingTail
    case .middle:
        paragraphStyle.lineBreakMode = .byTruncatingMiddle
    }
    
    paragraphStyle.lineSpacing = context.lineSpacing
    paragraphStyle.lineBreakStrategy = .standard
    
    if !context.avoidsOrphans {
        paragraphStyle.lineBreakStrategy.subtract(.pushOut)
    }
    
    paragraphStyle.lineHeightMultiple = context.lineHeightMultiple
    paragraphStyle.maximumLineHeight = context.maximumLineHeight
    paragraphStyle.minimumLineHeight = context.minimumLineHeight
    
    if context.hyphenationDisabled {
        paragraphStyle.hyphenationFactor = 0
        paragraphStyle.setSecondaryLineBreakMode(.byClipping)
    } else {
        paragraphStyle.hyphenationFactor = Float(context.hyphenationFactor)
        paragraphStyle.setSecondaryLineBreakMode(.byWordWrapping)
    }
    
    paragraphStyle.firstLineHeadIndent = context.bodyHeadOutdent
    
    if !(context.bodyHeadOutdent > 0) {
        // <+1472>
        if let writingDirection {
            paragraphStyle.baseWritingDirection = (writingDirection == .rightToLeft) ? .rightToLeft : .leftToRight
        } else {
            // <+1488>
            let w9 = context.layoutDirection
            let w10 = context.textWritingDirection.storage ?? fallbackWritingDirection
            let x11 = NSWritingDirection.natural
            let w8: NSWritingDirection
            if context.writingMode == .verticalRightToLeft {
                w8 = .leftToRight
            } else {
                w8 = (w9 == .rightToLeft) ? .rightToLeft : .leftToRight
            }
            
            paragraphStyle.baseWritingDirection = (w10 == .contentBased) ? x11 : w8
            // <+1568>
        }
    } else if context.writingMode == .verticalRightToLeft {
        // <+1464>
        paragraphStyle.baseWritingDirection = .leftToRight
        // <+1568>
    } else {
        // <+1540>
        paragraphStyle.baseWritingDirection = (context.layoutDirection == .rightToLeft) ? .rightToLeft : .leftToRight
        // <+1568>
    }
    
    // <+1568>
    paragraphStyle.allowsDefaultTighteningForTruncation = context.allowsTightening
    
    if let lineHeight = lineHeight ?? context.lineHeight {
        // <+1864>
        withUnsafePointer(to: lineHeight) { pointer in
            let rawValue = unsafe CTLineHeightToNSParagraphStyleBaselineIntervalType(pointer)
            assert(rawValue <= UInt(Int.max))
            let baselineIntervalType = unsafe NSBaselineIntervalType(rawValue: rawValue).unsafelyUnwrapped
            
            let baselineInterval = unsafe CTLineHeightToNSParagraphStyleBaselineInterval(pointer)
            
            paragraphStyle.setBaselineIntervalType(baselineIntervalType)
            paragraphStyle.setBaselineInterval(baselineInterval)
        }
        
        // <+1952>
    } else {
        // <+1828>
        // <+1952>
    }
    
    // <+1952>
    return paragraphStyle
}

func makeParagraphStyle(
    environment: EnvironmentValues,
    alignment: AttributedString.TextAlignment?,
    fallbackAlignment: Text.AlignmentStrategy.Storage,
    writingDirection: AttributedString.WritingDirection?,
    fallbackWritingDirection: Text.WritingDirectionStrategy.Storage,
    lineHeight: AttributedString.LineHeight?
) -> NSMutableParagraphStyle {
    let context = ParagraphStyleResolutionContext(environment)
    
    return makeParagraphStyle(
        context: context,
        alignment: alignment,
        fallbackAlignment: fallbackAlignment,
        writingDirection: writingDirection,
        fallbackWritingDirection: fallbackWritingDirection,
        lineHeight: lineHeight
    )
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
