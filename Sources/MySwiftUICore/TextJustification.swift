// F89CCC57FFF9CABCAC4F565338DE677C

struct TextJustification : Hashable, Sendable, CodableByProxy {
    private(set) var storage: TextJustification.Storage
    
    static var none: TextJustification {
        return TextJustification(storage: .none)
    }
    
    static var full: TextJustification {
        return TextJustification(
            storage: .full(TextJustification.Full(allLines: false, flexible: false))
        )
    }
    
    static func full(allLines: Bool, flexible: Bool) -> TextJustification {
        return TextJustification(
            storage: .full(TextJustification.Full(allLines: allLines, flexible: flexible))
        )
    }
    
    static var stretched: TextJustification {
        return TextJustification(
            storage: .full(TextJustification.Full(allLines: true, flexible: true))
        )
    }
    
    static func stretched(_ flexible: Bool) -> TextJustification {
        if flexible {
            return TextJustification(
                storage: .full(TextJustification.Full(allLines: true, flexible: true))
            )
        } else {
            return TextJustification(
                storage: .full(TextJustification.Full(allLines: true, flexible: false))
            )
        }
    }
    
    var codingProxy: TextJustification.Storage {
        assertUnimplemented()
    }
    
    static func unwrap(codingProxy: TextJustification.Storage) -> TextJustification {
        assertUnimplemented()
    }
}

extension TextJustification {
    enum Storage : Hashable, Sendable, Codable {
        case none // 0x2
        case full(TextJustification.Full)
        
        init(from decoder: any Decoder) throws {
            assertUnimplemented()
        }
        
        func encode(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
    }
}

extension TextJustification {
    struct Full : Hashable, Sendable, Codable {
        private(set) var allLines: Bool
        private(set) var flexible: Bool
        
        @inline(always) // 원래 없음
        fileprivate init(allLines: Bool, flexible: Bool) {
            self.allLines = allLines
            self.flexible = flexible
        }
        
        init(from decoder: any Decoder) throws {
            assertUnimplemented()
        }
        
        func encode(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
    }
}

extension EnvironmentValues {
    var textJustification: TextJustification {
        get {
            return self[TextJustificationKey.self]
        }
        set {
            self[TextJustificationKey.self] = newValue
        }
    }
}

fileprivate struct TextJustificationKey : EnvironmentKey {
    static var defaultValue: TextJustification {
        return .none
    }
}
