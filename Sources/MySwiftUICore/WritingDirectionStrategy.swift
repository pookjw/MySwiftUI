// 723A1655B91CD5235F53DF738384EB0B

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text {
    public struct WritingDirectionStrategy : Hashable, Sendable {
        private var storage: Text.WritingDirectionStrategy.Storage?
        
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
