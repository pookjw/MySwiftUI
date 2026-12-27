internal import Foundation

struct _ShapeStyle_ResolverMode {
    var bundle: Bundle? // 0x0
    var foregroundLevels: UInt16 // 0x8
    var options: _ShapeStyle_ResolverMode.Options // 0xa
    
    init(foregroundLevels: UInt16 = 0, options: _ShapeStyle_ResolverMode.Options = []) {
        self.bundle = nil
        self.foregroundLevels = foregroundLevels
        self.options = options
    }
    
    init(rbSymbolStyleMask: UInt32, location: Image.Location) {
        self.bundle = nil
        self.foregroundLevels = 0
        self.options = []
        
        let w8: _ShapeStyle_ResolverMode.Options
        let w9: UInt16
        
        if (rbSymbolStyleMask & (1 << 9)) != 0 {
            // <+60>
            self.options = [.multicolor]
            
            if case .bundle(let bundle) = location {
                // <+84>
                self.bundle = bundle
            } else {
                // <+76>
                self.bundle = nil
            }
            
            // <+88>
            w8 = [.foregroundPalette, .multicolor]
            
            if (rbSymbolStyleMask & (1 << 8)) != 0 {
                // <+52>
                w9 = 5
            } else {
                // <+96>
                if (rbSymbolStyleMask & (1 << 7)) != 0 {
                    // <+124>
                    w9 = 4
                } else if (rbSymbolStyleMask & (1 << 6)) != 0 {
                    // <+132>
                    w9 = 3
                } else if (rbSymbolStyleMask & (1 << 5)) != 0 {
                    // <+140>
                    w9 = 2
                } else if (rbSymbolStyleMask & (1 << 0)) == 0 {
                    // <+152>
                    return
                } else {
                    // <+112>
                    self.foregroundLevels = 1
                    return
                }
            }
        } else {
            // <+40>
            w8 = [.foregroundPalette]
            
            if (rbSymbolStyleMask & (1 << 8)) == 0 {
                // <+96>
                if (rbSymbolStyleMask & (1 << 7)) != 0 {
                    // <+124>
                    w9 = 4
                } else if (rbSymbolStyleMask & (1 << 6)) != 0 {
                    // <+132>
                    w9 = 3
                } else if (rbSymbolStyleMask & (1 << 5)) != 0 {
                    // <+140>
                    w9 = 2
                } else if (rbSymbolStyleMask & (1 << 0)) == 0 {
                    // <+152>
                    return
                } else {
                    // <+112>
                    self.foregroundLevels = 1
                    return
                }
            } else {
                w9 = 5
                // <+144>
            }
        }
        
        // <+144>
        self.foregroundLevels = w9
        self.options = w8
    }
}

extension _ShapeStyle_ResolverMode : Equatable {
}

extension _ShapeStyle_ResolverMode {
    struct Options : OptionSet {
        let rawValue: UInt8
        
        static var foregroundPalette: _ShapeStyle_ResolverMode.Options {
            return _ShapeStyle_ResolverMode.Options(rawValue: 1 << 0)
        }
        
        static var background: _ShapeStyle_ResolverMode.Options {
            return _ShapeStyle_ResolverMode.Options(rawValue: 1 << 1)
        }
        
        static var multicolor: _ShapeStyle_ResolverMode.Options {
            return _ShapeStyle_ResolverMode.Options(rawValue: 1 << 2)
        }
    }
}
