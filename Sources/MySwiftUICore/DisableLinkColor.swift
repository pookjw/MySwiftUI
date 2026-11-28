// 7AFAB46D18FA6D189589CFA78D8B2B2E

extension EnvironmentValues {
    var disableLinkColor: Bool {
        get {
            return self[EnvironmentValues.DisableLinkColorKey.self]
        }
        set {
            self[EnvironmentValues.DisableLinkColorKey.self] = newValue
        }
    }
    
    fileprivate struct DisableLinkColorKey : EnvironmentKey {
        static var defaultValue: Bool {
            return false
        }
    }
}
