// E539E054FF6DF2E95534C4C9F8C35428
internal import CoreText
internal import UIFoundation
private import _CoreTextPrivate
private import _MySwiftUICoreShims

class AnyFontModifier : Hashable, @unchecked Sendable {
    static func == (lhs: AnyFontModifier, rhs: AnyFontModifier) -> Bool {
        return lhs.isEqual(to: rhs)
    }
    
    static func `static`<T : StaticFontModifier>(_ type: T.Type) -> AnyFontModifier {
        assertUnimplemented()
    }
    
    func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
        // noop
    }
    
    func modify(traits: inout Font.ResolvedTraits) {
        // noop
    }
    
    func isEqual(to other: AnyFontModifier) -> Bool {
        return false
    }
    
    func hash(into hasher: inout Hasher) {
        // noop
    }
    
    var typeID: ObjectIdentifier {
        fatalError() // abtract
    }
    
    var hashValue: Int {
        var hasher = Hasher()
        self.hash(into: &hasher)
        return hasher.finalize()
    }
    
    init() {}
    
    fileprivate static func languageModifier(_: String) -> AnyFontModifier {
        assertUnimplemented()
    }
}

final class AnyDynamicFontModifier<T : FontModifier> : AnyFontModifier, @unchecked Sendable {
    let modifier: T
    
    init(_ modifier: T) {
        self.modifier = modifier
    }
    
    override func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
        return self.modifier.modify(descriptor: &descriptor, in: context)
    }
    
    override func modify(traits: inout Font.ResolvedTraits) {
        return self.modifier.modify(traits: &traits)
    }
    
    override func isEqual(to other: AnyFontModifier) -> Bool {
        guard let casted = other as? Self else {
            return false
        }
        
        return casted.modifier == self.modifier
    }
    
    override func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(T.self))
        self.modifier.hash(into: &hasher)
    }
    
    override var typeID: ObjectIdentifier {
        return ObjectIdentifier(T.self)
    }
}

extension Text.Style {
    func nsAttributes(
        content: (() -> String)?,
        environment: EnvironmentValues,
        includeDefaultAttributes: Bool,
        with options: Text.ResolveOptions,
        properties: inout Text.ResolvedProperties
    ) -> [NSAttributedString.Key: Any] {
        /*
         content -> x0/x1 -> x19 + 0x20 / x19 + 0x28
         environment -> x2 -> x23
         includeDefaultAttributes -> w3 -> w21
         options -> x4 -> x20
         properties -> x5 -> x19 + 0xd8
         */
        // <+440>
        var result: [NSAttributedString.Key: Any] = [:]
        // x19 + 0xac
        let shouldRedactContent = environment.shouldRedactContent
        
        // <+548>
        var fontModifiers: [AnyFontModifier]
        if self.clearedFontModifiers.isEmpty {
            fontModifiers = environment.fontModifiers
            // <+1476>
        } else {
            fontModifiers = []
            // <+744>
            
            for modifier in environment.fontModifiers {
                let typeID = modifier.typeID
                
                guard !self.clearedFontModifiers.contains(typeID) else {
                    continue
                }
                
                if
                    let casted = modifier as? AnyDynamicFontModifier<Font.WeightModifier>,
                    casted.modifier.weight.value >= 0.3,
                    !isLinkedOnOrAfter(.v7)
                {
                    guard !self.clearedFontModifiers.contains(ObjectIdentifier(Font.BoldModifier.self)) else {
                        continue
                    }
                }
                
                // <+808>
                fontModifiers.append(modifier)
            }
            
            // <+1476>
        }
        
        // <+1476>
        fontModifiers.append(contentsOf: self.fontModifiers)
        // <+1504>
        properties.paragraph.compositionLanguage = .none
        
        var attributes: [NSAttributedString.Key : Any]
        
        if (self.typesettingConfiguration.language == .automatic) {
            attributes = [:]
        } else {
            // <+1688>
            let resolved = self.typesettingConfiguration.language
                .resolve(with: content, locale: environment.locale)
            
            attributes = [:]
            
            switch resolved {
            case .explicit(let identifier, let flags):
                // <+1968>
                attributes = [:]
                result = attributes
                result[NSAttributedString.Key.languageIdentifier] = identifier
                
                let compositionLanguage = CTParagraphStyleGetCompositionLanguageForLanguage(identifier as NSString)
                properties.paragraph.compositionLanguage = unsafe NSCompositionLanguage(rawValue: Int(compositionLanguage.rawValue)).unsafelyUnwrapped
                
                if flags.contains(.modifyFont) {
                    // <+2144>
                    fontModifiers.append(.languageModifier(identifier))
                }
            case .detected(let identifier):
                // <+2144>
                fontModifiers.append(.languageModifier(identifier))
            case .automatic:
                // <+2244>
                break
            }
        }
        
        // <+2244>
        if
            let identifier = result[NSAttributedString.Key.languageIdentifier],
            let casted = identifier as? String
        {
            properties.paragraph.languageIdentifiers.insert(casted)
        }
        
        // <+2360>
        if let fontModifier = self.typesettingConfiguration.languageAwareLineHeightRatio.fontModifier {
            fontModifiers.append(fontModifier)
        }
        
        // <+2436>
        let kitFont = NSAttributedString.Key.kitFont
        
        if let resolved = self.baseFont.resolve(in: environment, includeDefaultAttributes: includeDefaultAttributes) {
            // <+2584>
            // inlined
            result[kitFont] = resolved.platformFont(
                in: environment.fontResolutionContext,
                modifiers: fontModifiers,
                overrideContextModifiers: true
            )
        } else {
            result.removeValue(forKey: kitFont)
        }
        
        // <+2944>
        if let resolvedColor = self.color.resolve(
            in: environment,
            with: options,
            properties: &properties,
            includeDefaultAttributes: includeDefaultAttributes && !options.contains(.writeAuxiliaryMetadata)
        ) {
            let kitForegroundColor = NSAttributedString.Key.kitForegroundColor
            var base = resolvedColor.base
            
            if shouldRedactContent {
                base.opacity = base.opacity * 0.16
            }
            
            result[kitForegroundColor] = base.kitColor
            
            // <+3324>
            if properties.features.contains(.keyColor) || (base.linearRed != -1.0) || (base.linearGreen != -1.0) {
                // <+3368>
            } else {
                properties.features.formUnion(.keyColor)
            }
        }
        
        // <+3368>
        if let backgroundColor {
            let resolved = backgroundColor.provider.resolveHDR(in: environment)
            let kitBackgroundColor = NSAttributedString.Key.kitBackgroundColor
            result[kitBackgroundColor] = resolved.kitColor
            
            // <+3676>
            if properties.features.contains(.keyColor) || (resolved.base.linearRed != -1.0) || (resolved.base.linearGreen != -1.0) {
                // <+3720>
            } else {
                properties.features.formUnion(.keyColor)
            }
        }
        
        // <+3720>
        let baselineOffset = self.baselineOffset ?? environment.defaultBaselineOffset
        if !(baselineOffset == 0) {
            // <+3824>
            result[NSAttributedString.Key.kitBaselineOffset] = baselineOffset
        }
        
        // <+3932>
        let kerning = self.kerning ?? environment.defaultKerning
        if !(kerning == 0) {
            result[NSAttributedString.Key.kitKern] = kerning
        }
        
        // <+4204>
        let tracking = self.tracking ?? environment.defaultTracking
        if !(tracking == 0) {
            result[NSAttributedString.Key.kitTracking] = tracking
        }
        
        // <+4364>
        let strikethroughStyle: Text.LineStyle?
        switch self.strikethrough {
        case .explicit(let style):
            // <+4556>
            strikethroughStyle = style
        case .implicit:
            // <+4396>
            strikethroughStyle = environment.strikethroughStyle
        case .default:
            // <+4452>
            strikethroughStyle = nil
        }
        
        if let strikethroughStyle {
            let resolved: Color.Resolved?
            if let color = strikethroughStyle.color {
                resolved = color.provider.resolveHDR(in: environment).base
            } else {
                resolved = nil
            }
            
            result[NSAttributedString.Key.kitStrikethroughStyle] = (strikethroughStyle.nsUnderlineStyleValue as NSNumber)
            
            if let resolved {
                result[NSAttributedString.Key.kitStrikethroughColor] = resolved.kitColor
                
                if properties.features.contains(.keyColor) || (resolved.linearRed != -1.0) || (resolved.linearGreen != -1.0) {
                } else {
                    properties.features.formUnion(.keyColor)
                }
            }
        }
        
        // <+5020>
        let underlineStyle: Text.LineStyle?
        switch self.underline {
        case .explicit(let style):
            // <+5208>
            underlineStyle = style
        case .implicit:
            // <+5048>
            underlineStyle = environment.underlineStyle
        case .default:
            // <+5104>
            underlineStyle = nil
        }
        
        if let underlineStyle {
            // <+5208>
            let resolved: Color.Resolved?
            if let color = underlineStyle.color {
                resolved = color.provider.resolveHDR(in: environment).base
            } else {
                resolved = nil
            }
            
            result[NSAttributedString.Key.kitUnderlineStyle] = (underlineStyle.nsUnderlineStyleValue as NSNumber)
            
            if let resolved {
                result[NSAttributedString.Key.kitUnderlineColor] = resolved.kitColor
                
                if properties.features.contains(.keyColor) || (resolved.linearRed != -1.0) || (resolved.linearGreen != -1.0) {
                } else {
                    properties.features.formUnion(.keyColor)
                }
            }
        }
        
        // <+5672>
        if let encapsulation {
            let key = NSAttributedString.Key.textEncapsulationAttributeName
            let resolved = encapsulation.resolve(in: environment)
            result[key] = resolved
        }
        
        // <+5924>
        if !environment.shouldRedactContent {
            let environmentScale = environment.textScale
            
            if let textScale = self.scale ?? environmentScale, textScale == .secondary {
                // <+6172>
                result[NSAttributedString.Key.textScaleAttributeName] = NSTextScale.secondary.rawValue
            }
        }
        
        // <+6236>
        if let adaptiveImageGlyph {
            let converted = CTAdaptiveImageGlyph._adaptiveImageGlyph(convertingFrom: adaptiveImageGlyph)
            let glyph = NSAdaptiveImageGlyph(ctAdaptiveImageGlyph: converted)
            result[NSAttributedString.Key.adaptiveImageGlyph] = glyph
        }
        
        // <+6548>
        if let shadow {
            let resolvedColor = shadow.shadow.color.provider.resolveHDR(in: environment)
            
            let resolvedStyle = ResolvedShadowStyle(
                color: resolvedColor,
                radius: shadow.shadow.radius + shadow.shadow.radius,
                offset: shadow.shadow.offset,
                midpoint: 0.5,
                kind: .drop
            )
            
            var v1 = ((shadow.shadow.radius * -2.8) + shadow.shadow.offset.height, (shadow.shadow.radius * -2.8) + shadow.shadow.offset.width)
            var v0 = ((shadow.shadow.radius * -2.8) - shadow.shadow.offset.height, (shadow.shadow.radius * -2.8) - shadow.shadow.offset.width)
            let v3 = (properties.insets.top, properties.insets.leading)
            let v2 = (properties.insets.bottom, properties.insets.trailing)
            v0.0 = (v2.0 > v0.0) ? v0.0 : v2.0
            v0.1 = (v2.1 > v0.1) ? v0.1 : v2.1
            v1.0 = (v3.0 > v1.0) ? v1.0 : v3.0
            v1.1 = (v3.1 > v1.1) ? v1.1 : v3.1
            
            properties.insets = EdgeInsets(
                top: v1.0,
                leading: v1.1,
                bottom: v0.0,
                trailing: v0.1
            )
            
            result.setShadow(shadowStyle: resolvedStyle)
        } else {
            // <+6732>
            if
                options.contains(.includeTransitions),
                let transition
            {
                // <+6748>
                if let shadow = CoreMakeNSShadowWithCustomStyleIndex(
                    .uiKit,
                    CGFloat(UInt(bitPattern: properties.transitions.count))
                ) {
                    result[NSAttributedString.Key.kitShadow] = shadow
                }
                
                // <+6876>
                properties.transitions.append(
                    Text.ResolvedProperties.Transition(
                        transition: transition.resolved.transition
                    )
                )
            }
        }
        
        // <+7008>
        if (includeDefaultAttributes || shouldRedactContent) {
            result[NSAttributedString.Key.kitParagraphStyle] = properties.paragraph
                .style(
                    environment: environment,
                    alignment: self.alignment,
                    writingDirection: self.writingDirection,
                    lineHeight: self.lineHeight
                )
        }
        
        // <+7148>
        if !options.contains(.includeAccessibility) || shouldRedactContent {
            // <+7228>
        } else {
            self.resolveAccessibilitySpeechAttributes(
                into: &result,
                environment: environment,
                options: includeDefaultAttributes ? [.includeDefaultAttributes] : []
            )
            
            self.resolveAccessibilityTextAttributes(into: &result, environment: environment)
        }
        
        // <+7228>
        if !self.customAttributes.isEmpty {
            result[NSAttributedString.Key.customAttributes] = Text.CustomAttributes(attributes: self.customAttributes)
        }
        
        if
            self.superscript != nil,
            let font = result[kitFont]
        {
            let ctFont = font as! CTFont
            
            let baselineOffset: CGFloat
            if
                let value = result[NSAttributedString.Key.kitBaselineOffset],
                let casted = value as? CGFloat
            {
                baselineOffset = casted
            } else {
                baselineOffset = 0
            }
            
            let fontDescriptor = CTFontCopyFontDescriptor(ctFont)
            let height = CTFontGetWeight(ctFont)
            
            let scaled = fontDescriptor.scaled(
                by: 0.65,
                toMultipleOf: 0.25,
                maintainedVisualWeight: height
            )
            
            let newFont = CTFontCreateWithFontDescriptor(
                scaled,
                0,
                nil
            )
            
            let capHeight = baselineOffset + (CTFontGetCapHeight(ctFont) - CTFontGetCapHeight(newFont))
            result[kitFont] = newFont
            result[NSAttributedString.Key.kitBaselineOffset] = capHeight
        }
        
        // <+7796>
        return result
    }
}

extension TypesettingLanguageAwareLineHeightRatio {
    var fontModifier: AnyFontModifier? {
        switch self.storage {
        case .custom(let value):
            return AnyDynamicFontModifier(LanguageAwareLineHeightRatioFontModifier(ratio: value))
        case .automatic:
            return nil
        case .disable:
            return AnyDynamicFontModifier(LanguageAwareLineHeightRatioFontModifier(ratio: 0))
        case .legacy:
            return AnyDynamicFontModifier(LanguageAwareLineHeightRatioFontModifier(ratio: 0.33))
        }
    }
}
