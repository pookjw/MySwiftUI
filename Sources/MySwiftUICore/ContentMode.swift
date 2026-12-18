@frozen public enum ContentMode : Hashable, CaseIterable {
    case fit
    case fill
}

extension ContentMode : Sendable {}
extension ContentMode : BitwiseCopyable {}
