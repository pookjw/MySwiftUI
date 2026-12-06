// 7AFAB46D18FA6D189589CFA78D8B2B2E
internal import Foundation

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
        
        fileprivate mutating func append(_ string: String, with attributes: [NSAttributedString.Key: Any], in environment: EnvironmentValues) {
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
