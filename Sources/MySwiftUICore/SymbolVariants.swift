// 10D838C6E672964CE3DB0EADFD20CA25
internal import CoreGraphics

public struct SymbolVariants : Hashable, Sendable {
    private var flags: SymbolVariants.Flags
    private var shape: SymbolVariants.Shape?
    
    public static var none: SymbolVariants {
        return SymbolVariants(flags: [], shape: nil)
    }
    
    public static var circle: SymbolVariants {
        return SymbolVariants(flags: [], shape: .circle)
    }
    
    public static var square: SymbolVariants {
        return SymbolVariants(flags: [], shape: .square)
    }
    
    public static var rectangle: SymbolVariants {
        return SymbolVariants(flags: [], shape: .rectangle)
    }
    
    public static var fill: SymbolVariants {
        return SymbolVariants(flags: [.unknown0], shape: nil)
    }
    
    public static var background: SymbolVariants {
        return SymbolVariants(flags: [.unknown2], shape: nil)
    }
    
    public static var slash: SymbolVariants {
        return SymbolVariants(flags: [.unknown1], shape: nil)
    }
    
    public var circle: SymbolVariants {
        return SymbolVariants(flags: self.flags, shape: .circle)
    }
    
    public var square: SymbolVariants {
        return SymbolVariants(flags: self.flags, shape: .square)
    }
    
    public var rectangle: SymbolVariants {
        return SymbolVariants(flags: self.flags, shape: .rectangle)
    }
    
    public var fill: SymbolVariants {
        return SymbolVariants(flags: self.flags.union(.unknown0), shape: self.shape)
    }
    
    public var slash: SymbolVariants {
        return SymbolVariants(flags: self.flags.union(.unknown1), shape: self.shape)
    }
    
    public func contains(_ other: SymbolVariants) -> Bool {
        let w8 = other.flags
        let w9_1 = other.shape
        let w10 = self.flags
        let w11_1 = self.shape
        let w12 = true
        
        let w11_2: Bool
        if let w11_1 {
            w11_2 = (w11_1 == w9_1)
        } else {
            w11_2 = false
        }
        
        let w9_2: Bool
        if w9_1 == nil {
            w9_2 = w12
        } else {
            w9_2 = w11_2
        }
        
        if (w8.rawValue & ~w10.rawValue) != 0 {
            return false
        } else {
            return w9_2
        }
    }
    
    mutating func formUnion(_ other: SymbolVariants) {
        self.flags.formUnion(other.flags)
        
        if let shape = other.shape {
            self.shape = shape
        }
    }
}

extension SymbolVariants {
    enum Shape : Hashable {
        case circle
        case square
        case rectangle
        
        func path(in: CGRect, cornerRadius: Float?) -> Path {
            assertUnimplemented()
        }
    }
    
    fileprivate struct Flags : OptionSet, Hashable {
        static var unknown0: SymbolVariants.Flags {
            return SymbolVariants.Flags(rawValue: 1 << 0)
        }
        
        static var unknown1: SymbolVariants.Flags {
            return SymbolVariants.Flags(rawValue: 1 << 1)
        }
        
        static var unknown2: SymbolVariants.Flags {
            return SymbolVariants.Flags(rawValue: 1 << 2)
        }
        
        private(set) var rawValue: UInt8
    }
}

extension View {
    public func symbolVariant(_ variant: SymbolVariants) -> some View {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    public var symbolVariants: SymbolVariants {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
}
