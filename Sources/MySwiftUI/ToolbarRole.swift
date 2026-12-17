// E1AB356368AEADE0EB947F068159CCF0
@_spi(Internal) public import MySwiftUICore

@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
public struct ToolbarRole : Sendable {
    private(set) var role: ToolbarRole.Role
    
    public static var automatic: ToolbarRole {
        return ToolbarRole(role: .navigationStack)
    }
    
    @available(macOS, unavailable)
    public static var navigationStack: ToolbarRole {
        return ToolbarRole(role: .navigationStack)
    }
    
    @available(macOS, unavailable)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    public static var browser: ToolbarRole {
        return ToolbarRole(role: .browser)
    }
    
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    public static var editor: ToolbarRole {
        return ToolbarRole(role: .editor)
    }
}

extension ToolbarRole {
    enum Role : Hashable {
        case navigationStack
        case browser
        case editor
    }
}

extension View {
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    nonisolated public func toolbarRole(_ role: ToolbarRole) -> some View {
        assertUnimplemented()
    }
}

struct ToolbarRoleKey : HostPreferenceKey {
    static var defaultValue: ToolbarRole.Role? {
        return nil
    }
    
    static func reduce(value: inout ToolbarRole.Role?, nextValue: () -> ToolbarRole.Role?) {
        assertUnimplemented()
    }
    
    static var _isReadableByHost: Bool {
        assertUnimplemented()
    }
    
    static var _includesRemovedValues: Bool {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    @inline(always)
    var toolbarRole: ToolbarRole.Role? {
        get {
            return self[EnvironmentValues.DefaultToolbarRoleKey.self]
        }
        set {
            self[EnvironmentValues.DefaultToolbarRoleKey.self] = newValue
        }
    }
    
    fileprivate struct DefaultToolbarRoleKey : EnvironmentKey {
        static var defaultValue: ToolbarRole.Role? {
            return nil
        }
    }
}
