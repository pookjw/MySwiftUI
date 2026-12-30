// 8433FC349A42D7F59B64CD7FA08D81A9

struct BitVector : MutableCollection, RandomAccessCollection {
    private var kind: BitVector.Kind // 0x0
    private var vector: BitVector64 // 0x8
    private var array: [BitVector64] // 0x10
    private(set) var endIndex: Int // 0x18
    
    init(count: Int) {
        self.vector = BitVector64()
        
        if count > 64 {
            self.kind = .array
            self.array = Array(repeating: BitVector64(), count: (count + 63) >> 6)
        } else {
            self.kind = .inline
            self.array = []
        }
        
        self.endIndex = count
    }
    
    var startIndex: Int {
        return 0
    }
    
    subscript(position: Int) -> Bool {
        get {
            switch self.kind {
            case .inline:
                return self.vector[position]
            case .array:
                return self.array[position >> 6][position & 63]
            }
        }
        set {
            switch self.kind {
            case .inline:
                self.vector[position] = newValue
            case .array:
                self.array[position >> 6][position & 63] = newValue
            }
        }
    }
}

extension BitVector {
    fileprivate enum Kind {
        case inline
        case array
    }
}

@_spi(Internal) public struct BitVector64 : OptionSet {
    public var rawValue: UInt64
    
    public init() {
        self.rawValue = 0
    }
    
    public init(rawValue: UInt64) {
        self.rawValue = rawValue
    }
    
    subscript(bit: Int) -> Bool {
        get {
            assert(bit >= 0)
            let bit = UInt64(bit)
            var x9 = (1 &<< bit)
            x9 = (bit < 0x40) ? x9 : 0
            return (rawValue & x9) != 0
        }
        mutating set {
            assert(bit >= 0)
            let bit = UInt64(bit)
            
            let x8: UInt64
            if bit < 0x40 {
                x8 = (1 &<< bit)
            } else {
                x8 = 0
            }
            
            if newValue {
                self.rawValue = rawValue | x8
            } else {
                self.rawValue = rawValue & ~x8
            }
        }
    }
}
