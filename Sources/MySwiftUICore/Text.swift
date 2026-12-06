// 641995D812913A47B866B20B88782376
public import Foundation
package import CoreGraphics
private import os.log
private import CoreText
package import UIFoundation
internal import AttributeGraph
package import Spatial
private import _MySwiftUICoreShims

@frozen public struct Text : Equatable, Sendable {
    @usableFromInline
    @frozen package enum Storage : Equatable {
        case verbatim(String)
        case anyTextStorage(AnyTextStorage)
        
        @usableFromInline
        package static func == (lhs: Text.Storage, rhs: Text.Storage) -> Bool {
            assertUnimplemented()
        }
        
        func resolve<T : ResolvedTextContainer>(into container: inout T, in environmentValues: EnvironmentValues, with options: Text.ResolveOptions) {
            switch self {
            case .verbatim(_):
                assertUnimplemented()
            case .anyTextStorage(let storage):
                storage.resolve(into: &container, in: environmentValues, with: options)
            }
        }
        
        func resolvesToEmpty(in environment: EnvironmentValues, with options: Text.ResolveOptions) -> Bool {
            assertUnimplemented()
        }
        
        func isStyled(options: Text.ResolveOptions) -> Bool {
            assertUnimplemented()
        }
        
        func allowsTypesettingLanguage() -> Bool {
            assertUnimplemented()
        }
    }
    
    @usableFromInline
    @frozen package enum Modifier : Equatable {
        case color(Color?) // 0x0
        case font(Font?) // 0x20
        case weight(Font.Weight?) // 0x40 / 0x41
        case kerning(CGFloat) // 0x60
        case tracking(CGFloat) // 0x80
        case baseline(CGFloat) // 0xa0
        case anyTextModifier(AnyTextModifier) // 0xc0
        case italic // 0xe0
        case rounded
        
        @usableFromInline
        package static func == (lhs: Text.Modifier, rhs: Text.Modifier) -> Bool {
            assertUnimplemented()
        }
        
        func modify(style: inout Text.Style, environment: EnvironmentValues) {
            switch self {
            case .color(let color):
                // <+64>
                if let color {
                    // <+68>
                    style.color = .explicit(style.color.foregrounddStyle(for: color, in: environment))
                } else {
                    // <+1016>
                    if isLinkedOnOrAfter(.v4) {
                        // <+1344>
                        style.color = .default
                    } else {
                        // <+1112>
                        style.color = .implicit
                    }
                }
            case .font(let font):
                // <+476>
                if let font {
                    // <+480>
                    style.baseFont = .explicit(font)
                } else {
                    // <+1132>
                    if isLinkedOnOrAfter(.v4) {
                        // <+1384>
                        style.baseFont = .default
                    } else {
                        // <+1228>
                        style.baseFont = .implicit
                    }
                }
            case .weight(let weight):
                // <+220>
                if let weight {
                    // <+800>
                    let modifier = AnyDynamicFontModifier(Font.WeightModifier(weight: weight))
                    style.fontModifiers.append(modifier)
                } else {
                    // <+256>
                    style.removeFontModifier(ofType: Font.WeightModifier.self)
                    
                    if isLinkedOnOrAfter(.v7) {
                        // <+992>
                    } else {
                        // <+1260>
                        style.removeFontModifier(ofType: Font.BoldModifier.self)
                    }
                }
            case .kerning(let value):
                // <+612>
                if isLinkedOnOrAfter(.v4) {
                    // <+884>
                    style.kerning = value
                } else {
                    // <+708>
                    style.kerning = (style.kerning ?? 0) + value
                }
            case .tracking(let value):
                // <+200>
                style.tracking = value
            case .baseline(let value):
                // <+508>
                _ = isLinkedOnOrAfter(.v4)
                style.baselineOffset = value
            case .anyTextModifier(let modifier):
                // <+444>
                modifier.modify(style: &style, environment: environment)
            case .italic:
                // <+764>
                style.fontModifiers.append(.static(Font.ItalicModifier.self))
            case .rounded:
                // <+896>
                style.fontModifiers.append(AnyDynamicFontModifier(Font.DesignModifier(design: .rounded)))
            }
        }
    }
    
    @usableFromInline
    package var storage: Text.Storage // 0x0
    @usableFromInline
    package var modifiers: [Text.Modifier] = [Modifier]() // 0x18
    
    @inlinable public init(verbatim content: String) {
        storage = .verbatim(content)
    }
    
    @_disfavoredOverload public init<S>(_ content: S) where S : StringProtocol {
        assertUnimplemented()
    }
    
    package func resolveString(in environment: EnvironmentValues, with options: Text.ResolveOptions = [], idiom: AnyInterfaceIdiom?) -> String {
        switch storage {
        case .verbatim(let string):
            return string
        case .anyTextStorage(_):
            var resolved = Text.ResolvedString(
                style: Text.Style(),
                idiom: idiom,
                string: "",
                hasResolvableAttributes: false
            )
            
            self.resolve(into: &resolved, in: environment, with: options)
            return resolved.string
        }
    }
    
    package func assertUnstyled(_ text: String, options: Text.ResolveOptions = []) {
        guard isDebuggerAttached else {
            return
        }
        
        guard isStyled(options: options) else {
            return
        }
        
        unsafe os_log(.fault, log: Log.runtimeIssuesLog, "Only unstyled text can be used with %s", text)
    }
    
    func isStyled(options: Text.ResolveOptions = []) -> Bool {
        switch storage {
        case .verbatim(_):
            guard !modifiers.isEmpty else {
                return false
            }
            
            assertUnimplemented()
        case .anyTextStorage(_):
            assertUnimplemented()
        }
    }
    
    func resolve<T : ResolvedTextContainer>(into container: inout T, in environment: EnvironmentValues, with options: Text.ResolveOptions) {
        let style = container.style
        
        if self.modifiers.isEmpty {
            self.storage.resolve(into: &container, in: environment, with: options)
        } else {
            for modifier in self.modifiers.reversed() {
                modifier.modify(style: &container.style, environment: environment)
            }
            
            self.storage.resolve(into: &container, in: environment, with: options)
            container.style = style
        }
    }
}

extension Text : View {
    nonisolated public static func _makeView(view: _GraphValue<Text>, inputs: _ViewInputs) -> _ViewOutputs {
        guard
            let presentation = inputs.requestedTextRepresentation,
            presentation.shouldMakeRepresentation(inputs: inputs)
        else {
            return Text.makeCommonAttributes(view: view, inputs: inputs)
        }
        
        // <+280>
        var outputs = Text.makeCommonAttributes(view: view, inputs: inputs)
        // x29 - 0x158
        let options = presentation.representationOptions(inputs: inputs)
        
        let helper = ResolvedTextHelper(
            time: inputs.time,
            referenceDate: inputs[ReferenceDateInput.self],
            includeDefaultAttributes: options.contains(.includeStyledText),
            allowsKeyColors: false,
            archiveOptions: inputs[ArchivedViewInput.self],
            features: [],
            attachmentsAsAuxiliaryMetadata: inputs.hasWidgetMetadata,
            allowsAccessibilityAttributes: options.contains(.includeAccessibility),
            idiom: inputs[InterfaceIdiomInput.self] ?? AnyInterfaceIdiom(idiom: .phone),
            tracker: PropertyList.Tracker(),
            lastText: nil,
            nextUpdate: .time(.zero),
            sizeVariant: TextSizeVariant(rawValue: 0)
        )
        
        let filter = ResolvedTextFilter(
            text: view.value,
            environment: inputs.environment,
            helper: helper
        )
        
        let context = Text.MakeRepresentableContext(
            text: Attribute(filter),
            referenceDate: inputs[ReferenceDateInput.self],
            environment: inputs.environment
        )
        
        presentation.makeRepresentation(
            inputs: inputs,
            context: Attribute(context),
            outputs: &outputs
        )
        
        return outputs
    }

    nonisolated public static func _makeViewList(view: _GraphValue<Text>, inputs: _ViewListInputs) -> _ViewListOutputs {
        if inputs[RequestedLeafContentType.self] {
            // <+68>
            var copy = inputs
            copy.addTraitKey(LeafContentType.TraitKey.self)
            copy.$traits = Attribute(Text.WriteTextTrait(traits: OptionalAttribute(copy.$traits)))
            
            return _ViewListOutputs.unaryViewList(view: view, inputs: copy)
        } else {
            // <+300>
            return _ViewListOutputs.unaryViewList(view: view, inputs: inputs)
        }
    }

    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        return 1
    }
    
    public func _resolveText(in environment: EnvironmentValues) -> String {
        assertUnimplemented()
    }
}

extension Text : PrimitiveView {}

extension Text {
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public init<Subject>(_ subject: Subject, formatter: Formatter) where Subject : ReferenceConvertible {
        assertUnimplemented()
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public init<Subject>(_ subject: Subject, formatter: Formatter) where Subject : NSObject {
        assertUnimplemented()
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public init<F>(_ input: F.FormatInput, format: F) where F : FormatStyle, F.FormatInput : Equatable, F.FormatOutput == String {
        assertUnimplemented()
    }
    
    @available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, *)
    public init<F>(_ input: F.FormatInput, format: F) where F : FormatStyle, F.FormatInput : Equatable, F.FormatOutput == AttributedString {
        assertUnimplemented()
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public init(_ image: Image) {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(timerInterval: ClosedRange<Date>, pauseTime: Date? = nil, countsDown: Bool = true, showsHours: Bool = true) {
        assertUnimplemented()
    }
    
    package init(dateFormat: String, timeZone: TimeZone?) {
        assertUnimplemented()
    }
    
    package init(dateFormatTemplate: String, timeZone: TimeZone?) {
        assertUnimplemented()
    }
    
    package init(progressInterval: ClosedRange<Date>, countsDown: Bool = true) {
        assertUnimplemented()
    }
    
    package init(variants: [Text]) {
        assertUnimplemented()
    }
}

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
                var attributes = attributes
                var style = self.style
                attributes.transferAttributedStringStyles(to: &style)
                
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
                
                var other = style.nsAttributes(
                    content: { 
                        // $s7SwiftUI25PlatformAttributeResolverV18platformAttributes3for019includeDefaultValueG0SDySo21NSAttributedStringKeyaypG10Foundation0D9ContainerV_SbtFSSycfU_TA
                        return string
                    },
                    environment: environment,
                    includeDefaultAttributes: self.includeDefaultAttributes,
                    with: options,
                    properties: &self.properties
                )
                
                other.merge(attributes) { _, rhs in
                    return rhs
                }
                
                self.append(string, with: other, in: environment)
                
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
        
        mutating func append(_: String, with: [NSAttributedString.Key: Any], in: EnvironmentValues) {
            assertUnimplemented()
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
    
    struct Sizing {
        private var storage: Text.Sizing.Storage
        private var modifiers: [AnyTextSizingModifier]
        
        func layoutMargins(
            for: NSAttributedString,
            metrics: inout NSAttributedString.EncodedFontMetrics?,
            layoutProperties: TextLayoutProperties
        ) -> EdgeInsets {
            assertUnimplemented()
        }
    }
}

extension Text.Sizing {
    enum Storage {
        case standard
        case uniformLineHeight
        case adjustsForOversizedCharacters
    }
}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension Text {
    public struct DateStyle : Sendable {
        public static let time: Text.DateStyle = {
            assertUnimplemented()
        }()
        
        public static let date: Text.DateStyle = {
            assertUnimplemented()
        }()
        
        public static let relative: Text.DateStyle = {
            assertUnimplemented()
        }()
        
        public static let offset: Text.DateStyle = {
            assertUnimplemented()
        }()
        
        public static let timer: Text.DateStyle = {
            assertUnimplemented()
        }()
        
        var units: NSCalendar.Unit {
            assertUnimplemented()
        }
    }
    
    public init(_ date: Date, style: Text.DateStyle) {
        assertUnimplemented()
    }
    
    public init(_ dates: ClosedRange<Date>) {
        assertUnimplemented()
    }
    
    public init(_ interval: DateInterval) {
        assertUnimplemented()
    }
}

@usableFromInline
package class AnyTextStorage {
    package init() {}
    
    package func resolve<C>(into container: inout C, in environment: EnvironmentValues, with options: Text.ResolveOptions) where C : ResolvedTextContainer {
        fatalError()
    }
    
    package func resolvesToEmpty(in environment: EnvironmentValues, with options: Text.ResolveOptions) -> Bool {
        assertUnimplemented()
    }
    
    package func isEqual(to other: AnyTextStorage) -> Bool {
        assertUnimplemented()
    }
    
    package func isStyled(options: Text.ResolveOptions) -> Bool {
        assertUnimplemented()
    }
    
    package func allowsTypesettingLanguage() -> Bool {
        return false
    }
    
    package var localizationInfo: _LocalizationInfo {
        assertUnimplemented()
    }
}

extension AnyTextStorage : @unchecked Sendable {
}

extension AnyTextStorage : CustomDebugStringConvertible {
    @usableFromInline package var debugDescription: String {
        assertUnimplemented()
    }
}

final class AttributedStringTextStorage : AnyTextStorage, @unchecked Sendable {
    private let str: AttributedString
    
    override func resolve<C>(into container: inout C, in environment: EnvironmentValues, with options: Text.ResolveOptions) where C : ResolvedTextContainer {
        let str = self.str
        let context = environment.attributeScopeContext
        let string = NSAttributedString(swiftUIAttributedString: str, in: context)
        container.append(string, in: environment, with: options)
    }
    
    override func resolvesToEmpty(in environment: EnvironmentValues, with options: Text.ResolveOptions) -> Bool {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextStorage) -> Bool {
        assertUnimplemented()
    }
    
    override func isStyled(options: Text.ResolveOptions) -> Bool {
        assertUnimplemented()
    }
    
    override func allowsTypesettingLanguage() -> Bool {
        return true
    }
    
    override var localizationInfo: _LocalizationInfo {
        assertUnimplemented()
    }
    
    init(str: AttributedString) {
        self.str = str
        super.init()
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

extension Text {
    package struct Style {
        var baseFont: Text.Style.TextStyleFont = .implicit // 0x0
        var fontModifiers: [AnyFontModifier] = [] // 0x8
        var color: Text.Style.TextStyleColor = .implicit // 0x10
        var backgroundColor: Color? = nil // 0x18
        var baselineOffset: CGFloat? = nil // 0x20
        var kerning: CGFloat? = nil // 0x30
        var tracking: CGFloat? = nil // 0x40
        var strikethrough: Text.Style.LineStyle = .implicit // 0x50
        var underline: Text.Style.LineStyle = .implicit // 0x60
        var encapsulation: Text.Encapsulation? = nil // 0x70
        private var speech: AccessibilitySpeechAttributes? = nil // 0xd8
        private var accessibility: AccessibilityTextAttributes? = nil // 0x100
        var glyphInfo: CTGlyphInfo? = nil // 0x128
        private(set) var shadow: TextShadowModifier? = nil // 0x130
        private(set) var transition: TextTransitionModifier? // 0x138
        var scale: Text.Scale? = nil // 0x140
        var superscript: Text.Superscript? = nil // 0x141
        var typesettingConfiguration = TypesettingConfiguration(languageAwareLineHeightRatio: .automatic) // 0x54 (offset field)
        var customAttributes: [TextAttributeModifierBase] = [] // 0x58 (offset field)
        var adaptiveImageGlyph: AttributedString.AdaptiveImageGlyph? = nil // 0x5c (offset field)
        var alignment: AttributedString.TextAlignment? = nil // 0x60 (offset field)
        var writingDirection: AttributedString.WritingDirection? = nil // 0x64 (offset field)
        var lineHeight: AttributedString.LineHeight? = nil // 0x68 (offset field)
        var clearedFontModifiers: Set<ObjectIdentifier> = [] // 0x6c (offset field)
        
        init() {}
        
        mutating func removeFontModifier<T : FontModifier>(ofType: T.Type) {
            assertUnimplemented()
        }
        
        mutating func addFontModifier<T : StaticFontModifier>(type: T.Type) {
            assertUnimplemented()
        }
        
        mutating func removeFontModifier<T : StaticFontModifier>(ofType: T.Type) {
            assertUnimplemented()
        }
        
        func fontTraits(in environment: EnvironmentValues) -> Font.ResolvedTraits {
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
        fileprivate(set) var links: Text.ResolvedProperties.Links // 0xa0
        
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
        
        mutating func markParagraphBoundary(at: Int, in: NSAttributedString, environment: EnvironmentValues) {
            assertUnimplemented()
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
    
    struct Superscript : Hashable {
        static var `default`: Text.Superscript {
            return Text.Superscript()
        }
    }
    
    struct CustomAttributes : Hashable {
        private(set) var attributes: [TextAttributeModifierBase]
    }
    
    public struct LineStyle : Hashable, Sendable {
        private(set) var nsUnderlineStyleValue: Int
        package var color: Color?
        
        public init(pattern: Pattern = .solid, color: Color? = nil) {
            self.nsUnderlineStyleValue = pattern.nsUnderlineStyle.union(.single).rawValue
            self.color = color
        }
        
        package init?(_nsUnderlineStyle: NSUnderlineStyle) {
            assertUnimplemented()
        }
        
        init?(_nsUnderlineStyleForTextEditing: NSUnderlineStyle) {
            guard !_nsUnderlineStyleForTextEditing.isEmpty else {
                return nil
                
            }
            self.nsUnderlineStyleValue = _nsUnderlineStyleForTextEditing.rawValue
            self.color = nil
        }

        public struct Pattern : Sendable {
            fileprivate let nsUnderlineStyle: NSUnderlineStyle
            
            public static let solid = Text.LineStyle.Pattern(nsUnderlineStyle: [])
            public static let dot = Text.LineStyle.Pattern(nsUnderlineStyle: [.patternDot])
            public static let dash = Text.LineStyle.Pattern(nsUnderlineStyle: [.patternDash])
            public static let dashDot = Text.LineStyle.Pattern(nsUnderlineStyle: [.patternDashDot])
            public static let dashDotDot = Text.LineStyle.Pattern(nsUnderlineStyle: [.patternDashDotDot])
        }

        public static let single = Text.LineStyle(
            pattern: Text.LineStyle.Pattern(nsUnderlineStyle: .single),
            color: nil
        )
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
        var compositionLanguage: NSCompositionLanguage
        var languageIdentifiers: Set<String>
        private(set) var cachedStyle: NSMutableParagraphStyle?
        private(set) var startIndex: Int
    }
    
    struct Links {
        fileprivate var ranges: [NSRange]
        
        init(ranges: [NSRange] = []) {
            self.ranges = ranges
        }
    }
}

extension Text.Storage : @unchecked Sendable {}
extension Text.Modifier : @unchecked Sendable {}

extension Text {
    @_disfavoredOverload public init(_ attributedContent: AttributedString) {
        self.storage = .anyTextStorage(AttributedStringTextStorage(str: attributedContent))
        self.modifiers = []
    }
}

extension Text {
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    public func textScale(_ scale: Text.Scale, isEnabled: Bool = true) -> Text { assertUnimplemented() }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
extension Text {
    public func customAttribute<T>(_ value: T) -> Text where T : TextAttribute { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text {
    public struct WritingDirectionStrategy : Hashable, Sendable {
        public static let layoutBased: Self = { assertUnimplemented() }()
        public static let contentBased: Self = { assertUnimplemented() }()
        public static let `default`: Self = { assertUnimplemented() }()
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text {
    public struct AlignmentStrategy : Hashable, Sendable {
        public static let layoutBased: Self = { assertUnimplemented() }()
        public static let writingDirectionBased: Self = { assertUnimplemented() }()
        public static let `default`: Self = { assertUnimplemented() }()
    }
}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension Text.DateStyle : Equatable {
    public static func == (a: Self, b: Self) -> Bool { assertUnimplemented() }
}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension Text.DateStyle : Codable {
    public func encode(to encoder: any Encoder) throws { assertUnimplemented() }
    public init(from decoder: any Decoder) throws { assertUnimplemented() }
}

extension Text {
    public var _localizationInfo: _LocalizationInfo { assertUnimplemented() }
}

@available(iOS, introduced: 13.0, deprecated: 26.0, message: "Use string interpolation on `Text` instead: `Text(\"Hello \\(name)\")`")
@available(macOS, introduced: 10.15, deprecated: 26.0, message: "Use string interpolation on `Text` instead: `Text(\"Hello \\(name)\")`")
@available(tvOS, introduced: 13.0, deprecated: 26.0, message: "Use string interpolation on `Text` instead: `Text(\"Hello \\(name)\")`")
@available(watchOS, introduced: 6.0, deprecated: 26.0, message: "Use string interpolation on `Text` instead: `Text(\"Hello \\(name)\")`")
extension Text {
    public static func + (lhs: Text, rhs: Text) -> Text { assertUnimplemented() }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension Text {
    public func textVariant<V>(_ preference: V) -> some View where V : TextVariantPreference {
        let result: Text = { assertUnimplemented() }()
        return result
    }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public protocol TextVariantPreference {
    var _preference: _TextVariantPreference<Self> { get }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct _TextVariantPreference<Preference> : Sendable where Preference : TextVariantPreference {}

extension Text.Encapsulation {
    struct Scale {
        private let nsScale: NSTextEncapsulationScale
    }
    
    struct Shape {
        private let nsShape: NSTextEncapsulationShape
    }
    
    struct Style {
        private let nsStyle: NSTextEncapsulationStyle
    }
    
    struct PlatterSize {
        private let nsPlatterSize: NSTextEncapsulationPlatterSize
    }
}

package struct AccessibilitySpeechAttributes {
    // TODO
}

struct AccessibilityTextAttributes {
    // TODO
}

final class TextShadowModifier : AnyTextModifier {
    let shadow: _ShadowEffect
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ shadow: _ShadowEffect) {
        self.shadow = shadow
        super.init()
    }
}

final class TextTransitionModifier : AnyTextModifier {
    let resolved: Text.ResolvedProperties.Transition
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ resolved: Text.ResolvedProperties.Transition) {
        self.resolved = resolved
        super.init()
    }
}

class TextAttributeModifierBase : AnyTextModifier, Hashable {
    static func == (lhs: TextAttributeModifierBase, rhs: TextAttributeModifierBase) -> Bool {
        return lhs.isEqual(to: rhs)
    }
    
    override func isStyled(options: Text.ResolveOptions) -> Bool {
        return true
    }
    
    func hash(into hasher: inout Hasher) {
        fatalError()
    }
}

extension String {
    func caseConvertedIfNeeded(_ environment: EnvironmentValues) -> String {
        guard let textCase = environment.textCase else {
            return self
        }
        
        let locale = environment.locale
        
        switch textCase {
        case .uppercase:
            return self.uppercased(with: locale)
        case .lowercase:
            return self.lowercased(with: locale)
        }
    }
}

extension Text {
    struct WriteTextTrait : Rule {
        @OptionalAttribute var traits: ViewTraitCollection?
        
        var value: ViewTraitCollection {
            assertUnimplemented()
        }
    }
}

package struct TextLayoutProperties : Equatable, ProtobufEncodableMessage, ProtobufDecodableMessage {
    package static func == (lhs: TextLayoutProperties, rhs: TextLayoutProperties) -> Bool {
        assertUnimplemented()
    }
    
    var lineLimit: Int? // 0x0
    var lowerLineLimit: Int? // 0x10
    var truncationMode: Text.TruncationMode // 0x19
    var multilineTextAlignment: TextAlignment // 0x1a
    var layoutDirection: LayoutDirection // 0x1b
    var transitionStyle: ContentTransition.Style // 0x1c
    var minScaleFactor: CGFloat // 0x20
    var lineSpacing: CGFloat // 0x28
    var lineHeightMultiple: CGFloat // 0x30
    var maximumLineHeight: CGFloat // 0x38
    var minimumLineHeight: CGFloat // 0x40
    var hyphenationFactor: CGFloat // 0x48
    var hyphenationDisabled: Bool // 0x50
    var writingMode: Text.WritingMode // 0x51
    var bodyHeadOutdent: CGFloat // 0x58
    var pixelLength: CGFloat // 0x60
    var textSizing: Text.Sizing // 0x68
    var textShape: TextShape // 0x78
    var flags: TextLayoutProperties.Flags // 0x90
    
    init() {
        assertUnimplemented()
    }
    
    init(from environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    init(_ environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    func update(_ environment: inout EnvironmentValues, from properties: TextLayoutProperties) {
        assertUnimplemented()
    }
    
    package init(from decoder: inout ProtobufDecoder) throws {
        assertUnimplemented()
    }
    
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
}

extension TextLayoutProperties {
    struct Flags : OptionSet {
        static var unknown0: TextLayoutProperties.Flags {
            return TextLayoutProperties.Flags(rawValue: 1 << 0)
        }
        
        static var unknown1: TextLayoutProperties.Flags {
            return TextLayoutProperties.Flags(rawValue: 1 << 1)
        }
        
        var rawValue: UInt8
    }
    
    fileprivate struct Key : DerivedEnvironmentKey {
        static func value(in environment: EnvironmentValues) -> TextLayoutProperties {
            return TextLayoutProperties(from: environment)
        }
    }
}

extension EnvironmentValues {
    @inline(always) // 원래 없음
    var textLayoutProperties: TextLayoutProperties {
        return self[TextLayoutProperties.Key.self]
    }
}

fileprivate struct ResolvedTextFilter : AsyncAttribute, StatefulRule {
    @Attribute private(set) var text: Text
    @Attribute private(set) var environment: EnvironmentValues
    private(set) var helper: ResolvedTextHelper
    
    static var flags: AnyAttribute.TypeFlags {
        return [.unknown5]
    }
    
    typealias Value = ResolvedStyledText
    
    mutating func updateValue() {
        let (text, textChanged) = self.$text.changedValue(options: [])
        let (environment, environmentChanged) = self.$environment.changedValue(options: [])
        
        let flag: Bool
        if self.hasValue {
            // <+168>
            if textChanged && !(self.helper.lastText == text) {
                // <+864>
                flag = true
            } else {
                // <+196>
                if environmentChanged && self.helper.tracker.hasDifferentUsedValues(environment.plist) {
                    // <+836>
                    // <+864>
                    flag = true
                } else {
                    // <+260>
                    if let d8 = self.helper.nextUpdate.time() {
                        // <+488>
                        let d9 = self.helper.time
                        
                        if !(d9 < d8) {
                            // <+864>
                            flag = true
                        } else {
                            // <+996>
                            flag = false
                        }
                    } else {
                        // <+996>
                        flag = false
                    }
                }
            }
        } else {
            // <+324>
            // <+864>
            flag = true
        }
        
        if flag {
            self.value = self.helper.resolve(text, with: environment, sizeFitting: false)!
        }
        
        // <+996>
        if let d8 = self.helper.nextUpdate.time() {
            var d0 = self.helper.time
            
            if !(d0 < d8) {
                // <+1216>
            } else {
                // <+1084>
                let graph = ViewGraph.current
                d0 = graph.nextUpdate.views.time
                
                if !(d8 < d0) {
                    // <+1204>
                } else {
                    graph.nextUpdate.views.time = d8
                    // <+1256>
                }
            }
        } else {
            // <+1216>
        }
        
        // <+1256>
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
    private(set) var nextUpdate: ResolvedTextHelper.NextUpdate // 0x50 (offset field : 0x3c)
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
        if case .verticalRightToLeft = layoutProperties.writingMode.storage {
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
        
        func time() -> Time? {
            assertUnimplemented()
        }
    }
}

protocol SizeFittingTextResolver : LayoutEngine {
    associatedtype Input
    associatedtype Engine
    
    func shouldUpdate(for input: Self.Input, inputChanged: Bool) -> Bool
    func value(for input: Self.Input) -> SizeFittingTextCacheValue<Self.Engine>
    var narrowerVariant: Self { get }
}

struct SizeFittingTextCacheValue<T> {
    var text: ResolvedStyledText
    var engine: T
    var renderer: TextRendererBoxBase?
}

struct StyledTextLayoutEngine {
    private var text: ResolvedStyledText
    private var renderer: TextRendererBoxBase?
}

struct TextRendererInput : ViewInput {
    static var defaultValue: WeakAttribute<TextRendererBoxBase> {
        return WeakAttribute()
    }
}

fileprivate struct TextChildQuery<T : TextAccessibilityProvider> : ScrapeableAttribute, AsyncAttribute, Rule {
    static func scrapeContent(from attribute: AnyAttribute) -> ScrapeableContent.Item? {
        assertUnimplemented()
    }
    
    @Attribute private(set) var resolvedText: ResolvedStyledText
    @Attribute private(set) var unresolvedText: Text
    @WeakAttribute var renderer: TextRendererBoxBase?
    @Attribute private(set) var environment: EnvironmentValues
    @Attribute private(set) var position: CGPoint
    @Attribute private(set) var size: ViewSize
    @Attribute private(set) var transform: ViewTransform
    let parentID: ScrapeableID
    
    var value: some View {
        let resolvedText = self.resolvedText
        let unresolvedText = self.unresolvedText
        let renderer = self.renderer
        
        let needsDrawingGroup: Bool
        if self.renderer != nil {
            needsDrawingGroup = self.environment.textRendererAddsDrawingGroup
        } else {
            needsDrawingGroup = false
        }
        
        let contentView = AccessibilityStyledTextContentView<T>(
            text: resolvedText,
            unresolvedText: unresolvedText,
            renderer: renderer,
            needsDrawingGroup: needsDrawingGroup
        )
        
        return contentView.body
    }
}

class AnyTextSizingModifier {
    func updateLayoutMargins(_ insets: inout EdgeInsets) {
        assertUnimplemented()
    }
    
    func isEqual(to modifier: AnyTextSizingModifier) -> Bool {
        assertUnimplemented()
    }
    
    init() {}
}

package struct StyledTextContentView : UnaryView, PrimitiveView, @preconcurrency ShapeStyledLeafView {
    @safe nonisolated(unsafe) var text: ResolvedStyledText
    var renderer: TextRendererBoxBase?
    var needsDrawingGroup: Bool
    
    init(text: ResolvedStyledText, renderer: TextRendererBoxBase?, needsDrawingGroup: Bool = false) {
        self.text = text
        self.renderer = renderer
        self.needsDrawingGroup = needsDrawingGroup
    }
    
    package func contains(points: UnsafeBufferPointer<Point3D>, size: CGSize) -> BitVector64 {
        assertUnimplemented()
    }
    
    package func contentPath(size: CGSize) -> Path {
        assertUnimplemented()
    }
    
    package func contentPath(size: CGSize, kind: ContentShapeKinds) -> Path {
        assertUnimplemented()
    }
    
    static var animatesSize: Bool {
        assertUnimplemented()
    }
    
    func mustUpdate(data: Self.ShapeUpdateData, position: Attribute<CGPoint>, environment: Attribute<EnvironmentValues>) -> Bool {
        assertUnimplemented()
    }
    
    func shape(in size: CGSize) -> (shape: _ShapeStyle_RenderedShape.Shape, frame: CGRect) {
        assertUnimplemented()
    }
    
    static var hasBackground: Bool {
        assertUnimplemented()
    }
    
    func backgroundShape(in size: CGSize) -> (shape: _ShapeStyle_RenderedShape.Shape, frame: CGRect) {
        assertUnimplemented()
    }
    
    func isClear(styles: _ShapeStyle_Pack) -> Bool {
        assertUnimplemented()
    }
    
    func finalPlacement(oldIndex: Int, oldPlacedSubviews: [_LazyLayout_PlacedSubview], newPlacedSubviews: [_LazyLayout_PlacedSubview], wasRemovedFromSubviews: Bool, context: AnyRuleContext) -> _Placement {
        assertUnimplemented()
    }
    
    package nonisolated static func _makeView(view: _GraphValue<StyledTextContentView>, inputs: _ViewInputs) -> _ViewOutputs {
        let modifier = LinksHoverEffectOverlayModifier.ModifierRule(text: view.value.text)
        
        return LinksHoverEffectOverlayModifier
            .makeDebuggableView(
                modifier: _GraphValue(modifier),
                inputs: inputs
            ) { _, inputs in
                // $s7SwiftUI31LinksHoverEffectOverlayModifierV9_makeView8modifier6inputs4bodyAA01_I7OutputsVAA11_GraphValueVyACG_AA01_I6InputsVAiA01_N0V_ANtctFZ03$s7a21UI21StyledTextContenti4V05_h21F04view6inputsAA01_F7m6VAA11_no6VyACG_x3_F6P22VtFZAhA01_K0V_AMtcfU0_AA0stuI0VXMtAKyASGTf1nnncn_n
                return self._makeInnerView(view: view, inputs: inputs)
            }
    }
    
    fileprivate nonisolated static func _makeInnerView(view: _GraphValue<StyledTextContentView>, inputs: _ViewInputs) -> _ViewOutputs {
        // x22 + 0x180 (sp + 0x230)
        let copy_1 = inputs
        // x22 + 0xc0 (sp + 0x170)
        var copy_2 = inputs
        // sp + 0x30
        let options_1 = copy_1.base.options
        // view -> sp + 0x34
        copy_2.base.options.subtract(.viewRequestsLayoutComputer)
        
        // <+180>
        copy_2.preferences.remove(ViewRespondersKey.self)
        // <+252>
        let pack = copy_1.base.cachedEnvironment.value.resolvedShapeStyles(
            for: copy_1,
            role: .stroke,
            mode: nil
        )
        
        var outputs: _ViewOutputs
        
        if copy_1.preferences.contains(DisplayList.Key.self) || copy_1.preferences.contains(ViewRespondersKey.self) {
            // <+376>
            if copy_1[ArchivedViewInput.self].flags.contains(.isArchived) {
                // <+708>
                let environment = Attribute(
                    StyledTextContentView.ArchivedTransitionEnvironment(
                        view: view.value,
                        environment: copy_1.environment
                    )
                )
                
                copy_2.environment = environment
                
                let effect = ContentTransitionEffect.Init(
                    environment: copy_2.environment,
                    defaultTransition: ContentTransition(
                        storage: .named(
                            ContentTransition.NamedTransition(
                                name: .text(different: true),
                                layoutDirection: nil,
                                style: nil
                            )
                        )
                    )
                )
                
                outputs = ContentTransitionEffect.makeDebuggableView(
                    modifier: _GraphValue(Attribute(effect)),
                    inputs: copy_2) { _, inputs in
                        // $s7SwiftUI15_RendererEffectPAAE05_makecD06effect6inputs4bodyAA12_ViewOutputsVAA11_GraphValueVyxG_AA01_I6InputsVAiA01_K0V_ANtctFZAA017ContentTransitionD0V_Tt3B503$s7a14UI21StyledTextni5V010_e63InnerF033_641995D812913A47B866B20B88782376LL4view6inputsAA01_F7j6VAA11_kl13VyACG_AA01_F6M21VtFZAiA01_Q0V_ANtcfU_AA0rsnI0VXMtAKyAUG09AttributeK09AttributeVyAA16_ShapeStyle_PackVGTf1nnnc_n
                        return StyledTextContentView.makeLeafView(
                            view: view,
                            inputs: inputs,
                            styles: pack,
                            interpolatorGroup: nil,
                            data: ()
                        )
                    }
                
                // <+1356>
            } else {
                // <+452>
                let group = _ShapeStyle_InterpolatorGroup()
                copy_2.containerPosition = copy_1.animatedPosition()
                
                // x22 + 0x120 (sp + 0x1d0)
                let copy_4 = copy_2
                
                outputs = StyledTextContentView.makeLeafView(
                    view: view,
                    inputs: copy_4,
                    styles: pack,
                    interpolatorGroup: group,
                    data: ()
                )
                
                outputs.interpolateDisplayList(
                    group: group,
                    content: view.value.text,
                    inputs: copy_1
                )
                
                // <+1356>
            }
            
            // <+1356>
        } else {
            // <+1296>
            outputs = StyledTextContentView.makeLeafView(
                view: view,
                inputs: copy_2,
                styles: pack,
                interpolatorGroup: nil,
                data: ()
            )
            // <+1356>
        }
        
        // <+1356>
        if options_1.contains(.viewRequestsLayoutComputer) {
            outputs.layoutComputer = Attribute(StyledTextLayoutComputer(textView: view.value))
        }
        
        // <+1440>
        if copy_1.preferences.contains(Text.LayoutKey.self) {
            let query = TextLayoutQuery(
                resolvedText: view.value.text,
                position: copy_1.position,
                size: copy_1.size.cgSize(),
                transform: copy_1.transform
            )
            
            outputs.preferences[Text.LayoutKey.self] = Attribute(query)
        }
        
        // <+1628>
        if copy_1.preferences.contains(ViewRespondersKey.self) {
            let filter = StyledTextResponderFilter(
                responder: StyledTextResponder(
                    view: view.value,
                    styles: pack,
                    inputs: copy_1
                )
            )
            
            outputs.preferences[ViewRespondersKey.self] = Attribute(filter)
        }
        
        // <+1872>
        if copy_1.preferences.contains(ContentShapePathData.self) {
            let pathData = Attribute(
                ContentResponderPathDataRule<StyledTextContentView>(
                    transform: copy_1.transform,
                    position: copy_1.position,
                    size: copy_1.size.cgSize(),
                    content: view.value,
                    kinds: OptionalAttribute()
                )
            )
            
            if copy_1.preferences.contains(ContentShapePathData.self) {
                outputs.preferences[ContentShapePathData.self] = pathData.toOptional
            }
        }
        
        // <+2248>
        return outputs
    }
}

class TextRendererBoxBase {
    let environment: EnvironmentValues
    
    init() {
        assertUnimplemented()
    }
}

struct AccessibilityStyledTextContentView<T : TextAccessibilityProvider> : View {
    var text: ResolvedStyledText
    var unresolvedText: Text
    var renderer: TextRendererBoxBase?
    var needsDrawingGroup: Bool
    
    init(text: ResolvedStyledText, unresolvedText: Text, renderer: TextRendererBoxBase?, needsDrawingGroup: Bool) {
        self.text = text
        self.unresolvedText = unresolvedText
        self.renderer = renderer
        self.needsDrawingGroup = needsDrawingGroup
    }
    
    var body: some View {
        T.makeView(
            content: StyledTextContentView(
                text: self.text,
                renderer: self.renderer,
                needsDrawingGroup: self.needsDrawingGroup
            ),
            text: self.unresolvedText,
            resolved: self.text
        )
    }
}

struct EnableLinkHoverEffects : UserDefaultKeyedFeature {
    static var key: String {
        return "com.apple.SwiftUI.EnableLinkHoverEffects"
    }
    
    static var defaultValue: Bool {
        return true
    }
    
    @safe static nonisolated(unsafe) var cachedValue: Bool?
}

fileprivate struct StyledTextLayoutComputer : AsyncAttribute, StatefulRule {
    @Attribute private(set) var textView: StyledTextContentView
    
    typealias Value = LayoutComputer
    
    func updateValue() {
        assertUnimplemented()
    }
}

fileprivate struct TextLayoutQuery : AsyncAttribute, Rule {
    @Attribute private(set) var resolvedText: ResolvedStyledText
    @Attribute private(set) var position: CGPoint
    @Attribute private(set) var size: CGSize
    @Attribute private(set) var transform: ViewTransform
    
    var value: [Text.LayoutKey.AnchoredLayout] {
        assertUnimplemented()
    }
}

struct StyledTextResponderFilter : StatefulRule {
    let responder: StyledTextResponder
    
    typealias Value = [ViewResponder]
    
    func updateValue() {
        assertUnimplemented()
    }
}

final class StyledTextResponder : ViewResponder {
    @Attribute var view: StyledTextContentView // 0x30
    @Attribute var styles: _ShapeStyle_Pack // 0x34
    let inputs: _ViewInputs // 0x38
    let viewSubgraph: Subgraph // 0x90
    var helper = ContentResponderHelper<ShapeStyledResponderData<StyledTextContentView>>() // 0x98
    var childSubgraph: Subgraph? = nil // 0x130
    var childViewSubgraph: Subgraph? = nil // 0x138
    lazy var gestureGraph: GestureGraph = {
        // $s7SwiftUI19StyledTextResponderC12gestureGraphAA07GestureG0Cvg
        assertUnimplemented()
    }() // 0x140
    lazy var bindingBridge: any EventBindingBridge & GestureGraphDelegate = {
        // $s7SwiftUI19StyledTextResponderC13bindingBridgeAA20GestureGraphDelegate_AA012EventBindingG0CXcvgAaE_AGXcyXEfU_
        assertUnimplemented()
    }() // 0x148
    var _gestureContainer: AnyObject? = nil // 0x158
    
    init(
        view: Attribute<StyledTextContentView>,
        styles: Attribute<_ShapeStyle_Pack>,
        inputs: _ViewInputs
    ) {
        self._view = view
        self._styles = styles
        self.inputs = inputs
        self.viewSubgraph = view.subgraph
        super.init()
    }
    
    func update() {
        assertUnimplemented()
    }
    
    override var gestureContainer: AnyObject? {
        assertUnimplemented()
    }
    
    var eventSources: [EventBindingSource] {
        assertUnimplemented()
    }
    
    var gestureType: Any.Type {
        assertUnimplemented()
    }
    
    var relatedAttribute: AnyAttribute {
        assertUnimplemented()
    }
    
    var isValid: Bool {
        assertUnimplemented()
    }
    
    func detachContainer() {
        assertUnimplemented()
    }
    
    override var features: ViewResponder.Features {
        assertUnimplemented()
    }
    
    override func hitTestPolicy(options: ViewResponder.ContainsPointsOptions) -> ViewResponder.HitTestPolicy {
        assertUnimplemented()
    }
    
    override func containsGlobalPoints(_ points: [Point3D], cacheKey: UInt32?, options: ViewResponder.ContainsPointsOptions) -> ViewResponder.ContainsPointsResult {
        assertUnimplemented()
    }
    
    override func addContentPath(to path: inout Path, kind: ContentShapeKinds, in space: CoordinateSpace, observer: (any ContentPathObserver)?) {
        assertUnimplemented()
    }
    
    func addAccessibilityGeometry(to geometry: inout AccessibilityGeometry3D, in space: CoordinateSpace) {
        assertUnimplemented()
    }
    
    override func extendPrintTree(string: inout String) {
        assertUnimplemented()
    }
    
    override func bindEvent(_ type: any EventType) -> ResponderNode? {
        assertUnimplemented()
    }
    
    override func makeGesture(inputs: _GestureInputs) -> _GestureOutputs<Void> {
        assertUnimplemented()
    }
    
    override func resetGesture() {
        assertUnimplemented()
    }
}

extension StyledTextContentView {
    fileprivate struct ArchivedTransitionEnvironment : AsyncAttribute, Rule {
        @Attribute private(set) var view: StyledTextContentView
        @Attribute private(set) var environment: EnvironmentValues
        
        var value: EnvironmentValues {
            assertUnimplemented()
        }
    }
}

extension Text {
    fileprivate static func makeCommonAttributes(view: _GraphValue<Text>, inputs: _ViewInputs) -> _ViewOutputs {
        if !inputs[ShouldAttachScrollEdgeEffectTag.self] || inputs[UsingGraphicsRenderer.self] {
            // <+68>
            return self.makeTextAttributes(view: view, inputs: inputs)
        } else {
            // <+148>
            let outputs = PlatformScrollEdgeEffectTagDefinition.apply(inputs: inputs) { _, inputs in
                // $s7SwiftUI4TextV20makeCommonAttributes33_641995D812913A47B866B20B88782376LL4view6inputsAA12_ViewOutputsVAA11_GraphValueVyACG_AA01_N6InputsVtFZAiA01_P0V_ANtcfU_TA
                return self.makeTextAttributes(view: view, inputs: inputs)
            }
            
            return outputs ?? self.makeTextAttributes(view: view, inputs: inputs)
        }
    }
    
    fileprivate static func makeTextAttributes(view: _GraphValue<Text>, inputs: _ViewInputs) -> _ViewOutputs {
        let selection: Bool
        if !inputs[TextAllowsSelection.self] {
            selection = false
        } else {
            selection = !inputs[TextSelectionForbidden.self]
        }
        
        let renderer = inputs[TextRendererInput.self]
        let archiveOptions = inputs[ArchivedViewInput.self]
        var features: ResolvedProperties.Features
        
        if archiveOptions.flags.contains(.isArchived) {
            features = []
        } else {
            features = [.useTextSuffix]
        }
        
        if renderer.attribute != nil {
            features.formUnion([.customRenderer, .produceTextLayout])
        } else {
            if inputs.preferences.contains(Text.LayoutKey.self) {
                features.formUnion([.produceTextLayout])
            }
        }
        
        if inputs[PreferTextLayoutManagerInput.self] {
            features.formUnion([.useTextLayoutManager])
        }
        
        var copy = inputs
        let variantThatFits = inputs[VariantThatFitsFlag.self]
        let resolvedText: Attribute<ResolvedStyledText>
        let layoutComputer: Attribute<LayoutComputer>?
        
        if variantThatFits {
            // <+1576>
            let filter = SizeFittingTextFilter(
                size: inputs.size,
                text: view.value,
                environment: inputs.environment,
                time: inputs.time,
                referenceDate: inputs[ReferenceDateInput.self],
                includeDefaultAttributes: true,
                allowsKeyColors: true,
                archiveOptions: inputs[ArchivedViewInput.self],
                features: features,
                attachmentsAsAuxiliaryMetadata: inputs.hasWidgetMetadata,
                idiom: inputs.base.interfaceIdiom
            )
            
            resolvedText = Attribute(filter)
            
            layoutComputer = Attribute(
                SizeFittingTextLayoutComputer(
                    text: view.value,
                    environment: inputs.environment,
                    renderer: renderer,
                    cache: filter.cache
                )
            )
            
            copy.base.options.subtract(.viewRequestsLayoutComputer)
        } else {
            // <+500>
            let helper = ResolvedTextHelper(
                time: inputs.time,
                referenceDate: inputs[ReferenceDateInput.self],
                includeDefaultAttributes: true,
                allowsKeyColors: true,
                archiveOptions: archiveOptions,
                features: features,
                attachmentsAsAuxiliaryMetadata: inputs.hasWidgetMetadata,
                allowsAccessibilityAttributes: false,
                idiom: inputs[InterfaceIdiomInput.self] ?? AnyInterfaceIdiom(idiom: .phone),
                tracker: PropertyList.Tracker(),
                lastText: nil,
                nextUpdate: .time(.zero),
                sizeVariant: TextSizeVariant(rawValue: 0)
            )
            
            resolvedText = Attribute(
                ResolvedTextFilter(
                    text: view.value,
                    environment: inputs.environment,
                    helper: helper
                )
            )
            
            layoutComputer = nil
        }
        
        // <+1144>
        copy.base.options.formUnion(.doNotScrape)
        var outputs: _ViewOutputs
        
        if selection {
            // <+1160>
            if let textSelectionRepresentation = inputs.textSelectionRepresentation {
                // <+1172>
                let isScrapeable: Bool
                
                if inputs.base.options.contains(.viewNeedsGeometry) {
                    // <+1184>
                    if inputs.preferences.contains(DisplayList.Key.self) {
                        // <+1200>
                        isScrapeable = !inputs.base.options.contains(.doNotScrape)
                        // <+1312>
                    } else {
                        // <+1308>
                        isScrapeable = false
                        // <+1312>
                    }
                } else {
                    // <+1308>
                    isScrapeable = false
                    // <+1312>
                }
                
                outputs = textSelectionRepresentation.makeSelectableText(
                    resolvedText: resolvedText,
                    view: view.value,
                    inputs: copy,
                    isScrapeable: isScrapeable
                )
                
                // <+1372>
            } else {
                // <+1348>
                outputs = _ViewOutputs()
                // <+1372>
            }
        } else {
            // <+1212>
            let textAccessibilityProvider = inputs.textAccessibilityProvider
            let isScrapeable: Bool
            
            if inputs.base.options.contains(.viewNeedsGeometry) {
                // <+1232>
                if inputs.preferences.contains(DisplayList.Key.self) {
                    // <+1248>
                    isScrapeable = !inputs.base.options.contains(.doNotScrape)
                } else {
                    // <+1260>
                    isScrapeable = false
                }
            } else {
                // <+1260>
                isScrapeable = false
            }
            
            outputs = self.makeTextChildQuery(
                textAccessibilityProvider,
                styledText: resolvedText,
                view: view.value,
                renderer: renderer,
                inputs: copy,
                isScrapeable: isScrapeable
            )
        }
        
        // <+1372>
        if let textAlwaysOnProvider = inputs.base.textAlwaysOnProvider {
            textAlwaysOnProvider.makeAlwaysOn(
                inputs: inputs,
                schedule: Attribute(
                    Map(resolvedText) { text in
                        return text.storage?.updateSchedule
                    }
                ), // $s7SwiftUI4TextV04makeC10Attributes33_641995D812913A47B866B20B88782376LL4view6inputsAA12_ViewOutputsVAA11_GraphValueVyACG_AA01_M6InputsVtFZ09AttributeO00R0VyAA16TimelineSchedule_pSgGyXEfu0_TA
                outputs: &outputs
            )
        }
        
        // <+1492>
        if variantThatFits {
            outputs.layoutComputer = layoutComputer
        }
        
        return outputs
    }
    
    fileprivate static func makeTextChildQuery<T : TextAccessibilityProvider>(
        _: T.Type,
        styledText: Attribute<ResolvedStyledText>,
        view: Attribute<Text>,
        renderer: WeakAttribute<TextRendererBoxBase>,
        inputs: _ViewInputs,
        isScrapeable: Bool
    ) -> _ViewOutputs {
        let query = Attribute(
            TextChildQuery<T>(
                resolvedText: styledText,
                unresolvedText: view,
                renderer: renderer,
                environment: inputs.environment,
                position: inputs.position,
                size: inputs.size,
                transform: inputs.transform,
                parentID: inputs.scrapeableParentID
            )
        )
        
        if isScrapeable {
            query.flags = [.unknown3]
        }
        
        return TextChildQuery<T>.Value.makeDebuggableView(view: _GraphValue(query), inputs: inputs)
    }
    
    fileprivate struct MakeRepresentableContext : AsyncAttribute, Rule {
        @Attribute private(set) var text: ResolvedStyledText
        @WeakAttribute var referenceDate: Date??
        @Attribute private(set) var environment: EnvironmentValues
        
        var value: PlatformTextRepresentableContext {
            assertUnimplemented()
        }
    }
}
