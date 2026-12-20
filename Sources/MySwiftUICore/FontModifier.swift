// 25811D44B7BE5E768C1CBA33158F398B
internal import CoreText
private import Foundation
private import _CoreTextPrivate

extension View {
    @inlinable nonisolated public func font(_ font: Font?) -> some View {
        environment(\.font, font)
    }
    
    nonisolated public func fontDesign(_ design: Font.Design?) -> some View {
        return self.transformEnvironment(\.fontModifiers) { modifiers in
            // $s7SwiftUI4ViewPAAE10fontDesignyQrAA4FontV0E0OSgFySayAA03AnyF8ModifierCGzcfU_TA
            if let design {
                // <+240>
                let modifier = AnyDynamicFontModifier(Font.DesignModifier(design: design))
                modifiers.append(modifier)
            } else {
                // <+48>
                modifiers.removeAll { $0 is AnyDynamicFontModifier<Font.DesignModifier> }
            }
        }
    }
    
    nonisolated public func fontWeight(_ weight: Font.Weight?) -> some View {
        return self.transformEnvironment(\.fontModifiers) { modifiers in
            // $s7SwiftUI4ViewPAAE10fontWeightyQrAA4FontV0E0VSgFySayAA03AnyF8ModifierCGzcfU_TA
            if let weight {
                // <+460>
                let modifier = AnyDynamicFontModifier(Font.WeightModifier(weight: weight))
                modifiers.append(modifier)
            } else {
                // <+48>
                modifiers.removeAll { modifier in
                    if modifier is AnyDynamicFontModifier<Font.WeightModifier> {
                        return true
                    } else if modifier is AnyStaticFontModifier<Font.BoldModifier> {
                        return !isLinkedOnOrAfter(.v7)
                    } else {
                        return false
                    }
                }
            }
        }
    }
}

extension EnvironmentValues {
    var fontModifiers: [AnyFontModifier] {
        get {
            return self[FontModifiersKey.self]
        }
        set {
            self[FontModifiersKey.self] = newValue
        }
    }
}

fileprivate struct FontModifiersKey : EnvironmentKey {
    static var defaultValue: [AnyFontModifier] {
        return []
    }
}

extension Font {
    struct DesignModifier : FontModifier {
        let design: Font.Design
        
        func serialize(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
        
        static func deserialize(from decoder: Decoder) throws -> Font.DesignModifier {
            assertUnimplemented()
        }
        
        var tag: Font.DynamicModifierTag {
            assertUnimplemented()
        }
        
        func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            descriptor = descriptor.design(self.design)
        }
        
        func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        var codingProxy: String {
            assertUnimplemented()
        }
        
        static func unwrap(codingProxy: String) -> Font.DesignModifier {
            assertUnimplemented()
        }
    }
    
    enum DynamicModifierTag : String {
        case weight
        case width
        case grade
        case design
        case _stylisticAlternative
        case leading
        case variation
        case _featureSettings
        case _openTypeFeatureSettings
        case _dictionaryFeatureSettings
        case language
        case lineHeightRatio
        case scalePointSize
        case setPointSize
    }
    
    struct WeightModifier: FontModifier {
        private(set) var weight: Font.Weight
        
        func serialize(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
        
        static func deserialize(from decoder: Decoder) throws -> Font.WeightModifier {
            assertUnimplemented()
        }
        
        var tag: Font.DynamicModifierTag {
            assertUnimplemented()
        }
        
        func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            guard !context.shouldRedactContent else {
                return
            }
            
            descriptor = descriptor.weight(self.weight)
        }
        
        func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        var codingProxy: CodableFontWeight {
            assertUnimplemented()
        }
        
        static func unwrap(codingProxy: CodableFontWeight) -> Font.WeightModifier {
            assertUnimplemented()
        }
    }
    
    struct WidthModifier : FontModifier {
        private(set) var width: CGFloat
        
        func serialize(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
        
        static func deserialize(from decoder: Decoder) throws -> Font.WidthModifier {
            assertUnimplemented()
        }
        
        var tag: Font.DynamicModifierTag {
            assertUnimplemented()
        }
        
        func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            descriptor = descriptor.width(self.width)
        }
        
        func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        var codingProxy: CGFloat {
            return self.width
        }
        
        static func unwrap(codingProxy: CGFloat) -> Font.WidthModifier {
            return Font.WidthModifier(width: codingProxy)
        }
    }
}

protocol FontModifier : Hashable, CodableByProxy {
    var tag: Font.DynamicModifierTag { get }
    func modify(descriptor: inout CTFontDescriptor, in context: Font.Context)
    func modify(traits: inout Font.ResolvedTraits)
}

extension FontModifier {
    func modify(traits: inout Font.ResolvedTraits) {
        assertUnimplemented()
    }
}

package struct CodableFontWeight : CodableProxy {
    package private(set) var base: Font.Weight
    
    init(_ base: Font.Weight) {
        self.base = base
    }
    
    package func encode(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package init(from decoder: any Decoder) throws {
        assertUnimplemented()
    }
}

struct LanguageAwareLineHeightRatioFontModifier : FontModifier {
    let ratio: Double
    
    func serialize(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    static func deserialize(from decoder: Decoder) throws -> LanguageAwareLineHeightRatioFontModifier {
        assertUnimplemented()
    }
    
    var tag: Font.DynamicModifierTag {
        assertUnimplemented()
    }
    
    func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
        let attributes: [CFString: Any] = [
            kCTFontLanguageAwareLineHeightRatioAttribute: self.ratio
        ]
        
        descriptor = CTFontDescriptorCreateCopyWithAttributes(descriptor, attributes as NSDictionary)
    }
    
    func modify(traits: inout Font.ResolvedTraits) {
    }
    
    var codingProxy: Double {
        return self.ratio
    }
    
    static func unwrap(codingProxy: Double) -> LanguageAwareLineHeightRatioFontModifier {
        return LanguageAwareLineHeightRatioFontModifier(ratio: codingProxy)
    }
}

extension AnyFontModifier {
    fileprivate static nonisolated(unsafe) var staticModifiers: [ObjectIdentifier: AnyFontModifier] = [:]
    
    static func `static`<T : StaticFontModifier>(_ type: T.Type) -> AnyFontModifier {
        if let cached = unsafe AnyFontModifier.staticModifiers[ObjectIdentifier(type)] {
            return cached
        }
        
        let modifier = AnyStaticFontModifier<T>()
        unsafe AnyFontModifier.staticModifiers[ObjectIdentifier(type)] = modifier
        
        return modifier
    }
}
