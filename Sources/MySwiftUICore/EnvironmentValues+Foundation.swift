public import Foundation

extension EnvironmentValues {
    public var locale: Locale {
        get {
            return self[LocaleKey.self]
        }
        set {
            self[LocaleKey.self] = newValue
        }
        _modify {
            yield &self[LocaleKey.self]
        }
    }
    
    public var calendar: Calendar {
        get {
            return self[CalendarKey.self]
        }
        set {
            self[CalendarKey.self] = newValue
        }
        _modify {
            yield &self[CalendarKey.self]
        }
    }
    
    public var timeZone: TimeZone {
        get {
            return self[TimeZoneKey.self]
        }
        set {
            self[TimeZoneKey.self] = newValue
        }
        _modify {
            yield &self[TimeZoneKey.self]
        }
    }
    
    package var isLowPowerModeEnabled: Bool {
        get {
            return self[IsLowPowerModeEnabledKey.self]
        }
        set {
            self[IsLowPowerModeEnabledKey.self] = newValue
        }
    }
}

fileprivate struct LocaleKey : EnvironmentKey {
    static let defaultValue = Locale(identifier: "")
}

fileprivate struct CalendarKey : EnvironmentKey {
    static let defaultValue = Calendar.autoupdatingCurrent
}

fileprivate struct TimeZoneKey : EnvironmentKey {
    static let defaultValue = TimeZone.autoupdatingCurrent
}

fileprivate struct IsLowPowerModeEnabledKey : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}
