@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
public struct MaterialActiveAppearance : Sendable, Equatable {
    public static let automatic: MaterialActiveAppearance = {
        assertUnimplemented()
    }()

    public static let active: MaterialActiveAppearance = {
        assertUnimplemented()
    }()

    @available(iOS, unavailable)
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    @available(visionOS, unavailable)
    public static let inactive: MaterialActiveAppearance = {
        assertUnimplemented()
    }()

    public static let matchWindow: MaterialActiveAppearance = {
        assertUnimplemented()
    }()
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension EnvironmentValues {
    public var materialActiveAppearance: MaterialActiveAppearance {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension View {
    nonisolated public func materialActiveAppearance(_ appearance: MaterialActiveAppearance) -> some View {
        return __MSUI_UnimplementedView<Self>()
    }
}
