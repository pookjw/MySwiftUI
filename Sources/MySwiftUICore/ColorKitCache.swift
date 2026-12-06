// 4330A474F53D66045762501ED6F8A749
internal import Foundation
internal import _MySwiftUICoreShims

extension Color.Resolved {
    fileprivate static let cache = ObjectCache<Color.Resolved, NSObject> { resolved in
        return CoreColor.platformColor(resolvedColor: resolved)!
    }
    
    var kitColor: NSObject {
        return Color.Resolved.cache[self]
    }
}

extension Color.ResolvedHDR {
    var kitColor: NSObject {
        return self.base.kitColor
    }
}

extension CoreColor {
    static func platformColor(resolvedColor: Color.Resolved) -> NSObject? {
        var s0 = resolvedColor.linearRed
        var s1 = resolvedColor.linearGreen
        var s2 = resolvedColor.linearBlue
        var s3 = resolvedColor.opacity
        
        let s8 = s3
        let s9 = s2
        let s11 = s1
        let s10 = s0
        
        s0 = -s0
        s0 = (s10 > 0) ? s10 : s0
        s1 = Float(bitPattern: 0x3b4d2e1c)
        
        var s12: Float
        if s0 <= s1 {
            // <+132>
            s1 = Float(bitPattern: 0x414eb852)
            s12 = s0 * s1
            // <+148>
        } else {
            // <+68>
            s12 = 1
            
            if s0 == s12 {
                // <+148>
            } else {
                s1 = Float(bitPattern: 0x3ed55555)
                s0 = powf(s0, s1)
                s1 = Float(bitPattern: 0x3f870a3d)
                s0 = s0 * s1
                s1 = Float(bitPattern: 0xbd6147ae)
                s12 = s0 + s1
                // <+148>
            }
        }
        
        // <+148>
        s0 = -s11
        s0 = (s11 > 0) ? s11 : s0
        s1 = Float(bitPattern: 0x3b4d2e1c)
        
        var s13: Float
        if s0 <= s1 {
            // <+244>
            s1 = Float(bitPattern: 0x414eb852)
            s13 = s0 * s1
            // <+260>
        } else {
            // <+180>
            s13 = 1
            
            if s0 == s13 {
                // <+260>
            } else {
                s1 = Float(bitPattern: 0x3ed55555)
                s0 = powf(s0, s1)
                s1 = Float(bitPattern: 0x3f870a3d)
                s0 = s0 * s1
                s1 = Float(bitPattern: 0xbd6147ae)
                s13 = s0 + s1
                // <+260>
            }
        }
        
        // <+260>
        s0 = -s9
        s0 = (s9 > 0) ? s9 : s0
        s1 = Float(bitPattern: 0x3b4d2e1c)
        
        if s0 <= s1 {
            // <+356>
            s1 = Float(bitPattern: 0x414eb852)
            s1 = s0 * s1
            // <+372>
        } else {
            // <+292>
            s1 = 1
            
            if s0 == s1 {
                // <+372>
            } else {
                s1 = Float(bitPattern: 0x3ed55555)
                s0 = powf(s0, s1)
                s1 = Float(bitPattern: 0x3f870a3d)
                s0 = s0 * s1
                s1 = Float(bitPattern: 0xbd6147ae)
                s1 = s0 + s1
                // <+372>
            }
        }
        
        // <+372>
        s0 = -s13
        s2 = (s11 > 0) ? s13 : s0
        s0 = -s12
        s0 = (s10 > 0) ? s12 : s0
        s3 = -s1
        s3 = (s9 > 0) ? s1 : s3
        
        return CorePlatformColorForRGBA(.uiKit, CGFloat(s0), CGFloat(s2), CGFloat(s3), CGFloat(s8))
    }
}
