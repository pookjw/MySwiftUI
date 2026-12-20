// 7800CE2E251A218329C9998E1C3194FD
public import CoreGraphics
internal import UIFoundation

extension Text {
    @available(iOS, introduced: 13.0, deprecated: 100000.0, renamed: "foregroundStyle(_:)")
    @available(macOS, introduced: 10.15, deprecated: 100000.0, renamed: "foregroundStyle(_:)")
    @available(tvOS, introduced: 13.0, deprecated: 100000.0, renamed: "foregroundStyle(_:)")
    @available(watchOS, introduced: 6.0, deprecated: 100000.0, renamed: "foregroundStyle(_:)")
    @available(visionOS, introduced: 1.0, deprecated: 100000.0, renamed: "foregroundStyle(_:)")
    nonisolated public func foregroundColor(_ color: Color?) -> Text {
        assertUnimplemented()
    }
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    nonisolated public func foregroundStyle<S>(_ style: S) -> Text where S : ShapeStyle {
        if let casted = style as? Color {
            var copy = self
            copy.modifiers.append(.color(casted))
            return copy
        } else {
            let modifier = TextForegroundStyleModifier(style)
            var copy = self
            copy.modifiers.append(.anyTextModifier(modifier))
            return copy
        }
    }
    
    nonisolated public func font(_ font: Font?) -> Text {
        var copy = self
        copy.modifiers.append(.font(font))
        return copy
    }
    
    nonisolated public func fontWeight(_ weight: Font.Weight?) -> Text {
        var copy = self
        copy.modifiers.append(.weight(weight))
        return copy
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func fontWidth(_ width: Font.Width?) -> Text {
        let modifier = TextWidthModifier(width?.value)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    nonisolated public func bold() -> Text {
        let modifier = BoldTextModifier(isActive: true)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func bold(_ isActive: Bool) -> Text {
        let modifier = BoldTextModifier(isActive: isActive)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    nonisolated public func italic() -> Text {
        var copy = self
        copy.modifiers.append(.italic)
        return copy
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func italic(_ isActive: Bool) -> Text {
        let modifier = ItalicTextModifier(isActive: isActive)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 16.4, macOS 13.3, tvOS 16.4, watchOS 9.4, *)
    nonisolated public func monospaced(_ isActive: Bool = true) -> Text {
        let modifier = MonospacedTextModifier(isActive: isActive)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 16.1, macOS 13.0, tvOS 16.1, watchOS 9.1, *)
    nonisolated public func fontDesign(_ design: Font.Design?) -> Text {
        let modifier = TextDesignModifier(design)
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
    nonisolated public func monospacedDigit() -> Text {
        let modifier = MonospacedDigitTextModifier()
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    nonisolated public func strikethrough(_ isActive: Bool = true, color: Color? = nil) -> Text {
        let modifier = StrikethroughTextModifier(
            isActive ? Text.LineStyle(pattern: .solid, color: color) : nil
        )
        
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func strikethrough(_ isActive: Bool = true, pattern: Text.LineStyle.Pattern, color: Color? = nil) -> Text {
        let modifier = StrikethroughTextModifier(
            isActive ? Text.LineStyle(pattern: pattern, color: color) : nil
        )
        
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    nonisolated public func underline(_ isActive: Bool = true, color: Color? = nil) -> Text {
        let modifier = UnderlineTextModifier(
            isActive ? Text.LineStyle(pattern: .solid, color: color) : nil
        )
        
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func underline(_ isActive: Bool = true, pattern: Text.LineStyle.Pattern, color: Color? = nil) -> Text {
        let modifier = UnderlineTextModifier(
            isActive ? Text.LineStyle(pattern: pattern, color: color) : nil
        )
        
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
    
    nonisolated public func kerning(_ kerning: CGFloat) -> Text {
        var copy = self
        copy.modifiers.append(.kerning(kerning))
        return copy
    }
    
    nonisolated public func tracking(_ tracking: CGFloat) -> Text {
        var copy = self
        copy.modifiers.append(.tracking(tracking))
        return copy
    }
    
    nonisolated public func baselineOffset(_ baselineOffset: CGFloat) -> Text {
        var copy = self
        copy.modifiers.append(.baseline(baselineOffset))
        return copy
    }
    
    nonisolated public func _stylisticAlternative(_ alternative: Font._StylisticAlternative) -> Text {
        let modifier = StylisticAlternativeTextModifier(alternative)
        
        var copy = self
        copy.modifiers.append(.anyTextModifier(modifier))
        return copy
    }
}

@usableFromInline
package class AnyTextModifier {
    func isStyled(options: Text.ResolveOptions) -> Bool {
        return true
    }
    
    func modify(style: inout Text.Style, environment: EnvironmentValues) {
        fatalError()
    }
    
    func isEqual(to other: AnyTextModifier) -> Bool {
        fatalError()
    }
    
    init() {}
}

@available(*, unavailable)
extension AnyTextModifier : Sendable {}

final class TextForegroundStyleModifier : AnyTextModifier {
    private let style: AnyShapeStyle
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init<T : ShapeStyle>(_ style: T) {
        self.style = AnyShapeStyle(style)
        super.init()
    }
}

final class TextWidthModifier : AnyTextModifier {
    private let width: CGFloat?
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        if let width {
            let modifier = AnyDynamicFontModifier(Font.WidthModifier(width: width))
            style.fontModifiers.append(modifier)
        } else {
            style.fontModifiers.removeAll { modifier in
                return modifier is AnyDynamicFontModifier<Font.WidthModifier>
            }
            
            style.clearedFontModifiers.insert(ObjectIdentifier(Font.WidthModifier.self))
        }
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ width: CGFloat?) {
        self.width = width
        super.init()
    }
}

final class BoldTextModifier : AnyTextModifier {
    private let isActive: Bool
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(isActive: Bool) {
        self.isActive = isActive
        super.init()
    }
}

final class ItalicTextModifier : AnyTextModifier {
    private let isActive: Bool
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(isActive: Bool) {
        self.isActive = isActive
        super.init()
    }
}

final class MonospacedTextModifier : AnyTextModifier {
    private let isActive: Bool
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(isActive: Bool) {
        self.isActive = isActive
        super.init()
    }
}

final class TextDesignModifier : AnyTextModifier {
    private let design: Font.Design?
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        if let design {
            // <+144>
            let modifier = AnyDynamicFontModifier(Font.DesignModifier(design: design))
            style.fontModifiers.append(modifier)
        } else {
            // <+60>
            style.fontModifiers.removeAll { modifier in
                return modifier is AnyDynamicFontModifier<Font.DesignModifier>
            }
            
            style.clearedFontModifiers.insert(ObjectIdentifier(Font.DesignModifier.self))
        }
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ design: Font.Design?) {
        self.design = design
        super.init()
    }
}

final class MonospacedDigitTextModifier : AnyTextModifier {
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
}

final class StrikethroughTextModifier : AnyTextModifier {
    private let lineStyle: Text.LineStyle?
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        if let lineStyle {
            style.strikethrough = .explicit(lineStyle)
        } else {
            style.strikethrough = .default
        }
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ lineStyle: Text.LineStyle?) {
        self.lineStyle = lineStyle
        super.init()
    }
}

final class UnderlineTextModifier : AnyTextModifier {
    private let lineStyle: Text.LineStyle?
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        if let lineStyle {
            style.underline = .explicit(lineStyle)
        } else {
            style.underline = .default
        }
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ lineStyle: Text.LineStyle?) {
        self.lineStyle = lineStyle
        super.init()
    }
}

fileprivate final class StylisticAlternativeTextModifier : AnyTextModifier {
    private let value: Font._StylisticAlternative
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
    
    init(_ value: Font._StylisticAlternative) {
        self.value = value
        super.init()
    }
}

final class CollapsibleTextModifier : AnyTextModifier {
    override func isStyled(options: Text.ResolveOptions) -> Bool {
        return false
    }
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        // noop
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        return other is Self
    }
}

final class TextForegroundKeyColorModifier : AnyTextModifier {
    @safe static nonisolated(unsafe) let shared = TextForegroundKeyColorModifier()
    
    override func modify(style: inout Text.Style, environment: EnvironmentValues) {
        style.color = .foregroundKeyColor(base: style.color.baseStyle(in: environment))
    }
    
    override func isEqual(to other: AnyTextModifier) -> Bool {
        assertUnimplemented()
    }
}

extension Text.Style {
    enum TextStyleFont {
        case explicit(Font) // Font
        case implicit // 0
        case `default`// 1
        
        func resolve(
            in environment: EnvironmentValues,
            includeDefaultAttributes: Bool = true
        ) -> Font? {
            switch self {
            case .explicit(let font):
                return font
            case .implicit:
                guard includeDefaultAttributes else {
                    return nil
                }
                
                // <+120>
                return environment.effectiveFont
            case .default:
                guard includeDefaultAttributes else {
                    return nil
                }
                
                // <+44>
                return environment.defaultFont ?? environment.fallbackFont
            }
        }
    }
    
    enum TextStyleColor {
        case explicit(AnyShapeStyle)
        case foregroundKeyColor(base: AnyShapeStyle) // 0x4000000000000000
        case implicit // 0x8000000000000000
        case `default` // 0x8000000000000008
        
        func resolve(
            in environment: EnvironmentValues,
            with options: Text.ResolveOptions,
            properties: inout Text.ResolvedProperties,
            includeDefaultAttributes: Bool = true
        ) -> Color.ResolvedHDR? {
            switch self {
            case .explicit(let style):
                // <+68>
                if options.contains(.allowsKeyColors) {
                    // <+336>
                    var shape = _ShapeStyle_Shape(
                        operation: .resolveStyle(name: .foreground, levels: 0..<1),
                        result: .none,
                        environment: environment,
                        foregroundStyle: nil,
                        bounds: nil,
                        role: .stroke,
                        substrate: nil
                    )
                    
                    style._apply(to: &shape)
                    
                    let pack: _ShapeStyle_Pack
                    if case .pack(let _pack) = shape.result {
                        // <+464>
                        pack = _pack
                    } else {
                        // <+456>
                        pack = _ShapeStyle_Pack()
                    }
                    
                    let style = pack[.foreground, 0]
                    return properties.addCustomStyle(style)
                } else if let fallbackColor = style.fallbackColor(in: environment, level: 0) {
                    return fallbackColor.provider.resolveHDR(in: environment)
                } else {
                    // <+224>
                    return Color.foreground.provider.resolveHDR(in: environment)
                }
            case .foregroundKeyColor(let base):
                // <+60>
                if options.contains(.allowsKeyColors) {
                    // <+176>
                    return Color.ResolvedHDR(
                        Color.Resolved(linearRed: -1, linearGreen: -1, linearBlue: -1, opacity: 1),
                        headroom: nil
                    )
                } else if let fallbackColor = base.fallbackColor(in: environment, level: 0) {
                    return fallbackColor.provider.resolveHDR(in: environment)
                } else {
                    // <+224>
                    return Color.foreground.provider.resolveHDR(in: environment)
                }
            case .implicit, .default:
                // <+112>
                guard includeDefaultAttributes else {
                    return nil
                }
                
                // <+116>
                if options.contains(.foregroundKeyColor) {
                    // <+176>
                    return Color.ResolvedHDR(
                        Color.Resolved(linearRed: -1, linearGreen: -1, linearBlue: -1, opacity: 1),
                        headroom: nil
                    )
                } else {
                    // <+120>
                    if case .implicit = self {
                        // <+132>
                        if let foregroundColor = environment.foregroundColor {
                            // <+328>
                            if options.contains(.allowsKeyColors) {
                                // <+336>
                                var shape = _ShapeStyle_Shape(
                                    operation: .resolveStyle(name: .foreground, levels: 0..<1),
                                    result: .none,
                                    environment: environment,
                                    foregroundStyle: nil,
                                    bounds: nil,
                                    role: .stroke,
                                    substrate: nil
                                )
                                
                                AnyShapeStyle(foregroundColor)._apply(to: &shape)
                                
                                let pack: _ShapeStyle_Pack
                                if case .pack(let _pack) = shape.result {
                                    // <+464>
                                    pack = _pack
                                } else {
                                    // <+456>
                                    pack = _ShapeStyle_Pack()
                                }
                                
                                let style = pack[.foreground, 0]
                                return properties.addCustomStyle(style)
                            } else {
                                // <+80>
                                if let fallbackColor = AnyShapeStyle(foregroundColor).fallbackColor(in: environment, level: 0) {
                                    return fallbackColor.provider.resolveHDR(in: environment)
                                } else {
                                    // <+224>
                                    return Color.foreground.provider.resolveHDR(in: environment)
                                }
                            }
                        } else {
                            let primaryColor = Color.primary
                            
                            // <+68>
                            if options.contains(.allowsKeyColors) {
                                // <+336>
                                var shape = _ShapeStyle_Shape(
                                    operation: .resolveStyle(name: .foreground, levels: 0..<1),
                                    result: .none,
                                    environment: environment,
                                    foregroundStyle: nil,
                                    bounds: nil,
                                    role: .stroke,
                                    substrate: nil
                                )
                                
                                AnyShapeStyle(primaryColor)._apply(to: &shape)
                                
                                let pack: _ShapeStyle_Pack
                                if case .pack(let _pack) = shape.result {
                                    // <+464>
                                    pack = _pack
                                } else {
                                    // <+456>
                                    pack = _ShapeStyle_Pack()
                                }
                                
                                let style = pack[.foreground, 0]
                                return properties.addCustomStyle(style)
                            } else {
                                // <+80>
                                if let fallbackColor = AnyShapeStyle(primaryColor).fallbackColor(in: environment, level: 0) {
                                    return fallbackColor.provider.resolveHDR(in: environment)
                                } else {
                                    // <+224>
                                    return Color.foreground.provider.resolveHDR(in: environment)
                                }
                            }
                        }
                    } else {
                        // <+312>
                        if let defaultForegroundColor = environment.defaultForegroundColor {
                            // <+328>
                            if options.contains(.allowsKeyColors) {
                                // <+336>
                                var shape = _ShapeStyle_Shape(
                                    operation: .resolveStyle(name: .foreground, levels: 0..<1),
                                    result: .none,
                                    environment: environment,
                                    foregroundStyle: nil,
                                    bounds: nil,
                                    role: .stroke,
                                    substrate: nil
                                )
                                
                                AnyShapeStyle(defaultForegroundColor)._apply(to: &shape)
                                
                                let pack: _ShapeStyle_Pack
                                if case .pack(let _pack) = shape.result {
                                    // <+464>
                                    pack = _pack
                                } else {
                                    // <+456>
                                    pack = _ShapeStyle_Pack()
                                }
                                
                                let style = pack[.foreground, 0]
                                return properties.addCustomStyle(style)
                            } else {
                                // <+80>
                                if let fallbackColor = AnyShapeStyle(defaultForegroundColor).fallbackColor(in: environment, level: 0) {
                                    return fallbackColor.provider.resolveHDR(in: environment)
                                } else {
                                    // <+224>
                                    return Color.foreground.provider.resolveHDR(in: environment)
                                }
                            }
                        } else {
                            // <+148>
                            let primaryColor = Color.primary
                            
                            // <+68>
                            if options.contains(.allowsKeyColors) {
                                // <+336>
                                var shape = _ShapeStyle_Shape(
                                    operation: .resolveStyle(name: .foreground, levels: 0..<1),
                                    result: .none,
                                    environment: environment,
                                    foregroundStyle: nil,
                                    bounds: nil,
                                    role: .stroke,
                                    substrate: nil
                                )
                                
                                AnyShapeStyle(primaryColor)._apply(to: &shape)
                                
                                let pack: _ShapeStyle_Pack
                                if case .pack(let _pack) = shape.result {
                                    // <+464>
                                    pack = _pack
                                } else {
                                    // <+456>
                                    pack = _ShapeStyle_Pack()
                                }
                                
                                let style = pack[.foreground, 0]
                                return properties.addCustomStyle(style)
                            } else {
                                // <+80>
                                if let fallbackColor = AnyShapeStyle(primaryColor).fallbackColor(in: environment, level: 0) {
                                    return fallbackColor.provider.resolveHDR(in: environment)
                                } else {
                                    // <+224>
                                    return Color.foreground.provider.resolveHDR(in: environment)
                                }
                            }
                        }
                    }
                }
            }
        }
        
        @inline(always) // 원래 없음
        func foregrounddStyle(for color: Color, in environment: EnvironmentValues) -> AnyShapeStyle {
            return AnyShapeStyle(color)
                .copyStyle(
                    name: .foreground,
                    in: environment,
                    foregroundStyle: self.baseStyle(in: environment)
                )
        }
        
        fileprivate func baseStyle(in environment: EnvironmentValues) -> AnyShapeStyle {
            switch self {
            case .explicit(let style):
                // <+48>
                return style
            case .foregroundKeyColor(let style):
                // <+40>
                return style
            case .implicit:
                // <+76>
                return environment.foregroundStyle ?? HierarchicalShapeStyle.sharedPrimary
            case .default:
                // <+100>
                return environment.defaultForegroundStyle ?? HierarchicalShapeStyle.sharedPrimary
            }
        }
    }
    
    enum LineStyle {
        case explicit(Text.LineStyle)
        case implicit // 0x0, 0x1
        case `default` // 0x0, 0x2
    }
}
