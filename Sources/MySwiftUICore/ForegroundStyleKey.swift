// BEFE9363F68E039B4AB6422B8AA4535A

extension EnvironmentValues {
    var foregroundColor: Color? {
        get {
            guard let foregroundStyle else {
                return nil
            }
            
            return foregroundStyle.fallbackColor(in: self, level: 0)
        }
        set {
            if let newValue {
                if newValue == Color.foreground {
                    self.foregroundStyle = nil
                } else {
                    self.foregroundStyle = AnyShapeStyle(newValue)
                }
            } else {
                self.foregroundStyle = nil
            }
        }
    }
    
    var defaultForegroundColor: Color? {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    var foregroundStyle: AnyShapeStyle? {
        get {
            return self[ForegroundStyleKey.self]
        }
        set {
            self[ForegroundStyleKey.self] = newValue
        }
    }
    
    package var defaultForegroundStyle: AnyShapeStyle? {
        get {
            return self[DefaultForegroundStyleKey.self]
        }
        set {
            self[DefaultForegroundStyleKey.self] = newValue
        }
    }
    
    var currentForegroundStyle: AnyShapeStyle? {
        return self.foregroundStyle ?? self.defaultForegroundStyle
    }
}

fileprivate struct ForegroundStyleKey : EnvironmentKey {
    static var defaultValue: AnyShapeStyle? {
        return nil
    }
}

fileprivate struct DefaultForegroundStyleKey : EnvironmentKey {
    static var defaultValue: AnyShapeStyle? {
        return nil
    }
}

extension Color {
    static let foreground: Color = {
        assertUnimplemented()
    }()
}
