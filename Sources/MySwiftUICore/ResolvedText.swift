// 7AFAB46D18FA6D189589CFA78D8B2B2E
internal import Foundation
package import UIFoundation
internal import AttributeGraph

extension Text {
    package struct ResolveOptions : OptionSet {
        static var includeAccessibility: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 0)
        }
        
        static var foregroundKeyColor: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 1)
        }
        
        static var writeAuxiliaryMetadata: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 2)
        }
        
        static var includeTransitions: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 3)
        }
        
        static var disableLinkColor: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 4)
        }
        
        static var allowsKeyColors: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 5)
        }
        
        static var allowsTextSuffix: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 6)
        }
        
        static var includeSupportForRepeatedResolution: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 7)
        }
        
        static var ignoreMarkdown: Text.ResolveOptions {
            return Text.ResolveOptions(rawValue: 1 << 8)
        }
        
        package let rawValue: Int
        
        package init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
    
    struct Resolved : ResolvedTextContainer {
        var style: Text.Style // 0x0
        private(set) var attributedString: NSMutableAttributedString? // 0x14 (offset field)
        var includeDefaultAttributes: Bool // 0x18 (offset field)
        var idiom: AnyInterfaceIdiom? // 0x1c (offset field)
        var properties: Text.ResolvedProperties // 0x20 (offset field)
        
        init() {
            self.style = Text.Style()
            self.attributedString = nil
            self.includeDefaultAttributes = true
            self.idiom = nil
            self.properties = Text.ResolvedProperties()
        }
        
        mutating func append<S>(_ string: S, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool) where S : StringProtocol {
            assertUnimplemented()
        }
        
        mutating func append(_ attributedString: NSAttributedString, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool) {
            // x27
            let length_1: Int
            if let string = self.attributedString {
                length_1 = string.length
            } else {
                length_1 = 0
            }
            
            // x26
            let length_2 = attributedString.length
            
            unsafe attributedString.enumerateAttributes(
                in: NSRange(location: 0, length: length_2),
                options: []
            ) { attributes, range, _ in
                // $s7SwiftUI4TextV8ResolvedV6append_2in4with19isUniqueSizeVariantySo18NSAttributedStringC_AA17EnvironmentValuesVAC14ResolveOptionsVSbtFySDySo0lM3KeyaypG_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA
                // $s7SwiftUI4TextV8ResolvedV6append_2in4with19isUniqueSizeVariantySo18NSAttributedStringC_AA17EnvironmentValuesVAC14ResolveOptionsVSbtFySDySo0lM3KeyaypG_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_
                var remainingAttributes = attributes
                var style = self.style
                remainingAttributes.transferAttributedStringStyles(to: &style)
                
                if attributes[.kitLink] != nil {
                    if
                        !options.contains(.disableLinkColor) &&
                            (attributes[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.name)] == nil)
                    {
                        if let tintColor = environment.tintColor {
                            style.color = .explicit(AnyShapeStyle(tintColor))
                        } else if let resolvedTextProvider = environment.resolvedTextProvider {
                            style.color = .explicit(AnyShapeStyle(resolvedTextProvider.defaultLinkColor(for: environment)))
                        } else {
                            style.color = .explicit(AnyShapeStyle(Color(box: ColorBox(Color.AccentColorProvider()))))
                        }
                        
                        // <+536>
                    } else {
                        // <+536>
                    }
                    
                    // <+536>
                    self.properties.links.ranges.append(NSRange(location: range.location + length_1, length: range.length))
                } else {
                    // <+676>
                }
                
                let string = attributedString
                    .attributedSubstring(from: range)
                    .string
                    .caseConvertedIfNeeded(environment)
                
                let other = style.nsAttributes(
                    content: { 
                        // $s7SwiftUI25PlatformAttributeResolverV18platformAttributes3for019includeDefaultValueG0SDySo21NSAttributedStringKeyaypG10Foundation0D9ContainerV_SbtFSSycfU_TA
                        return string
                    },
                    environment: environment,
                    includeDefaultAttributes: self.includeDefaultAttributes,
                    with: options,
                    properties: &self.properties
                )
                
                remainingAttributes.merge(other) { lhs, _ in
                    return lhs
                }
                
                self.append(string, with: remainingAttributes, in: environment)
                
                guard self.attributedString!.isEmptyOrTerminatedByParagraphSeparator else {
                    return
                }
                
                self.properties.markParagraphBoundary(at: self.attributedString!.length, in: self.attributedString!, environment: environment)
            }
            
            // <+364>
            if self.attributedString == nil {
                self.attributedString = NSMutableAttributedString(attributedString: attributedString)
            }
            
            self.properties.features.formUnion(isUniqueSizeVariant ? [.isUniqueSizeVariant] : [])
        }
        
        mutating func append(_ image: Image.Resolved, in environment: EnvironmentValues, with options: Text.ResolveOptions) {
            assertUnimplemented()
        }
        
        mutating func append<T>(resolvable: T, in environment: EnvironmentValues, with options: Text.ResolveOptions, transition: ContentTransition?) where T : ResolvableStringAttribute {
            assertUnimplemented()
        }
        
        fileprivate mutating func append(_ string: String, with attributes: [NSAttributedString.Key: Any], in environment: EnvironmentValues) {
            var string = string.caseConvertedIfNeeded(environment)
            
            if environment.shouldRedactContent {
                string = String(repeating: "􀮷", count: string.count)
            }
            
            if environment.sensitiveContent {
                self.properties.features.formUnion(.sensitive)
            }
            
            if let attributedString {
                // <+316>
                let other = NSAttributedString(string: string, attributes: attributes)
                attributedString.append(other)
            } else {
                // <+508>
                self.attributedString = NSMutableAttributedString(string: string, attributes: attributes)
            }
        }
        
        func finalized(in environment: EnvironmentValues) -> NSMutableAttributedString? {
            assertUnimplemented()
        }
        
        func nsAttributes(content: (() -> String)?, in environment: EnvironmentValues, with options: Text.ResolveOptions, properties: inout Text.ResolvedProperties) -> [NSAttributedString.Key : Any] {
            assertUnimplemented()
        }
        
    }
    
    struct ResolvedString : ResolvedTextContainer {
        var style: Text.Style
        var idiom: AnyInterfaceIdiom?
        var string: String
        var hasResolvableAttributes: Bool
        
        var properties: Text.ResolvedProperties {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        mutating func append<S>(_ string: S, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool) where S : StringProtocol {
            let str = String(string)
            let converted = str.caseConvertedIfNeeded(environment)
            
            if environment.shouldRedactContent {
                self.string.append(String(repeating: "\u{100BB7}", count: converted.count))
            } else {
                self.string.append(converted)
            }
        }
        
        mutating func append(_ attributedString: NSAttributedString, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool) {
            append(attributedString.string, in: environment, with: options)
        }
        
        func append(_ image: Image.Resolved, in environment: EnvironmentValues, with options: Text.ResolveOptions) {
            assertUnimplemented()
        }
        
        func append<T>(resolvable: T, in environment: EnvironmentValues, with options: Text.ResolveOptions, transition: ContentTransition?) where T : ResolvableStringAttribute {
            assertUnimplemented()
        }
    }
    
    package struct ResolvedProperties {
        var insets: EdgeInsets // 0x0
        var features: Text.ResolvedProperties.Features // 0x20
        var styles: [_ShapeStyle_Pack.Style] // 0x28
        var transitions: [Text.ResolvedProperties.Transition] // 0x30
        var suffix: ResolvedTextSuffix // 0x38
        var customAttachments: Text.ResolvedProperties.CustomAttachments // 0x70
        var paragraph: Text.ResolvedProperties.Paragraph // 0x78
        private(set) var multilineTextAlignment: TextAlignment? // 0x98
        var links: Text.ResolvedProperties.Links // 0xa0
        
        init() {
            self.features = []
            self.insets = .zero
            self.styles = []
            self.transitions = []
            self.suffix = .none
            self.customAttachments = Text.ResolvedProperties.CustomAttachments(characterIndices: [])
            self.paragraph = Text.ResolvedProperties.Paragraph(
                compositionLanguage: .none,
                languageIdentifiers: [],
                cachedStyle: nil,
                startIndex: 0
            )
            self.multilineTextAlignment = nil
            self.links = Text.ResolvedProperties.Links(ranges: [])
        }
        
        mutating func markParagraphBoundary(at index: Int, in attributedString: NSAttributedString, environment: EnvironmentValues) {
            let startIndex = self.paragraph.startIndex
            
            guard
                let paragraghStyle = self.paragraph.markParagraphBoundary(
                    at: index,
                    in: attributedString,
                    environment: environment
                ),
                (startIndex == 0 || self.multilineTextAlignment != nil),
                let textAlignment = paragraghStyle.textAlignment(for: environment.layoutDirection)
            else {
                return
            }
            
            if let multilineTextAlignment {
                if multilineTextAlignment == textAlignment {
                    self.multilineTextAlignment = textAlignment
                } else {
                    self.multilineTextAlignment = nil
                }
            } else {
                self.multilineTextAlignment = textAlignment
            }
        }
        
        mutating func addCustomStyle(_ style: _ShapeStyle_Pack.Style) -> Color.ResolvedHDR {
            /*
             self -> x20
             style -> x0 -> x23
             return pointer -> x8 -> x24
             */
            // x27 + 0x180 (sp + 0x210)
            let copy_1 = style
            
            if case .color(var resolved) = copy_1.fill {
                // <+100>
                if copy_1.blend == .normal {
                    // <+328>
                    if copy_1.effects.isEmpty {
                        resolved.opacity = copy_1.opacity * resolved.opacity
                        return resolved
                    } else {
                        // <+412>
                    }
                } else {
                    // <+412>
                }
            } else {
                // <+412>
            }
            
            // <+412>
            for (index, _style) in self.styles.enumerated() {
                if _style == style {
                    // <+1260>
                    return Color.ResolvedHDR(
                        Color.Resolved(
                            linearRed: -1,
                            linearGreen: -1,
                            linearBlue: Float(UInt(bitPattern: index)) / 1024.0,
                            opacity: 1
                        ),
                        headroom: nil
                    )
                }
            }
            
            // <+1084>
            let count = self.styles.count
            
            self.styles.append(style)
            self.features.insert(.keyColor)
            
            return Color.ResolvedHDR(
                Color.Resolved(
                    linearRed: -1,
                    linearGreen: -1,
                    linearBlue: Float(UInt(bitPattern: count)) / 1024.0,
                    opacity: 1
                ),
                headroom: nil
            )
        }
    }
}

extension Text.ResolvedProperties {
    struct CustomAttachments {
        var characterIndices: [Int]
    }
    
    package struct Features : OptionSet {
        static var keyColor: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 0)
        }
        
        static var attachments: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 1)
        }
        
        static var sensitive: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 2)
        }
        
        static var customRenderer: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 3)
        }
        
        static var useTextLayoutManager: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 4)
        }
        
        static var useTextSuffix: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 5)
        }
        
        static var produceTextLayout: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 6)
        }
        
        static var checkInterpolationStrategy: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 7)
        }
        
        static var isUniqueSizeVariant: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 8)
        }
        
        static var isStandaloneSizeVariant: Text.ResolvedProperties.Features {
            return Text.ResolvedProperties.Features(rawValue: 1 << 9)
        }
        
        package let rawValue: UInt16
        
        package init(rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
    
    struct Transition {
        private(set) var transition: ContentTransition
    }
    
    struct Paragraph {
        var compositionLanguage: NSCompositionLanguage // 0x0
        var languageIdentifiers: Set<String> // 0x8
        var cachedStyle: NSMutableParagraphStyle? // 0x10
        private(set) var startIndex: Int // 0x18
    }
    
    struct Links {
        var ranges: [NSRange]
        
        init(ranges: [NSRange] = []) {
            self.ranges = ranges
        }
    }
}

package protocol ResolvedTextContainer {
    var style: Text.Style { get set }
    var properties: Text.ResolvedProperties { get set }
    var idiom: AnyInterfaceIdiom? { get }
    
    mutating func append<S>(_ string: S, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool) where S : StringProtocol
    mutating func append(_ attributedString: NSAttributedString, in environment: EnvironmentValues, with options: Text.ResolveOptions, isUniqueSizeVariant: Bool)
    mutating func append(_ image: Image.Resolved, in environment: EnvironmentValues, with options: Text.ResolveOptions)
    mutating func append<T>(resolvable: T, in environment: EnvironmentValues, with options: Text.ResolveOptions, transition: ContentTransition?) where T : ResolvableStringAttribute
}

extension ResolvedTextContainer {
    mutating func append(_ attributedString: NSAttributedString, in environment: EnvironmentValues, with options: Text.ResolveOptions) {
        let isUniqueSizeVariant = environment.textSizeVariant == .regular
        append(attributedString, in: environment, with: options, isUniqueSizeVariant: isUniqueSizeVariant)
    }
    
    mutating func append<S>(_ string: S, in environment: EnvironmentValues, with options: Text.ResolveOptions) where S : StringProtocol {
        let isUniqueSizeVariant = environment.textSizeVariant == .regular
        append(string, in: environment, with: options, isUniqueSizeVariant: isUniqueSizeVariant)
    }
}

struct ResolvedTextHelper : SizeFittingTextResolver {
    @Attribute private(set) var time: Time // 0x0
    @WeakAttribute var referenceDate: Date?? // 0x4
    let includeDefaultAttributes: Bool // 0xc
    let allowsKeyColors: Bool // 0xd
    let archiveOptions: ArchivedViewInput.Value // 0xe
    let features: Text.ResolvedProperties.Features // 0x10
    let attachmentsAsAuxiliaryMetadata: Bool // 0x12
    let allowsAccessibilityAttributes: Bool // 0x13
    let idiom: AnyInterfaceIdiom // 0x18
    let tracker: PropertyList.Tracker // 0x28
    private(set) var lastText: Text? // 0x30
    var nextUpdate: ResolvedTextHelper.NextUpdate // 0x50 (offset field : 0x3c)
    private(set) var sizeVariant: TextSizeVariant // 0x78 (offset field : 0x40)
    
    typealias Input = (text: Text?, env: EnvironmentValues, renderer: TextRendererBoxBase?)
    typealias Engine = StyledTextLayoutEngine
    
    func shouldUpdate(for input: Self.Input, inputChanged: Bool) -> Bool {
        assertUnimplemented()
    }
    
    func value(for input: Self.Input) -> SizeFittingTextCacheValue<Self.Engine> {
        assertUnimplemented()
    }
    
    var narrowerVariant: Self {
        assertUnimplemented()
    }
    
    func layoutPriority() -> Double {
        assertUnimplemented()
    }
    
    func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    func requiresSpacingProjection() -> Bool {
        assertUnimplemented()
    }
    
    func spacing() -> Spacing {
        assertUnimplemented()
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        assertUnimplemented()
    }
    
    func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat {
        assertUnimplemented()
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize) -> _Placement {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        assertUnimplemented()
    }
    
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        assertUnimplemented()
    }
    
    func requiresTrueDepthLayout() -> Bool {
        assertUnimplemented()
    }
    
    var debugContentDescription: String? {
        assertUnimplemented()
    }
    
    mutating func resolve(
        _ text: Text?,
        with environment: EnvironmentValues,
        sizeFitting: Bool
    ) -> ResolvedStyledText? {
        /*
         self -> x20 -> x25
         text -> x0/x1/x2/x3 -> x19 + 0x1c0 (sp + 0x480) / x19 + 0x1c8 / x19 + 0x1d0 / x26
         environment -> x4 -> x20
         sizeFitting -> w5 -> x19 + 0x120 (sp + 0x3e0)
         */
        // <+1188>
        self.tracker.reset()
        
        // <+1476>
        guard var text else {
            // <+1504>
            self.nextUpdate = .none
            return nil
        }
       
        // <+1552>
        var env = EnvironmentValues(environment.plist, tracker: self.tracker)
        
        // <+1664>
        // self -> x25 -> x19 + 0x1d8 (sp + 0x498)
        if let referenceDate {
            env.resolvableStringReferenceDate = referenceDate
        }
        
        // <+1816>
        if self.sizeVariant != .regular {
            env.textSizeVariant = self.sizeVariant
        }
        
        // <+2008>
        self.lastText = text
        
        if self.includeDefaultAttributes {
            // <+2064>
            var shape = _ShapeStyle_Shape(
                operation: .prepareText(level: 0),
                result: .none,
                environment: env,
                foregroundStyle: nil,
                bounds: nil,
                role: .stroke,
                substrate: nil
            )
            
            shape.activeRecursiveStyles = [.foreground]
            
            let style = env.currentForegroundStyle ?? HierarchicalShapeStyle.sharedPrimary
            style._apply(to: &shape)
            
            if shape.activeRecursiveStyles.contains(.foreground) {
                shape.activeRecursiveStyles.subtract(.foreground)
            }
            
            if case .preparedText(let result) = shape.result {
                // <+2376>
                text = result.apply(to: text)
            }
        } else {
            // <+2264>
        }
        
        var options: Text.ResolveOptions
        let includeDefaultAttributes: Bool
        
        if env.disableLinkColor {
            if self.allowsAccessibilityAttributes {
                // <+2308>
                options = [.disableLinkColor]
                let accessibilityEnabled = env.accessibilityEnabled
                
                // <+2600>
                if accessibilityEnabled {
                    options.formUnion([.includeAccessibility])
                }
                
                if self.attachmentsAsAuxiliaryMetadata {
                    // <+2628>
                    options.formUnion([.writeAuxiliaryMetadata])
                    includeDefaultAttributes = true
                } else {
                    // <+4076>
                    includeDefaultAttributes = false
                    options.formUnion([.includeTransitions])
                }
            } else {
                // <+2336>
                includeDefaultAttributes = self.attachmentsAsAuxiliaryMetadata
                options = self.attachmentsAsAuxiliaryMetadata ? [.writeAuxiliaryMetadata, .disableLinkColor] : [.includeTransitions, .disableLinkColor]
            }
            
            // <+2688>
        } else {
            // <+2552>
            if self.allowsAccessibilityAttributes {
                options = []
                let accessibilityEnabled = env.accessibilityEnabled
                
                if accessibilityEnabled {
                    options.formUnion([.includeAccessibility])
                }
                
                if self.attachmentsAsAuxiliaryMetadata {
                    // <+2628>
                    options.formUnion([.writeAuxiliaryMetadata])
                    includeDefaultAttributes = true
                } else {
                    // <+4076>
                    includeDefaultAttributes = false
                    options.formUnion([.includeTransitions])
                }
            } else {
                includeDefaultAttributes = self.attachmentsAsAuxiliaryMetadata
                options = self.attachmentsAsAuxiliaryMetadata ? [.writeAuxiliaryMetadata] : [.includeTransitions]
            }
        }
        
        if self.allowsKeyColors {
            options.formUnion([.allowsKeyColors])
        }
        
        // <+2688>
        if self.features.contains(.useTextSuffix) {
            options.formUnion([.allowsTextSuffix])
        }
        
        if self.archiveOptions.flags.contains(.isArchived) {
            options.formUnion([.includeSupportForRepeatedResolution])
        }
        
        // <+2712>
        // x19 + 0x170 / x19 + 0x510 / x19 + 0x160
        // inlined
        let (resolved, properties, resolutionDate): (NSMutableAttributedString?, Text.ResolvedProperties, Date?) = unsafe withStableDate(for: self.time) { stableDate in
            // inlined
            unsafe env.setLazyStringResolutionDate(stableDate)
            
            // <+2972>
            let result = text.resolveAttributedStringAndProperties(
                in: env,
                includeDefaultAttributes: self.includeDefaultAttributes || includeDefaultAttributes,
                options: options,
                idiom: self.idiom
            )
            
            let date = unsafe stableDate.pointer.pointee
            env.stringResolutionDate = date
            return (result.0, result.1, date)
        }
        
        // <+3404>
        var x190xbc = false
        
        for modifier in text.modifiers {
            guard case .anyTextModifier(let modifier) = modifier else {
                continue
            }
            
            if modifier is CollapsibleTextModifier {
                x190xbc = true
                break
            }
        }
        
        // <+3512>
        let features = properties.features.union(self.features)
        var layoutProperties = env.textLayoutProperties
        
        if let alignment = properties.multilineTextAlignment {
            layoutProperties.multilineTextAlignment = alignment
        } 
        
        layoutProperties.flags.subtract(.unknown1)
        if sizeFitting {
            layoutProperties.flags.formUnion(.unknown1)
        }
        
        let flag: Bool
        if layoutProperties.writingMode == .verticalRightToLeft {
            // <+4248>
            flag = true
        } else if !features.intersection([.customRenderer, .useTextLayoutManager, .produceTextLayout, .checkInterpolationStrategy]).isEmpty {
            // <+4248>
            flag = true
        } else if !properties.customAttachments.characterIndices.isEmpty {
            // <+4248>
            flag = true
        } else if case .none = properties.suffix {
            // <+4104>
            flag = layoutProperties.textShape.hasExclusion
        } else {
            // <+4248>
            flag = true
        }
        
        let result: ResolvedStyledText
        if flag {
            result = ResolvedStyledText.TextLayoutManager(
                storage: resolved,
                layoutProperties: layoutProperties,
                layoutMargins: nil,
                stylePadding: properties.insets.negatedInsets,
                archiveOptions: self.archiveOptions,
                isCollapsible: x190xbc,
                features: features,
                suffix: properties.suffix,
                attachments: properties.customAttachments,
                styles: properties.styles,
                transitions: properties.transitions,
                scaleFactorOverride: nil,
                links: properties.links
            )
        } else {
            result = ResolvedStyledText.StringDrawing(
                storage: resolved,
                layoutProperties: layoutProperties,
                layoutMargins: nil,
                stylePadding: properties.insets.negatedInsets,
                archiveOptions: self.archiveOptions,
                isCollapsible: x190xbc,
                features: features,
                suffix: properties.suffix,
                attachments: properties.customAttachments,
                styles: properties.styles,
                transitions: properties.transitions,
                scaleFactorOverride: nil,
                links: properties.links
            )
        }
        
        // <+5544>
        let isDynamic: Bool
        if let storage = result.storage {
            isDynamic = storage.isDynamic
        } else {
            isDynamic = false
        }
        
        if self.archiveOptions.flags.contains(.isArchived) {
            // <+5632>
            self.nextUpdate = .none
        } else {
            // <+5584>
            if self.referenceDate != nil, let referenceDate, referenceDate != nil {
                // <+7240>
                self.nextUpdate = .none
            } else {
                // <+6784>
                if isDynamic {
                    // <+6800>
                    let reduceFrequency = env.isLuminanceReduced
                    let lastTime = self.time
                    
                    let lastDate: Date
                    if let resolutionDate {
                        lastDate = resolutionDate
                    } else {
                        _ = self.time
                        lastDate = .now
                    }
                    
                    self.nextUpdate = .recipe(
                        lastTime: lastTime,
                        lastDate: lastDate,
                        reduceFrequency: reduceFrequency,
                        resolved: result
                    )
                } else {
                    // <+7240>
                    self.nextUpdate = .none
                }
            }
        }
        
        return result
    }
}

extension ResolvedTextHelper {
    enum NextUpdate {
        case time(Time)
        case recipe(lastTime: Time, lastDate: Date, reduceFrequency: Bool, resolved: ResolvedStyledText)
        case none
        
        mutating func time() -> Time? {
            switch self {
            case .time(let time):
                // <+536>
                return time
            case .recipe(let lastTime, let lastDate, let reduceFrequency, let resolved):
                // <+280>
                if let storage = resolved.storage, storage.isDynamic {
                    let date = storage.updateSchedule.nextEntry(
                        after: lastDate,
                        mode: reduceFrequency ? .lowFrequency : .normal,
                        limit: 60
                    )
                    
                    let time = lastTime + date.timeIntervalSince(lastDate)
                    self = .time(time)
                    return time
                } else {
                    // <+564>
                    self = .time(.infinity)
                    return .infinity
                }
            case .none:
                // <+552>
                return nil
            }
        }
    }
}

extension EnvironmentValues {
    var disableLinkColor: Bool {
        get {
            return self[EnvironmentValues.DisableLinkColorKey.self]
        }
        set {
            self[EnvironmentValues.DisableLinkColorKey.self] = newValue
        }
    }
    
    fileprivate struct DisableLinkColorKey : EnvironmentKey {
        static var defaultValue: Bool {
            return false
        }
    }
}

extension Text.ResolvedProperties.Paragraph {
    mutating func markParagraphBoundary(at index: Int, in attributedString: NSAttributedString, environment: EnvironmentValues) -> NSParagraphStyle? {
        if let cachedStyle {
            if
                (cachedStyle.baseWritingDirection == .natural) &&
                    ((cachedStyle.horizontalAlignment() == .leading) || (cachedStyle.horizontalAlignment() == .trailing))
            {
                // <+176>
                let directions: [AttributedString.WritingDirection?] = self.languageIdentifiers.map { identifier in
                    let characterDirection = Locale(identifier: identifier)
                        .language
                        .characterDirection
                    
                    switch characterDirection {
                    case .unknown:
                        return nil
                    case .leftToRight:
                        return .leftToRight
                    case .rightToLeft:
                        return .rightToLeft
                    case .topToBottom:
                        return .leftToRight
                    case .bottomToTop:
                        return .rightToLeft
                    @unknown default:
                        return nil
                    }
                }
                
                let directionsSet = Set(directions)
                let direction: AttributedString.WritingDirection
                if directionsSet.count == 1, let _direction = (directionsSet.first ?? nil) {
                    // <+388>
                    direction = _direction
                } else {
                    // <+272>
                    if let _direction = attributedString.naturalWritingDirection(
                        in: NSRange(location: self.startIndex, length: index - self.startIndex)
                    ) {
                        // <+388>
                        direction = _direction
                    } else {
                        // <+308>
                        let writingMode = environment.writingMode
                        let layoutDirection = environment.layoutDirection
                        
                        if (writingMode == .verticalRightToLeft) || (layoutDirection != .rightToLeft) {
                            cachedStyle.baseWritingDirection = .leftToRight
                        } else {
                            cachedStyle.baseWritingDirection = .rightToLeft
                        }
                        
                        self.cachedStyle = nil
                        self.languageIdentifiers = []
                        self.startIndex = index
                        
                        return cachedStyle
                    }
                }
                
                // <+388>
                if direction == .rightToLeft {
                    cachedStyle.baseWritingDirection = .rightToLeft
                } else {
                    cachedStyle.baseWritingDirection = .leftToRight
                }
                
                self.cachedStyle = nil
                self.languageIdentifiers = []
                self.startIndex = index
                
                return cachedStyle
            } else {
                // <+76>
                self.cachedStyle = nil
                self.languageIdentifiers = []
                self.startIndex = index
                
                return cachedStyle
            }
        } else {
            // <+88>
            self.languageIdentifiers = []
            self.startIndex = index
            return nil
        }
    }
}
