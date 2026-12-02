internal import Foundation

extension AttributedString {
    func transformingUIKitAttributedForSwiftUI() -> AttributedString {
        // <+2984>
        var result = self
        
        for run in result.runs {
            // <+3352>
            if
                let backgroundColor = run.attributes.uiKit.backgroundColor,
                (run.attributes.mySwiftUI.backgroundColor == nil)
            {
                // <+3952>
                let color = Color(_platformColor: backgroundColor, definition: UIKitPlatformColorDefinition.self)
                result[run.range][AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute.self] = color
                result[run.range][AttributeScopes.UIKitAttributes.BackgroundColorAttribute.self] = nil
            }
            
            // <+4260>
            if
                let foregroundColor = run.attributes.uiKit.foregroundColor,
                (run.attributes.mySwiftUI.foregroundColor == nil)
            {
                // <+4668>
                let color = Color(_platformColor: foregroundColor, definition: UIKitPlatformColorDefinition.self)
                result[run.range][AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.self] = color
                result[run.range][AttributeScopes.UIKitAttributes.ForegroundColorAttribute.self] = nil
            }
            
            // <+4976>
            if
                let font = run.attributes.uiKit.font,
                (run.attributes.mySwiftUI.font == nil)
            {
                // <+5384>
                result[run.range][AttributeScopes.MySwiftUIAttributes.FontAttribute.self] = Font(font)
                result[run.range][AttributeScopes.UIKitAttributes.FontAttribute.self] = nil
            }
            
            // <+5676>
            if
                let kern = run.attributes.uiKit.kern,
                (run.attributes.mySwiftUI.kern == nil)
            {
                result[run.range][AttributeScopes.MySwiftUIAttributes.KerningAttribute.self] = kern
                result[run.range][AttributeScopes.UIKitAttributes.KernAttribute.self] = nil
            }
            
            // <+6356>
            if
                let tracking = run.attributes.uiKit.tracking,
                (run.attributes.mySwiftUI.tracking == nil)
            {
                result[run.range][AttributeScopes.MySwiftUIAttributes.TrackingAttribute.self] = tracking
                result[run.range][AttributeScopes.UIKitAttributes.TrackingAttribute.self] = nil
            }
            
            // <+7036>
            if
                let baselineOffset = run.attributes.uiKit.baselineOffset,
                (run.attributes.mySwiftUI.baselineOffset == nil)
            {
                result[run.range][AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute.self] = baselineOffset
                result[run.range][AttributeScopes.UIKitAttributes.BaselineOffsetAttribute.self] = nil
            }
            
            // <+7716>
            if
                let strikethroughStyle = run.attributes.uiKit.strikethroughStyle,
                (run.attributes.mySwiftUI.strikethroughStyle == nil)
            {
                // <+8768>
                var lineStyle = Text.LineStyle(_nsUnderlineStyle: strikethroughStyle)
                
                if
                    let strikethroughColor = run.attributes.uiKit.strikethroughColor,
                    var _lineStyle = lineStyle
                {
                    _lineStyle.color = Color(_platformColor: strikethroughColor, definition: UIKitPlatformColorDefinition.self)
                    lineStyle = _lineStyle
                }
                
                result[run.range][AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute.self] = lineStyle
                result[run.range][AttributeScopes.UIKitAttributes.StrikethroughStyleAttribute.self] = nil
                result[run.range][AttributeScopes.UIKitAttributes.StrikethroughColorAttribute.self] = nil
            }
            
            // <+9668>
            if
                let underlineStyle = run.attributes.uiKit.underlineStyle,
                (run.attributes.mySwiftUI.underlineStyle == nil)
            {
                // <+10716>
                var lineStyle = Text.LineStyle(_nsUnderlineStyle: underlineStyle)
                
                if
                    let underlineColor = run.attributes.uiKit.underlineColor,
                    var _lineStyle = lineStyle
                {
                    _lineStyle.color = Color(_platformColor: underlineColor, definition: UIKitPlatformColorDefinition.self)
                    lineStyle = _lineStyle
                }
                
                result[run.range][AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute.self] = lineStyle
                result[run.range][AttributeScopes.UIKitAttributes.UnderlineStyleAttribute.self] = nil
                result[run.range][AttributeScopes.UIKitAttributes.UnderlineColorAttribute.self] = nil
            }
            
            // <+11612>
            if
                let adaptiveImageGlyph = run.attributes.uiKit.adaptiveImageGlyph,
                (run.attributes.mySwiftUI.adaptiveImageGlyph == nil)
            {
                result[run.range][AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute.self] = adaptiveImageGlyph
                result[run.range][AttributeScopes.UIKitAttributes.AdaptiveImageGlyphAttribute.self] = nil
            }
        }
        
        return result
    }
}
