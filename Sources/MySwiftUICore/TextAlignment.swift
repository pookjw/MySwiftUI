@frozen public enum TextAlignment : Hashable, CaseIterable {
    case leading
    case center
    case trailing
    
    public static func == (a: TextAlignment, b: TextAlignment) -> Bool {
        assertUnimplemented()
    }
    
    @available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
    public typealias AllCases = [TextAlignment]
    
    nonisolated public static var allCases: [TextAlignment] {
        assertUnimplemented()
    }
    
    public func hash(into hasher: inout Hasher) {
        assertUnimplemented()
    }
    
    public var hashValue: Int {
        assertUnimplemented()
    }
}

extension TextAlignment : Sendable {}
extension TextAlignment : BitwiseCopyable {}
