// 32CC33FA2019BEDFCE31FB4066945274

extension View {
    @inlinable nonisolated public func lineLimit(_ number: Int?) -> some View {
        environment(\.lineLimit, number)
    }
    
    nonisolated public func lineLimit(_ limit: PartialRangeFrom<Int>) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func lineLimit(_ limit: PartialRangeThrough<Int>) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func lineLimit(_ limit: ClosedRange<Int>) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func lineLimit(_ limit: Int, reservesSpace: Bool) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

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
