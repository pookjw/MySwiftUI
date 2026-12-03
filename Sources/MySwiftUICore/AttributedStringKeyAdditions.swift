// 9E031884FB9C9CDFD774AD0758E0F537
public import Foundation
public import CoreGraphics
public import CoreText
public import Accessibility
private import os.log

@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes {
    public var mySwiftUI: MySwiftUIAttributes.Type { assertUnimplemented() }

    public struct MySwiftUIAttributes : AttributeScope {
        public let font: FontAttribute
        public let foregroundColor: ForegroundColorAttribute
        public let backgroundColor: BackgroundColorAttribute
        public let strikethroughStyle: StrikethroughStyleAttribute
        public let underlineStyle: UnderlineStyleAttribute
        public let kern: KerningAttribute
        public let tracking: TrackingAttribute
        public let baselineOffset: BaselineOffsetAttribute
        @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
        public let alignment: AttributeScopes.CoreTextAttributes.TextAlignmentAttribute
        @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
        public let lineHeight: AttributeScopes.CoreTextAttributes.LineHeightAttribute
        @available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
        public let adaptiveImageGlyph: AdaptiveImageGlyphAttribute
        public let accessibility: AttributeScopes.AccessibilityAttributes
        public let foundation: AttributeScopes.FoundationAttributes
        public typealias DecodingConfiguration = AttributeScopeCodableConfiguration
        public typealias EncodingConfiguration = AttributeScopeCodableConfiguration
    }
}

@available(*, unavailable)
extension AttributeScopes.MySwiftUIAttributes : Sendable {}

@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes {
    @frozen public enum FontAttribute : AttributedStringKey {
        public typealias Value = Font
//        public static let name: String = "SwiftUI.Font"
        public static let name: String = "MySwiftUI.Font"
    }
    
    @frozen public enum ForegroundColorAttribute : AttributedStringKey {
        public typealias Value = Color
//        public static let name: String = "SwiftUI.ForegroundColor"
        public static let name: String = "MySwiftUI.ForegroundColor"
    }
    
    @frozen public enum BackgroundColorAttribute : AttributedStringKey {
        public typealias Value = Color
//        public static let name: String = "SwiftUI.BackgroundColor"
        public static let name: String = "MySwiftUI.BackgroundColor"
    }
    
    @frozen public enum StrikethroughStyleAttribute : AttributedStringKey {
        public typealias Value = Text.LineStyle
//        public static let name: String = "SwiftUI.StrikethroughStyle"
        public static let name: String = "MySwiftUI.StrikethroughStyle"
    }
    
    @frozen public enum UnderlineStyleAttribute : AttributedStringKey {
        public typealias Value = Text.LineStyle
//        public static let name: String = "SwiftUI.UnderlineStyle"
        public static let name: String = "MySwiftUI.UnderlineStyle"
    }
    
    enum EncapsulationAttribute : CodableAttributedStringKey {
        public typealias Value = Text.Encapsulation
//        public static let name: String = "SwiftUI.Encapsulation"
        public static let name: String = "MySwiftUI.Encapsulation"
        
        static func decode(from decoder: any Decoder) throws -> Value {
            assertUnimplemented()
        }
        
        static func encode(_ value: Value, to encoder: any Encoder) throws {
            assertUnimplemented()
        }
    }
    
    @frozen public enum KerningAttribute : CodableAttributedStringKey {
        public typealias Value = CGFloat
//        public static let name: String = "SwiftUI.Kern"
        public static let name: String = "MySwiftUI.Kern"
    }
    
    @frozen public enum TrackingAttribute : CodableAttributedStringKey {
        public typealias Value = CGFloat
//        public static let name: String = "SwiftUI.Tracking"
        public static let name: String = "MySwiftUI.Tracking"
    }
    
    @frozen public enum BaselineOffsetAttribute : CodableAttributedStringKey {
        public typealias Value = CGFloat
//        public static let name: String = "SwiftUI.BaselineOffset"
        public static let name: String = "MySwiftUI.BaselineOffset"
    }
    
    enum GlyphInfoAttribute : AttributedStringKey {
        typealias Value = CTGlyphInfo
//        static let name: String = "SwiftUI.GlyphInfo"
        static let name: String = "MySwiftUI.GlyphInfo"
    }
    
    enum TextScaleAttribute : CodableAttributedStringKey {
        typealias Value = Text.Scale.Storage
//        static let name: String = "SwiftUI.TextScale"
        static let name: String = "MySwiftUI.TextScale"
        
        static func decode(from decoder: any Decoder) throws -> Value {
            assertUnimplemented()
        }
        
        static func encode(_ value: Value, to encoder: any Encoder) throws {
            assertUnimplemented()
        }
    }
    
    enum TextJustificationAttribute : CodableAttributedStringKey {
        typealias Value = TextJustification.Storage
        
//        static let name: String = "SwiftUI.TextJustification"
        static let name: String = "MySwiftUI.TextJustification"
        
        static let runBoundaries: AttributedString.AttributeRunBoundaries? = {
            assertUnimplemented()
        }()
        
        static func decode(from decoder: any Decoder) throws -> Value {
            assertUnimplemented()
        }
        
        static func encode(_ value: Value, to encoder: any Encoder) throws {
            assertUnimplemented()
        }
    }
    
    enum SuperscriptAttribute : AttributedStringKey {
        typealias Value = Text.Superscript
//        static let name: String = "SwiftUI.Superscript"
        static let name: String = "MySwiftUI.Superscript"
    }
    
    enum CustomContainerAttribute : AttributedStringKey {
        typealias Value = Text.CustomAttributes
//        static let name: String = "SwiftUI.CustomAttributes"
        static let name: String = "MySwiftUI.CustomAttributes"
    }
    
    enum FontModifiersAttribute : AttributedStringKey {
        typealias Value = [AnyFontModifier]
//        static let name: String = "SwiftUI.FontModifiers"
        static let name: String = "MySwiftUI.FontModifiers"
    }
    
    @available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
    @frozen public enum AdaptiveImageGlyphAttribute : AttributedStringKey {
        public typealias Value = AttributedString.AdaptiveImageGlyph
//        public static let name: String = "SwiftUI.AdaptiveImageGlyph"
        public static let name: String = "MySwiftUI.AdaptiveImageGlyph"
        nonisolated(unsafe) public static var inheritedByAddedText: Bool = false
        public static var runBoundaries: AttributedString.AttributeRunBoundaries? { assertUnimplemented() }
    }
    
    enum InterpolationStrategy : CodableAttributedStringKey, Codable {
        case animated
        case unanimated
        
        typealias Value = Self
//        static let name: String = "SwiftUI.InterpolationStrategy"
        static let name: String = "MySwiftUI.InterpolationStrategy"
    }
    
    enum PrivateStrikethroughColorAttribute : AttributedStringKey {
        typealias Value = Color
        
        static var name: String {
//            return "SwiftUI.StrikethroughColor"
            return "MySwiftUI.StrikethroughColor"
        }
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.FontAttribute : CodableAttributedStringKey {
    public static func decode(from decoder: any Decoder) throws -> Font { assertUnimplemented() }
    public static func encode(_ value: Font, to encoder: any Encoder) throws { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute : CodableAttributedStringKey {
    public static func decode(from decoder: any Decoder) throws -> Value { assertUnimplemented() }
    public static func encode(_ value: Value, to encoder: any Encoder) throws { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute : CodableAttributedStringKey {
    public static func decode(from decoder: any Decoder) throws -> Value { assertUnimplemented() }
    public static func encode(_ value: Value, to encoder: any Encoder) throws { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute : CodableAttributedStringKey {
    public static func decode(from decoder: any Decoder) throws -> Value { assertUnimplemented() }
    public static func encode(_ value: Value, to encoder: any Encoder) throws { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute : CodableAttributedStringKey {
    public static func decode(from decoder: any Decoder) throws -> Value { assertUnimplemented() }
    public static func encode(_ value: Value, to encoder: any Encoder) throws { assertUnimplemented() }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute : CodableAttributedStringKey {}

// ResolvableTextSegmentAttribute

@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeDynamicLookup {
    public subscript<T>(dynamicMember keyPath: KeyPath<AttributeScopes.MySwiftUIAttributes, T>) -> T where T : AttributedStringKey {
        assertUnimplemented()
    }
}

@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.FontAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.FontAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.KerningAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.KerningAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.TrackingAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.TrackingAttribute : BitwiseCopyable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute : Sendable {}
@available(macOS 12.0, iOS 15.0, tvOS 15.0, watchOS 8.0, *)
extension AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute : BitwiseCopyable {}
@available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute : Sendable {}
@available(macOS 15.0, iOS 18.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute : BitwiseCopyable {}

extension NSAttributedString {
    convenience init(swiftUIAttributedString: AttributedString, in context: AttributeScopeContext) {
        // <+716>
        var transformed = CoreGlue2.shared.transformingEquivalentAttributes(swiftUIAttributedString)
        let other = AttributeScopeContext()
        let scope: any AttributeScope.Type
        
        if context == other {
            scope = AttributeScopes.MySwiftUIAttributes.self
        } else {
            // <+1288>
            var _customKeys: [any CustomAttributeWriter.Type]? = nil
            
            for run in transformed.runs {
                var container = run.attributes
                _ = context.constraints.constrain(&container)
                
                var customKeys: [any CustomAttributeWriter.Type] {
                    // $sSo18NSAttributedStringC7SwiftUIE017swiftUIAttributedB02inAB10Foundation010AttributedB0V_AC21AttributeScopeContextVtcfc10customKeysL_SayAC06CustomJ6Writer33_9E031884FB9C9CDFD774AD0758E0F537LL_pXpGvgTf0sn_n
                    if let _customKeys {
                        return _customKeys
                    }
                    
                    if context.scope == AttributeScopes.MySwiftUIAttributes.self {
                        _customKeys = []
                        return []
                    }
                    
                    var results: [any CustomAttributeWriter.Type] = []
                    
                    for key in context.scope.keys {
                        guard let casted = key as? (any TextAttribute.Type) else {
                            continue
                        }
                        
                        func project<T : TextAttribute>(type: T.Type) {
                            results.append(TextAttributedStringKeyWriter<T>.self)
                        }
                        
                        _openExistential(casted, do: project)
                    }
                    
                    _customKeys = results
                    return results
                }
                
                var customAttributes = Text.CustomAttributes(attributes: [])
                
                for key in customKeys {
                    key.copyValue(from: container, to: &customAttributes)
                }
                
                // <+2096>
                if !(customAttributes.attributes == []) {
                    container[AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute.self] = customAttributes
                }
                
                // <+1468>
                transformed[run.range].setAttributes(container)
            }
            
            func project<T : AttributeScope>(type: T.Type) -> any AttributeScope.Type {
                return ScopeWithCustomAttributes<T>.self
            }
            
            scope = _openExistential(context.scope, do: project)
        }
        
        // <+2272>
        do {
            func project<T : AttributeScope>(type: T.Type) throws -> NSAttributedString {
                return try NSAttributedString(
                    transformed,
                    including: T.self
                )
            }
            
            let result = try _openExistential(scope, do: project)
            self.init(attributedString: result)
        } catch {
            unsafe os_log(.fault, log: .runtimeIssuesLog, "AttributedString %@ has invalid attributes. A plain string will be used instead.", transformed.description)
            self.init(string: String(transformed.characters))
        }
    }
}

fileprivate protocol CustomAttributeWriter {
    static func copyValue(from container: AttributeContainer, to attributes: inout Text.CustomAttributes)
}

fileprivate struct TextAttributedStringKeyWriter<T> {
}

extension TextAttributedStringKeyWriter : CustomAttributeWriter where T : TextAttribute {
    static func copyValue(from container: AttributeContainer, to attributes: inout Text.CustomAttributes) {
        assertUnimplemented()
    }
}

fileprivate struct ScopeWithCustomAttributes<T : AttributeScope> : AttributeScope {
    private let base: T
    private let customAttributes: AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute
}
