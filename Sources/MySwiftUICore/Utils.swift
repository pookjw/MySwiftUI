func areEqual<T : Equatable>(_ lhs: T, _ rhs: Any) -> Bool {
    guard let casted = rhs as? T else {
        return false
    }
    
    return lhs == casted
}
