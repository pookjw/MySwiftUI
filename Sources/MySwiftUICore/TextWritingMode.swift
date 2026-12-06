// 82074A2E22E8635055FCB3A2D5E40280

extension Text {
    struct WritingMode : Hashable, ProtobufEnum {
        static var horizontalTopToBottom: Text.WritingMode {
            return Text.WritingMode(storage: .horizontalTopToBottom)
        }
        
        static var verticalRightToLeft: Text.WritingMode {
            return Text.WritingMode(storage: .verticalRightToLeft)
        }
        
        private var storage: Text.WritingMode.Storage
        
        var protobufValue: UInt {
            assertUnimplemented()
        }
        
        init?(protobufValue: UInt) {
            assertUnimplemented()
        }
        
        @inline(always) // 원래 없음
        fileprivate init(storage: Text.WritingMode.Storage) {
            self.storage = storage
        }
    }
}

extension Text.WritingMode {
    enum Storage : Hashable {
        case horizontalTopToBottom
        case verticalRightToLeft
    }
}

extension EnvironmentValues {
    var writingMode: Text.WritingMode {
        get {
            return self[WritingModeKey.self]
        }
        set {
            self[WritingModeKey.self] = newValue
        }
    }
}

fileprivate struct WritingModeKey : EnvironmentKey {
    static var defaultValue: Text.WritingMode {
        return .horizontalTopToBottom
    }
}
