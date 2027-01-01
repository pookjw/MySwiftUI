// 1B17C64D9E901A0054B49B69A4A2439D
public import CoreGraphics
private import Synchronization
private import UIKit
private import CoreText

extension EnvironmentValues {
    public var displayScale: CGFloat {
        get {
            return self[DisplayScaleKey.self]
        }
        set {
            self[DisplayScaleKey.self] = newValue
        }
    }
    
    @available(macOS 11.0, *)
    public var imageScale: Image.Scale {
        get {
            return self[ImageScaleKey.self]
        }
        set {
            self[ImageScaleKey.self] = newValue
        }
    }
    
    var defaultPixelLength: CGFloat? {
        get {
            return self[DefaultPixelLengthKey.self]
        }
        set {
            self[DefaultPixelLengthKey.self] = newValue
        }
    }
    
    package var pixelLength: CGFloat {
        if let defaultPixelLength {
            return defaultPixelLength
        } else {
            let displayScale = displayScale
            if displayScale == 0 {
                return 1
            } else {
                return 1.0 / displayScale
            }
        }
    }
    
    package var readableWidth: CGFloat {
        return self[EnvironmentValues.ReadableWidthKey.self]
    }
    
    fileprivate struct ReadableWidthKey : DerivedEnvironmentKey {
        static let cache = Mutex<[DynamicTypeSize: CGFloat]>([:])
        
        static func value(in environment: EnvironmentValues) -> CGFloat {
            let cached: CGFloat? = EnvironmentValues.ReadableWidthKey.cache.withLock { cache in
                // $s7SwiftUI17EnvironmentValuesVAAE16ReadableWidthKey33_1B17C64D9E901A0054B49B69A4A2439DLLV5value2in12CoreGraphics7CGFloatVAC_tFZAKSgSDyAA15DynamicTypeSizeOAKGzYuYTXEfU_
                return cache[environment.dynamicTypeSize]
            }
            
            // <+104>
            if let cached {
                return cached
            }
            
            // x21
            let body = Font.body
            let context = environment.fontResolutionContext
            let cfFont = body.platformFont(in: context)
            
            // <+408>
            let attributedString = NSAttributedString(
                string: String(repeating: "M", count: 62),
                attributes: [.font: cfFont]
            )
            
            // <+688>
            let ctLine = CTLineCreateWithAttributedString(attributedString)
            var bounds = CTLineGetTypographicBounds(ctLine, nil, nil, nil)
            bounds = bounds * 0.125
            bounds = ceil(bounds)
            bounds = bounds * 8.0
            
            EnvironmentValues.ReadableWidthKey.cache.withLock { cache in
                cache[environment.dynamicTypeSize] = bounds
            }
            
            return bounds
        }
    }
}

fileprivate struct DisplayScaleKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 1
    }
}

fileprivate struct DefaultPixelLengthKey : EnvironmentKey {
    static var defaultValue: CGFloat? {
        return nil
    }
}

extension EnvironmentValues {
    var effectiveFont: Font {
        return self[EnvironmentValues.EffectiveFontKey.self]
    }
    
    fileprivate struct EffectiveFontKey : DerivedEnvironmentKey {
        static func value(in environment: EnvironmentValues) -> Font {
            if let font = environment.font {
                return font
            }
            
            if let defaultFont = environment.defaultFont {
                return defaultFont
            }
            
            return environment.fallbackFont
        }
    }
}

extension EnvironmentValues {
    public var font: Font? {
        get {
            return self[FontKey.self]
        }
        set {
            self[FontKey.self] = newValue
        }
        _modify {
            yield &self[FontKey.self]
        }
    }
}

fileprivate struct FontKey : EnvironmentKey {
    static var defaultValue: Font? {
        return nil
    }
}

extension EnvironmentValues {
    package var defaultFont: Font? {
        get {
            return self[DefaultFontKey.self]
        }
        set {
            self[DefaultFontKey.self] = newValue
        }
        _modify {
            yield &self[DefaultFontKey.self]
        }
    }
}

fileprivate struct DefaultFontKey : EnvironmentKey {
    static var defaultValue: Font? {
        return nil
    }
}

extension EnvironmentValues {
    var fallbackFont: Font {
        return self[EnvironmentValues.FallbackFontKey.self]
    }
    
    fileprivate struct FallbackFontKey : DerivedEnvironmentKey {
        static func value(in environment: EnvironmentValues) -> Font {
            return environment.fallbackFontProvider.makeFont(in: environment)
        }
    }
}

extension EnvironmentValues {
    var effectiveSymbolFont: Font {
        return self[EnvironmentValues.EffectiveSymbolFontKey.self]
    }
    
    fileprivate struct EffectiveSymbolFontKey : DerivedEnvironmentKey {
        static func value(in environment: EnvironmentValues) -> Font {
            if let symbolFont = environment.symbolFont {
                return symbolFont
            }
            
            if let font = environment.font {
                return font
            }
            
            if let defaultSymbolFont = environment.defaultSymbolFont {
                return defaultSymbolFont
            }
            
            return environment.effectiveFont
        }
    }
}

extension EnvironmentValues {
    var symbolFont: Font? {
        get {
            return self[SymbolFontKey.self]
        }
        set {
            self[SymbolFontKey.self] = newValue
        }
    }
}

fileprivate struct SymbolFontKey : EnvironmentKey {
    static var defaultValue: Font? {
        return nil
    }
}

extension EnvironmentValues {
    var defaultSymbolFont: Font? {
        get {
            return self[DefaultSymbolFontKey.self]
        }
        set {
            self[DefaultSymbolFontKey.self] = newValue
        }
    }
}

fileprivate struct DefaultSymbolFontKey : EnvironmentKey {
    static var defaultValue: Font? {
        return nil
    }
}

extension EnvironmentValues {
    var defaultBaselineOffset: CGFloat {
        get {
            return self[DefaultBaselineOffsetKey.self]
        }
        set {
            self[DefaultBaselineOffsetKey.self] = newValue
        }
    }
    
    var defaultKerning: CGFloat {
        get {
            return self[DefaultKerningKey.self]
        }
        set {
            self[DefaultKerningKey.self] = newValue
        }
    }
    
    var defaultTracking: CGFloat {
        get {
            return self[DefaultTrackingKey.self]
        }
        set {
            self[DefaultTrackingKey.self] = newValue
        }
    }
    
    package func imageIsTemplate(renderingMode: Image.TemplateRenderingMode?) -> Bool {
        if let renderingMode {
            return renderingMode == .template
        } else {
            return self[DefaultRenderingModeKey.self] == .template
        }
    }
}

fileprivate struct DefaultBaselineOffsetKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct DefaultKerningKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct DefaultTrackingKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

extension EnvironmentValues {
    var strikethroughStyle: Text.LineStyle? {
        return self[StrikethroughStyleKey.self]
    }
    
    var underlineStyle: Text.LineStyle? {
        get {
            return self[UnderlineStyleKey.self]
        }
        set {
            self[UnderlineStyleKey.self] = newValue
        }
    }
    
    var textScale: Text.Scale? {
        get {
            return self[TextScaleKey.self]
        }
        set {
            self[TextScaleKey.self] = newValue
        }
    }
}

struct StrikethroughStyleKey : EnvironmentKey {
    static var defaultValue: Text.LineStyle? {
        return nil
    }
}

struct UnderlineStyleKey : EnvironmentKey {
    static var defaultValue: Text.LineStyle? {
        return nil
    }
}

struct TextScaleKey : EnvironmentKey {
    static var defaultValue: Text.Scale? {
        return nil
    }
}

fileprivate struct ImageScaleKey : EnvironmentKey {
    static var defaultValue: Image.Scale {
        return .medium
    }
}

fileprivate struct DefaultRenderingModeKey : EnvironmentKey {
    static var defaultValue: Image.TemplateRenderingMode {
        return .original
    }
}
