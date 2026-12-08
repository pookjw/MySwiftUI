// 32CC33FA2019BEDFCE31FB4066945274

extension EnvironmentValues {
    public var lineLimit: Int? {
        get {
            return self[EnvironmentValues.LineLimitKey.self]
        }
        set {
            self[EnvironmentValues.LineLimitKey.self] = newValue
        }
    }
    
    var lowerLineLimit: Int? {
        get {
            return self[EnvironmentValues.LowerLineLimitKey.self]
        }
        set {
            self[EnvironmentValues.LowerLineLimitKey.self] = newValue
        }
    }
    
    fileprivate struct LowerLineLimitKey : EnvironmentKey {
        static var defaultValue: Int? {
            return nil
        }
    }
    
    fileprivate struct LineLimitKey : EnvironmentKey {
        static var defaultValue: Int? {
            return nil
        }
    }
}
