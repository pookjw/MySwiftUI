// 6237733B8EBAC19656F21E79CFCF2D67
internal import Foundation

extension EnvironmentValues {
    var resolvableStringReferenceDate: Date? {
        get {
            return self[EnvironmentValues.ResolvableStringReferenceDateKey.self]
        }
        set {
            self[EnvironmentValues.ResolvableStringReferenceDateKey.self] = newValue
        }
    }
    
    var stringResolutionDate: Date? {
        get {
            guard let date = unsafe self[EnvironmentValues.StringResolutionDate.self] else {
                return nil
            }
            
            switch unsafe date {
            case .lazy(let date):
                return unsafe Date(date)
            case .eager(let date):
                return date
            }
        }
        set {
            if let newValue {
                unsafe self[EnvironmentValues.StringResolutionDate.self] = .eager(newValue)
            } else {
                unsafe self[EnvironmentValues.StringResolutionDate.self] = nil
            }
        }
    }
    
    fileprivate struct ResolvableStringReferenceDateKey : EnvironmentKey {
        @safe static nonisolated(unsafe) var defaultValue: Date? = nil
    }
    
    @safe fileprivate struct StringResolutionDate : @unsafe EnvironmentKey {
        @safe static nonisolated(unsafe) let defaultValue: EnvironmentValues.StringResolutionDate.ResolvableDate? = nil
    }
}

extension EnvironmentValues.StringResolutionDate {
    @unsafe enum ResolvableDate {
        case lazy(StableDate)
        case eager(Date)
    }
}

extension EnvironmentValues {
    mutating func setLazyStringResolutionDate(_ date: StableDate) {
        unsafe self[EnvironmentValues.StringResolutionDate.self] = .lazy(date)
    }
}

@unsafe struct StableDate {
    fileprivate let pointer: UnsafeMutablePointer<Date?>
    fileprivate let time: Time
}

extension Date {
    init?(ifResolved date: StableDate) {
        if let date = unsafe date.pointer.pointee {
            self = date
        } else {
            return nil
        }
    }
    
    init(_ date: StableDate) {
        if let date = unsafe date.pointer.pointee {
            self = date
        } else {
            self = .now
            unsafe date.pointer.pointee = self
        }
    }
}

func withStableDate<T>(for time: Time, block: (StableDate) -> T) -> T {
    var date: Date? = nil
    
    return withUnsafeMutablePointer(to: &date) { pointer in
        let stableDate = unsafe StableDate(pointer: pointer, time: time)
        return unsafe block(stableDate)
    }
}
