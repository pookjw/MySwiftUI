@propertyWrapper
struct EquatableOptionalObject<T : AnyObject> : Equatable {
    static func == (lhs: EquatableOptionalObject<T>, rhs: EquatableOptionalObject<T>) -> Bool {
        return lhs.wrappedValue === rhs.wrappedValue
    }
    
    var wrappedValue: T?
    
    init(wrappedValue: T?) {
        self.wrappedValue = wrappedValue
    }
}

extension EquatableOptionalObject : @unchecked Sendable {}
