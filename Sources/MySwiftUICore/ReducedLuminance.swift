// 0F38C9BE5EB47FD38EBFADF6C616C18D

@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 8.0, *)
extension EnvironmentValues {
    public var isLuminanceReduced: Bool {
        get {
            return self[ReducedLuminanceKey.self]
        }
        set {
            return self[ReducedLuminanceKey.self] = newValue
        }
    }
}

fileprivate struct ReducedLuminanceKey : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}
