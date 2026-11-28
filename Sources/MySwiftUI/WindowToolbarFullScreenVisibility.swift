public import MySwiftUICore

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension View {
    nonisolated public func windowToolbarFullScreenVisibility(_ visibility: WindowToolbarFullScreenVisibility) -> some View {
        assertUnimplemented()
    }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct WindowToolbarFullScreenVisibility : Sendable {
    private(set) var role: WindowToolbarFullScreenVisibility.Role
    
    public static let automatic = WindowToolbarFullScreenVisibility(role: .automatic)
    
    @available(iOS, unavailable)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    @available(visionOS, unavailable)
    public static let visible = WindowToolbarFullScreenVisibility(role: .visible)
    
    public static let always: WindowToolbarFullScreenVisibility = {
        assertUnimplemented()
    }()
    
    @available(iOS, unavailable)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    @available(visionOS, unavailable)
    public static let onHover = WindowToolbarFullScreenVisibility(role: .onHover)
}

@_spi(Internal) extension WindowToolbarFullScreenVisibility : Equatable {}

extension WindowToolbarFullScreenVisibility {
    enum Role : Hashable {
        case automatic
        case visible
        case onHover
    }
}
