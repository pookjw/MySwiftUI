// 68D51D45BC7225E72FB030F887E5A492
internal import UIKit
private import CoreGraphics
private import UIFoundation

extension NSAttributedString {
    static let oversizedScalarsWithoutEmoji: CharacterSet = {
        assertUnimplemented()
    }()
    @safe fileprivate static nonisolated(unsafe) let emptyString = NSAttributedString()
    
    final var isDynamic: Bool {
        if self.length < 1 {
            return false
        } else {
            _ = self.length
            return unsafe self.attribute(.updateSchedule, at: 0, effectiveRange: nil) != nil
        }
    }
    
    final var updateSchedule: any TimelineSchedule {
        assertUnimplemented()
    }
    
    final func replacingLineBreakModes(_: NSLineBreakMode) -> NSAttributedString {
        assertUnimplemented()
    }
    
    final func naturalWritingDirection(in: NSRange) -> AttributedString.WritingDirection? {
        assertUnimplemented()
    }
    
    final var maxFontMetrics: NSAttributedString.EncodedFontMetrics {
        assertUnimplemented()
    }
    
    final func oversizedDrawingMargin(from: CharacterSet) -> EdgeInsets {
        assertUnimplemented()
    }
    
    struct Metrics {
        fileprivate private(set) var size: CGSize
        private let scale: CGFloat
        private var firstBaseline: CGFloat
        private var lastBaseline: CGFloat
        private var baselineAdjustment: CGFloat
        private var requestedWidth: CGFloat
        private var numberOfLines: UInt?
        private var hasTruncatedRanges: Bool
    }
    
    struct EncodedFontMetrics {
        private(set) var capHeight: CGFloat // 0x0
        private(set) var ascender: CGFloat // 0x8
        private(set) var descender: CGFloat // 0x10
        private(set) var leading: CGFloat // 0x18
        private(set) var outsets: EdgeInsets // 0x20
    }
    
    struct MetricsCache {
        private(set) var kitCache: AnyObject? // 0x0
        let string: NSAttributedString // 0x8
        let lineLimit: Int? // 0x10
        let lowerLineLimit: Int? // 0x20
        let minScaleFactor: CGFloat // 0x30
        let bodyHeadOutdent: CGFloat // 0x38
        let pixelLength: CGFloat // 0x40
        let widthIsFlexible: Bool // 0x48
        let drawWithRequestedWidth: Bool // 0x49
        let isCollapsible: Bool // 0x4a
        private(set) var entries: [(CGSize, NSAttributedString.Metrics)] // 0x50
        
        fileprivate func findMetrics(requestedSize: CGSize, wantsNumberOfLineFragments: Bool) -> NSAttributedString.Metrics? {
            assertUnimplemented()
        }
        
        func metrics(requestedSize: CGSize, layoutMargins: EdgeInsets, wantsNumberOfLineFragments: Bool, context: TextDrawingContext) -> NSAttributedString.Metrics {
            assertUnimplemented()
        }
    }
}

extension NSMutableAttributedString {
    final func setUpdateSchedule(_ schedule: (any TimelineSchedule)?) {
        if let schedule {
            self.addAttribute(.updateSchedule, value: schedule, range: NSRange(location: 0, length: self.length))
        } else {
            self.removeAttribute(.updateSchedule, range: NSRange(location: 0, length: self.length))
        }
    }
}

extension NSAttributedString.Key {
    static let coreAXAttachment = NSAttributedString.Key(rawValue: "UIAccessibilityTokenAttachment")
    static let coreAXForegroundColor = NSAttributedString.Key(rawValue: "UIAccessibilityTokenForegroundColor")
    static let coreAXFontName = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontName")
    static let coreAXFontSize = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontSize")
    static let coreAXFontFamily = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontFamily")
    static let coreAXSecureToken = NSAttributedString.Key(rawValue: "UIAccessibilityTokenSecure")
    static let coreAXStrikethrough = NSAttributedString.Key(rawValue: "UIAccessibilityTokenStrikethrough")
    static let coreAXUnderline = NSAttributedString.Key(rawValue: "UIAccessibilityTokenUnderline")
    static let coreAXAlignment = NSAttributedString.Key(rawValue: "UIAccessibilityTokenParagraphAlignment")
    static let coreAXLink = NSAttributedString.Key(rawValue: "UIAccessibilityTokenLink")
    static let coreAXTextHeadingLevel = NSAttributedString.Key(rawValue: "UIAccessibilityTextAttributeHeadingLevel")
    static let coreAXSpeechPitch = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributePitch")
    static let coreAXSpeechPunctuation = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributePunctuation")
    static let coreAXSpeechSpellOut = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeSpellOut")
    static let coreAXSpeechIPANotation = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeIPANotation")
    static let coreAXTextualContext = NSAttributedString.Key(rawValue: "UIAccessibilityTextAttributeContext")
    static let coreAXSpeechAnnouncementPriority = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeAnnouncementPriority")
    static let coreAXSpeechLanguage = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeLanguage")
    
//    static let coreAXLabel = NSAttributedString.Key(rawValue: "SwiftUI.accessibilityLabel")
    static let coreAXLabel = NSAttributedString.Key(rawValue: "MySwiftUI.accessibilityLabel")
    
    static let coreAXDurationTimeMMSS = NSAttributedString.Key(rawValue: "UIAccessibilityTokenDurationTimeMMSS")
    
//    static let resolvableAttributeConfiguration = NSAttributedString.Key(rawValue: "SwiftUI.resolvableAttributeConfiguration")
    static let resolvableAttributeConfiguration = NSAttributedString.Key(rawValue: "MySwiftUI.resolvableAttributeConfiguration")
    
    static let _textScaleRatio = NSAttributedString.Key(rawValue: "NSTextScaleRatio")
    static let _textScaleStaticWeightMatching = NSAttributedString.Key(rawValue: "NSTextScaleStaticWeightMatching")
    static let kitFont = NSAttributedString.Key(rawValue: "NSFont")
    static let kitParagraphStyle = NSAttributedString.Key(rawValue: "NSParagraphStyle")
    static let kitForegroundColor = NSAttributedString.Key(rawValue: "NSColor")
    static let kitBackgroundColor = NSAttributedString.Key(rawValue: "NSBackgroundColor")
    static let kitLigature = NSAttributedString.Key(rawValue: "NSLigature")
    static let kitKern = NSAttributedString.Key(rawValue: "NSKern")
    static let kitTracking = NSAttributedString.Key(rawValue: "CTTracking")
    static let kitStrikethroughStyle = NSAttributedString.Key(rawValue: "NSStrikethrough")
    static let kitUnderlineStyle = NSAttributedString.Key(rawValue: "NSUnderline")
    static let kitStrokeColor = NSAttributedString.Key(rawValue: "NSStrokeColor")
    static let kitStrokeWidth = NSAttributedString.Key(rawValue: "NSStrokeWidth")
    static let kitShadow = NSAttributedString.Key(rawValue: "NSShadow")
    static let kitTextEffect = NSAttributedString.Key(rawValue: "NSTextEffect")
    static let kitAttachment = NSAttributedString.Key(rawValue: "NSAttachment")
    static let kitLink = NSAttributedString.Key(rawValue: "NSLink")
    static let kitBaselineOffset = NSAttributedString.Key(rawValue: "NSBaselineOffset")
    static let kitUnderlineColor = NSAttributedString.Key(rawValue: "NSUnderlineColor")
    static let kitStrikethroughColor = NSAttributedString.Key(rawValue: "NSStrikethroughColor")
    static let kitWritingDirection = NSAttributedString.Key(rawValue: "NSWritingDirection")
    static let kitGlyphInfo = NSAttributedString.Key(rawValue: "NSGlyphInfo")
    
//    static let updateSchedule = NSAttributedString.Key(rawValue: "SwiftUI.updateSchedule")
    static let updateSchedule = NSAttributedString.Key(rawValue: "MySwiftUI.updateSchedule")
    
    static let coreTextRunDelegate = NSAttributedString.Key(rawValue: "CTRunDelegate")
    
//    static let customAttachment = NSAttributedString.Key(rawValue: "SwiftUI.CustomAttachment")
    static let customAttachment = NSAttributedString.Key(rawValue: "MySwiftUI.CustomAttachment")
    
//    static let resolvableTextSegment = NSAttributedString.Key(rawValue: "SwiftUI.resolvableTextSegment")
    static let resolvableTextSegment = NSAttributedString.Key(rawValue: "MySwiftUI.resolvableTextSegment")
    
//    static let customAttributes = NSAttributedString.Key(rawValue: "SwiftUI.CustomAttributes")
    static let customAttributes = NSAttributedString.Key(rawValue: "MySwiftUI.CustomAttributes")
}

extension ResolvedStyledText {
    final class StringDrawing : ResolvedStyledText {
        private var cache: NSAttributedString.MetricsCache // 0x168
        
        override init(
            storage: NSAttributedString?,
            layoutProperties: TextLayoutProperties,
            layoutMargins: EdgeInsets?,
            stylePadding: EdgeInsets,
            archiveOptions: ArchivedViewInput.Value,
            isCollapsible: Bool,
            features: Text.ResolvedProperties.Features,
            suffix: ResolvedTextSuffix,
            attachments: Text.ResolvedProperties.CustomAttachments,
            styles: [_ShapeStyle_Pack.Style],
            transitions: [Text.ResolvedProperties.Transition],
            scaleFactorOverride: CGFloat?,
            links: Text.ResolvedProperties.Links
        ) {
            let sp0x1c: Bool
            if layoutProperties.flags.contains(.unknown0) {
                sp0x1c = true
            } else if let storage {
                if storage.isDynamic {
                    sp0x1c = archiveOptions.flags.contains(.isArchived)
                } else {
                    sp0x1c = false
                }
            } else {
                sp0x1c = false
            }
            
            // <+292>
            let string: NSAttributedString
            if let storage {
                // <+352>
                let scaleFactor = scaleFactorOverride ?? 1.0
                
                if !(scaleFactor == 1.0) {
                    string = storage._ui_attributedSubstring(
                        from: NSRange(location: 0, length: storage.length),
                        scaledByScaleFactor: scaleFactor
                    )
                } else {
                    string = storage
                }
            } else {
                // <+484>
                string = .emptyString
            }
            
            self.cache = NSAttributedString.MetricsCache(
                kitCache: nil,
                string: string,
                lineLimit: layoutProperties.lineLimit,
                lowerLineLimit: layoutProperties.lowerLineLimit,
                minScaleFactor: (scaleFactorOverride == nil) ? layoutProperties.minScaleFactor : 1.0,
                bodyHeadOutdent: layoutProperties.bodyHeadOutdent,
                pixelLength: layoutProperties.pixelLength,
                widthIsFlexible: sp0x1c,
                drawWithRequestedWidth: (layoutProperties.hyphenationFactor != 0),
                isCollapsible: isCollapsible,
                entries: []
            )
            
            super.init(
                storage: storage,
                layoutProperties: layoutProperties,
                layoutMargins: layoutMargins,
                stylePadding: stylePadding,
                archiveOptions: archiveOptions,
                isCollapsible: isCollapsible,
                features: features,
                suffix: suffix,
                attachments: attachments,
                styles: styles,
                transitions: transitions,
                scaleFactorOverride: scaleFactorOverride,
                links: links
            )
        }
        
        override var drawingMargins: EdgeInsets {
            assertUnimplemented()
        }
        
        override func sizeThatFits(_ size: _ProposedSize) -> CGSize {
            let metrics = self.cache.metrics(
                requestedSize: size.fixingUnspecifiedDimensions(
                    at: CGSize(width: CGFloat.infinity, height: CGFloat.infinity)
                ),
                layoutMargins: self.layoutMargins,
                wantsNumberOfLineFragments: false,
                context: .shared
            )
            
            return metrics.size
        }
        
        override func resetCache() {
            assertUnimplemented()
        }
        
        override var majorAxis: Axis {
            assertUnimplemented()
        }
        
        override func drawingScale(size: CGSize) -> CGFloat {
            assertUnimplemented()
        }
        
        override func spacing() -> Spacing {
            assertUnimplemented()
        }
        
        override func size(in size: CGSize) -> CGSize {
            assertUnimplemented()
        }
        
        override func metrics(in size: CGSize, layoutMargins: EdgeInsets?) -> NSAttributedString.Metrics {
            assertUnimplemented()
        }
        
        override func size(in size: CGSize, context: TextDrawingContext) -> CGSize {
            assertUnimplemented()
        }
        
        override func explicitAlignment(_ key: AlignmentKey, at size: CGSize) -> CGFloat? {
            assertUnimplemented()
        }
        
        override func draw(in: CGRect, with: CGSize, applyingMarginOffsets: Bool, containsResolvable: Bool, context: TextDrawingContext, renderer: TextRendererBoxBase?) {
            assertUnimplemented()
        }
        
        override func linkURL(at location: CGPoint, in size: CGSize) -> URL? {
            assertUnimplemented()
        }
        override func linksHoverEffectViewConfiguration() -> TextLinksHoverEffectViewConfiguration? {
            assertUnimplemented()
        }
    }
}

extension Dictionary where Key == NSAttributedString.Key, Value == Any {
    mutating func transferAttributedStringStyles(to style: inout Text.Style) {
        /*
         self -> x20 -> x25
         style -> x0 -> x19 + 0xf8
         */
        // <+552>
        if
            let font = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontAttribute.name)],
            let casted = font as? Font
        {
            style.baseFont = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontAttribute.name)] = nil
        }
        
        if
            let foregroundColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.name)],
            let casted = foregroundColor as? Color
        {
            style.color = .explicit(AnyShapeStyle(casted))
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.name)] = nil
        }
        
        if
            let backgroundColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute.name)],
            let casted = backgroundColor as? Color
        {
            style.backgroundColor = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute.name)] = nil
        }
        
        if
            let strikethroughStyle = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute.name)],
            let casted = strikethroughStyle as? Text.LineStyle
        {
            style.strikethrough = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute.name)] = nil
        }
        
        if
            let strikethroughColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.PrivateStrikethroughColorAttribute.name)],
            let casted = strikethroughColor as? Color
        {
            switch style.strikethrough {
            case .explicit:
                break
            case .implicit, .default:
                var lineStyle = Text.LineStyle.single
                lineStyle.color = casted
                style.strikethrough = .explicit(lineStyle)
            }
            
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.PrivateStrikethroughColorAttribute.name)] = nil
        }
        
        if
            let underlineStyle = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute.name)],
            let casted = underlineStyle as? Text.LineStyle
        {
            style.underline = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute.name)] = nil
        }
        
        if
            let encapsulation = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.EncapsulationAttribute.name)],
            let casted = encapsulation as? Text.Encapsulation
        {
            style.encapsulation = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.EncapsulationAttribute.name)] = nil
        }
        
        if
            let kern = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.KerningAttribute.name)],
            let casted = kern as? CGFloat
        {
            style.kerning = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.KerningAttribute.name)] = nil
        }
        
        if
            let tracking = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TrackingAttribute.name)],
            let casted = tracking as? CGFloat
        {
            style.tracking = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TrackingAttribute.name)] = nil
        }
        
        if
            let baselineOffset = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute.name)],
            let casted = baselineOffset as? CGFloat
        {
            style.baselineOffset = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute.name)] = nil
        }
        
        if let glyphInfo = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.GlyphInfoAttribute.name)] {
            style.glyphInfo = (glyphInfo as! CTGlyphInfo)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.GlyphInfoAttribute.name)] = nil
        }
        
        if
            let textScale = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TextScaleAttribute.name)],
            let casted = textScale as? Text.Scale
        {
            style.scale = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TextScaleAttribute.name)] = nil
        }
        
        if
            let superscript = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.SuperscriptAttribute.name)],
            let casted = superscript as? Text.Superscript
        {
            style.superscript = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.SuperscriptAttribute.name)] = nil
        }
        
        if
            let customAttributes = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute.name)],
            let casted = customAttributes as? Text.CustomAttributes
        {
            style.customAttributes.insert(contentsOf: casted.attributes, at: 0)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute.name)] = nil
        }
        
        if
            let fontModifiers = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontModifiersAttribute.name)],
            let casted = fontModifiers as? [AnyFontModifier]
        {
            style.fontModifiers.append(contentsOf: casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontModifiersAttribute.name)] = nil
        }
        
        // <+3020>
        if
            let intent = self[NSAttributedString.Key.inlinePresentationIntent],
            let rawValue = intent as? UInt
        {
            let intent = InlinePresentationIntent(rawValue: rawValue)

            if intent.contains(.emphasized) {
                // <+4668>
                style.fontModifiers.append(.static(Font.ItalicModifier.self))
            }
            
            if intent.contains(.stronglyEmphasized) {
                // <+4728>
                style.fontModifiers.append(.static(Font.BoldModifier.self))
            }
            
            if intent.contains(.code) {
                style.fontModifiers.append(.static(Font.MonospacedModifier.self))
                // <+4788>
            }
            
            if intent.contains(.strikethrough) {
                // <+4788>
                style.strikethrough = .explicit(.single)
            }
            
            // <+3160>
            self[NSAttributedString.Key.inlinePresentationIntent] = nil
            // <+3196>
        } else {
            // <+3192>
            // <+3196>
        }
        
        // <+3196>
        if
            style.typesettingConfiguration.language == .automatic,
            let languageIdentifier = self[NSAttributedString.Key.languageIdentifier],
            let casted = languageIdentifier as? String
        {
            style.typesettingConfiguration.language = .explicit(from: casted)
        }
        
        // <+3500>
        if
            let adaptiveImageGlyph = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute.name)],
            let casted = adaptiveImageGlyph as? AttributedString.AdaptiveImageGlyph
        {
            style.adaptiveImageGlyph = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute.name)] = nil
        }
        
        // <+3872>
        if
            let textAlignment = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.CoreTextAttributes.TextAlignmentAttribute.name)),
            let casted = textAlignment as? AttributedString.TextAlignment
        {
            style.alignment = casted
        }
        
        // <+4168>
        if
            let writingDirection = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.FoundationAttributes.WritingDirectionAttribute.name)),
            let casted = writingDirection as? AttributedString.WritingDirection
        {
            style.writingDirection = casted
        }
        
        if
            let lineHeight = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.CoreTextAttributes.LineHeightAttribute.name)),
            let casted = lineHeight as? AttributedString.LineHeight
        {
            style.lineHeight = casted
        }
        
        // <+4636>
    }
    
    mutating func setShadow(shadowStyle: ResolvedShadowStyle) {
        assertUnimplemented()
    }
}

extension Text.ResolvedProperties.Paragraph {
    mutating func style(
        environment: EnvironmentValues,
        alignment: AttributedString.TextAlignment?,
        writingDirection: AttributedString.WritingDirection?,
        lineHeight: AttributedString.LineHeight?
    ) -> NSParagraphStyle {
        if let cachedStyle {
            return cachedStyle
        }
        
        let paragraphStyle = makeParagraphStyle(
            environment: environment,
            alignment: alignment,
            fallbackAlignment: .layoutBased,
            writingDirection: writingDirection,
            fallbackWritingDirection: .contentBased,
            lineHeight: lineHeight
        )
        
        paragraphStyle.setCompositionLanguage(self.compositionLanguage)
        
        if environment.shouldRedactContent {
            // <+316>
            paragraphStyle.setFullyJustified(true)
            
            if paragraphStyle.baseWritingDirection == .natural {
                paragraphStyle.baseWritingDirection = (environment.layoutDirection == .rightToLeft) ? .rightToLeft : .leftToRight
            }
            
            // <+436>
            paragraphStyle.lineBreakMode = .byCharWrapping
        }
        
        self.cachedStyle = paragraphStyle
        return paragraphStyle
    }
}

extension Text.Style {
    func resolveAccessibilitySpeechAttributes(into: inout [NSAttributedString.Key: Any], environment: EnvironmentValues, options: AccessibilityCore.TextResolutionOptions) {
        assertUnimplemented()
    }
    
    func resolveAccessibilityTextAttributes(into: inout [NSAttributedString.Key: Any], environment: EnvironmentValues) {
        assertUnimplemented()
    }
}
