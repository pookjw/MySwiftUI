// EB037BD7690CB8A700384AACA7B075E4

extension EnvironmentValues {
    public var tintColor: Color? {
        get {
            if let tint = self[TintKey.self] {
                return tint.fallbackColor(in: self, level: 0)
            } else {
                return nil
            }
        }
        set {
            if let newValue {
                self[TintKey.self] = AnyShapeStyle(newValue)
            } else {
                self[TintKey.self] = nil
            }
        }
    }
    
    package var effectiveTintColor: Color? {
        get {
            if
                let tintColor = self[TintKey.self],
                let color = tintColor.fallbackColor(in: self, level: 0)
            {
                return color
            }
            
            return self.accentColor
        }
    }
}

fileprivate struct TintKey : EnvironmentKey {
    static var defaultValue: AnyShapeStyle? {
        return nil
    }
}

extension ShapeStyle {
    func fallbackColor(in environmentValues: EnvironmentValues, level: Int) -> Color? {
        assertUnimplemented()
    }
}
