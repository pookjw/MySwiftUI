// 10D838C6E672964CE3DB0EADFD20CA25
internal import CoreGraphics
internal import CoreUI

public struct SymbolVariants : Hashable, Sendable {
    private var flags: SymbolVariants.Flags
    private(set) var shape: SymbolVariants.Shape?
    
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
    
    var background: SymbolVariants {
        return SymbolVariants(flags: self.flags.union(.unknown2), shape: self.shape)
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
    
    @inline(always) // 원래 없음
    mutating func subtract(_ other: SymbolVariants) {
        if self.flags.contains(other.flags) {
            self.shape = other.shape
        }
        
        self.flags.subtract(other.flags)
    }
    
    func shapeVariantName(name: String) -> String? {
        switch self.shape {
        case .circle:
            return "\(name).circle"
        case .square:
            return "\(name).square"
        case .rectangle:
            return "\(name).rectangle"
        case nil:
            return nil
        }
    }
    
    @inline(always) // 원래 없음
    var cuiShape: CUIShape {
        let shape = self.shape ?? .square
        
        switch shape {
        case .circle:
            return .unknown1
        case .square:
            return .unknown0
        case .rectangle:
            return .unknown0
        }
    }
}

extension SymbolVariants {
    package enum Shape : Hashable {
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
            return self[SymbolVariantsKey.self]
        }
        set {
            self[SymbolVariantsKey.self] = newValue
        }
    }
    
    @inline(always) // 원래 없음
    var symbolsGrowToFitBackground: Bool {
        get {
            return self[SymbolsGrowToFitBackgroundKey.self]
        }
        set {
            self[SymbolsGrowToFitBackgroundKey.self] = newValue
        }
    }
    
    var symbolBackgroundCornerRadius: CGFloat? {
        get {
            return self[SymbolBackgroundCornerRadiusKey.self]
        }
        set {
            self[SymbolBackgroundCornerRadiusKey.self] = newValue
        }
    }
}

fileprivate struct SymbolVariantsKey : EnvironmentKey {
    static var defaultValue: SymbolVariants {
        return .none
    }
}

fileprivate struct SymbolsGrowToFitBackgroundKey : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}

fileprivate struct SymbolBackgroundCornerRadiusKey : EnvironmentKey {
    static var defaultValue: CGFloat? {
        return nil
    }
}
