@frozen public enum TextAlignment : Hashable, CaseIterable {
    case leading
    case center
    case trailing
    
    nonisolated public static var allCases: [TextAlignment] {
        return [.leading, .center, .trailing]
    }
}

extension TextAlignment : Sendable {}
extension TextAlignment : BitwiseCopyable {}
