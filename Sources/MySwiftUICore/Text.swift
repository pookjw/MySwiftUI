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
    struct Sizing : Equatable {
        @safe static nonisolated(unsafe) let standard = Text.Sizing(storage: .standard, modifiers: [])
        @safe static nonisolated(unsafe) let uniformLineHeight = Text.Sizing(storage: .uniformLineHeight, modifiers: [])
        @safe static nonisolated(unsafe) let adjustsForOversizedCharacters = Text.Sizing(storage: .adjustsForOversizedCharacters, modifiers: [])
        
        private var storage: Text.Sizing.Storage
        private var modifiers: [AnyTextSizingModifier]
        
        func layoutMargins(
            for attributedString: NSAttributedString,
            metrics: inout NSAttributedString.EncodedFontMetrics?,
            layoutProperties: TextLayoutProperties
        ) -> EdgeInsets {
            /*
             self -> x20
             attributedString -> x0 -> x24
             metrics -> x1 -> x22
             layoutProperties -> x2 -> x23
             */
            let w25 = layoutProperties.writingMode
            var d8: CGFloat = 0
            var d0: CGFloat
            var d1: CGFloat
            var d2: CGFloat
            var d3: CGFloat
            
            switch self.storage {
            case .standard:
                // <+180>
                d1 = 0
                d2 = 0
                d3 = 0
                // <+436>
            case .uniformLineHeight:
                // <+136>
                let d12 = layoutProperties.pixelLength
                metrics = attributedString.maxFontMetrics
                d0 = unsafe metrics.unsafelyUnwrapped.leading
                
                if d0 != 0 {
                    // <+324>
                    d2 = unsafe metrics.unsafelyUnwrapped.ascender
                    d1 = unsafe metrics.unsafelyUnwrapped.descender
                    d1 = d2 - d1
                    d2 = 1
                    let flag = (d12 != d2)
                    d2 = (d1 / d12)
                    d2 = ceil(d2)
                    d2 = d12 * d2
                    d3 = ceil(d1)
                    d2 = flag ? d2 : d3
                    d1 = d1 - d2
                    d0 = d0 + d1
                    d1 = 0.5
                    d2 = d0 * d1
                    d1 = 0
                    d3 = d2
                    // <+436>
                } else {
                    d1 = 0
                    d2 = 0
                    d3 = 0
                    // <+436>
                }
            case .adjustsForOversizedCharacters:
                // <+196>
                let d12 = layoutProperties.pixelLength
                let margin = attributedString.oversizedDrawingMargin(
                    from: NSAttributedString.oversizedScalarsWithoutEmoji
                )
                
                let d11 = margin.top
                let d10 = margin.leading
                let d9 = margin.bottom
                d8 = margin.trailing
                d0 = 1
                
                if d12 != d0 {
                    // <+388>
                    d0 = d11 / d12
                    d0 = ceil(d0)
                    d3 = d12 * d0
                    d0 = d10 / d12
                    d0 = ceil(d0)
                    d1 = d12 * d0
                    d0 = d9 / d12
                    d0 = ceil(d0)
                    d2 = d12 * d0
                    d0 = d8 / d12
                    d0 = ceil(d0)
                    d8 = d12 * d0
                    // <+436>
                } else {
                    d3 = ceil(d11)
                    d1 = ceil(d10)
                    d2 = ceil(d9)
                    d8 = ceil(d8)
                    // <+436>
                }
            }
            
            // <+436>
            d0 = (w25 == .verticalRightToLeft) ? d1 : d3
            d1 = (w25 == .verticalRightToLeft) ? d2 : d1
            d2 = (w25 == .verticalRightToLeft) ? d8 : d2
            d3 = (w25 == .verticalRightToLeft) ? d3 : d8
            
            var result = EdgeInsets(top: d0, leading: d1, bottom: d2, trailing: d3)
            
            for modifier in self.modifiers.reversed() {
                modifier.updateLayoutMargins(&result)
            }
            
            return result
        }
    }
}

extension Text.Sizing {
    enum Storage : UInt8, Hashable {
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
        self.lineLimit = nil
        self.lowerLineLimit = nil
        self.truncationMode = .tail
        self.multilineTextAlignment = .leading
        self.layoutDirection = .leftToRight
        self.transitionStyle = .default
        self.minScaleFactor = 1
        self.lineSpacing = 0
        self.lineHeightMultiple = 0
        self.maximumLineHeight = 0
        self.minimumLineHeight = 0
        self.hyphenationFactor = 0
        self.hyphenationDisabled = false
        self.writingMode = .horizontalTopToBottom
        self.bodyHeadOutdent = 0
        self.pixelLength = 1
        self.textSizing = .standard
        self.textShape = .bounds
        self.flags = []
    }
    
    init(from environment: EnvironmentValues) {
        self.truncationMode = environment.truncationMode
        
        if let lineLimit = environment.lineLimit {
            self.lineLimit = (lineLimit > 0) ? lineLimit : 1
        } else {
            self.lineLimit = nil
        }
        
        if let lowerLineLimit = environment.lowerLineLimit {
            self.lowerLineLimit = (lowerLineLimit > 0) ? lowerLineLimit : 0
        } else {
            self.lowerLineLimit = nil
        }
        
        self.pixelLength = environment.pixelLength
        self.minScaleFactor = environment.minimumScaleFactor
        self.lineSpacing = environment.lineSpacing
        self.lineHeightMultiple = environment.lineHeightMultiple
        self.maximumLineHeight = environment.maximumLineHeight
        self.minimumLineHeight = environment.minimumLineHeight
        self.hyphenationFactor = environment.hyphenationFactor
        self.hyphenationDisabled = environment.hyphenationDisabled
        self.bodyHeadOutdent = environment.bodyHeadOutdent
        self.multilineTextAlignment = environment.multilineTextAlignment
        self.layoutDirection = environment.layoutDirection
        self.transitionStyle = environment[ContentTransition.State.self].style
        self.writingMode = environment.writingMode
        self.textSizing = environment.textSizing
        self.textShape = environment.textShape
        self.flags = []
        
        switch environment.textJustification.storage {
        case .none:
            self.flags = []
        case .full(let full):
            if full.flexible {
                self.flags = [.unknown0]
            } else {
                self.flags = []
            }
        }
    }
    
    init(_ environment: EnvironmentValues) {
        self.lineLimit = nil
        self.lowerLineLimit = nil
        self = environment.textLayoutProperties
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

struct StyledTextLayoutEngine : LayoutEngine {
    fileprivate private(set) var text: ResolvedStyledText
    fileprivate private(set) var renderer: TextRendererBoxBase?
    
    func layoutPriority() -> Double {
        return 0
    }
    
    func ignoresAutomaticPadding() -> Bool {
        return false
    }
    
    func requiresSpacingProjection() -> Bool {
        return false
    }
    
    func spacing() -> Spacing {
        assertUnimplemented()
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        if let renderer {
            return renderer.sizeThatFits(
                proposal: ProposedViewSize(proposedSize),
                text: TextProxy(text: self.text)
            )
        } else {
            if proposedSize == .zero {
                return .zero
            } else {
                return self.text.sizeThatFits(proposedSize)
            }
        }
    }
    
    func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat {
        if axis == .horizontal, proposedSize.width == 0 {
            return 0
        }
        
        let size = self.sizeThatFits(proposedSize)
        
        if axis == .horizontal {
            return size.width
        } else {
            return size.height
        }
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        return self.text.explicitAlignment(alignmentKey, at: viewSize.value)
    }
    
    func childPlacement(at viewSize: ViewSize) -> _Placement {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        return 0
    }
    
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        assertUnimplemented()
    }
    
    func requiresTrueDepthLayout() -> Bool {
        return false
    }
    
    var debugContentDescription: String? {
        assertUnimplemented()
    }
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

class AnyTextSizingModifier : TextSizingModifier {
    static func == (lhs: AnyTextSizingModifier, rhs: AnyTextSizingModifier) -> Bool {
        return lhs.isEqual(to: rhs)
    }
    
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
    @safe nonisolated(unsafe) var renderer: TextRendererBoxBase?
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
        return false
    }
    
    func mustUpdate(data: Self.ShapeUpdateData, position: Attribute<CGPoint>, environment: Attribute<EnvironmentValues>) -> Bool {
        return false
    }
    
    func shape(in size: CGSize) -> (shape: _ShapeStyle_RenderedShape.Shape, frame: CGRect) {
        let frame: CGRect
        
        if let renderer {
            let padding = renderer.displayPadding
            frame = CGRect(origin: .zero, size: size)
                .outset(by: padding)
        } else {
            frame = CGRect(origin: .zero, size: size)
        }
        
        return (shape: .text(self), frame: frame)
    }
    
    static var hasBackground: Bool {
        return false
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
    
    nonisolated func layers(for size: CGSize, renderer: TextRendererBoxBase?, deviceScale: CGFloat) -> ResolvedStyledText.Layers {
        let contents = self.text
            .makeRBDisplayList(for: size, renderer: renderer, deviceScale: deviceScale)
        
        guard self.text.needsStyledRendering else {
            // <+144>
            assertUnimplemented()
        }
        
        // <+48>
        let predicate = RBDisplayListPredicate()
        
        predicate.addCondition(
            withFill: .foregroundKeyColorAnyAlpha,
            colorSpace: .unknown2
        )
        
        let newContents_1: RBDisplayListContents?
        do {
            let newContents = predicate.copyFilteredDisplayList(contents)
            newContents_1 = newContents.isEmpty ? nil : newContents
        }
        
        var array: [(Int, RBDisplayListContents)] = []
        
        // <+176>
        for index in self.text.styles.indices {
            predicate.removeAll()
            
            predicate.addCondition(
                withFill: RBColor(
                    red: -1,
                    green: -1,
                    blue: Float(index) / 1024,
                    alpha: RBColor.invalidComponent
                ),
                colorSpace: .unknown2
            )
            
            let newContents = predicate.copyFilteredDisplayList(contents)
            
            guard !newContents.isEmpty else {
                continue
            }
            
            array.append((index, newContents))
        }
        
        // <+412>
        predicate.removeAll()
        
        predicate.addCondition(
            withFill: .keyColorAnyAlpha,
            colorSpace: .unknown2
        )
        
        predicate.invertsResult = true
        
        let newContents_2: RBDisplayListContents?
        do {
            let newContents = predicate.copyFilteredDisplayList(contents)
            newContents_2 = newContents.isEmpty ? nil : newContents
        }
        
        return ResolvedStyledText.Layers(
            unknown0: newContents_1,
            unknown1: array,
            unknown2: newContents_2
        )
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
    final let environment: EnvironmentValues
    
    init(environment: EnvironmentValues) {
        self.environment = environment
    }
    
    func draw(layout: Text.Layout, in context: inout GraphicsContext) {
        fatalError("abstract")
    }
    
    func textLayoutBounds(size: CGSize, text: TextProxy) -> CGRect {
        fatalError("abstract")
    }
    
    func sizeThatFits(proposal: ProposedViewSize, text: TextProxy) -> CGSize {
        fatalError("abstract")
    }
    
    var displayPadding: EdgeInsets {
        fatalError("abstract")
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
        let engine = StyledTextLayoutEngine(
            text: self.textView.text,
            renderer: self.textView.renderer
        )
        
        self.update { _engine in
            // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFyqd__zXEfU_AD010StyledTextgH033_641995D812913A47B866B20B88782376LLV_AD0mngL0VTG5TA
            _engine = engine
        } create: {
            // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFqd__yXEfU0_AD010StyledTextgH033_641995D812913A47B866B20B88782376LLV_AD0mngL0VTG5TA
            return engine
        }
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
                        guard let storage = text.storage, storage.isDynamic else {
                            return nil
                        }
                        
                        return storage.updateSchedule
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

protocol TextSizingModifier : Equatable {
    func updateLayoutMargins(_ insets: inout EdgeInsets)
}
