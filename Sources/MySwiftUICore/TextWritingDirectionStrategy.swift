// 723A1655B91CD5235F53DF738384EB0B

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text {
    public struct WritingDirectionStrategy : Hashable, Sendable {
        private(set) var storage: Text.WritingDirectionStrategy.Storage?
        
        public static let layoutBased = Text.WritingDirectionStrategy(storage: .layoutBased)
        public static let contentBased = Text.WritingDirectionStrategy(storage: .contentBased)
        public static let `default` = Text.WritingDirectionStrategy(storage: nil)
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text.WritingDirectionStrategy {
    enum Storage : Hashable, Sendable {
        case layoutBased
        case contentBased
    }
}

extension EnvironmentValues {
    var textWritingDirection: Text.WritingDirectionStrategy {
        get {
            return self[EnvironmentValues.__Key_textWritingDirection.self]
        }
        set {
            self[EnvironmentValues.__Key_textWritingDirection.self] = newValue
        }
    }
    
    // TODO: Entry Macro
    fileprivate struct __Key_textWritingDirection : EnvironmentKey {
        static var defaultValue: Text.WritingDirectionStrategy {
            return .default
        }
    }
}
