// 22747AAF70EE5063D02F299CE90A18BE

struct PreferTextLayoutManagerInput : ViewInput {
    static var defaultValue: Bool {
        return false
    }
}

fileprivate struct PreferTextLayoutManagerInputModifier {
    // TODO
}

extension EnvironmentValues {
    var textSizing: Text.Sizing {
        get {
            return self[TextSizingKey.self]
        }
        set {
            self[TextSizingKey.self] = newValue
        }
    }
}

fileprivate struct TextSizingKey : EnvironmentKey {
    @safe static nonisolated(unsafe) let defaultValue = Text.Sizing.standard
}
