public import MySwiftUICore

@available(iOS 15.0, macOS 10.15, tvOS 13.0, watchOS 7.0, *)
public struct BorderedButtonStyle : PrimitiveButtonStyle {
    public init() {
        assertUnimplemented()
    }
    
    @available(iOS, unavailable)
    @available(macOS, unavailable)
    @available(tvOS, unavailable)
    @available(watchOS, introduced: 7.0, deprecated: 100000.0, message: "Use ``View/tint(_)`` instead.")
    @available(visionOS, unavailable)
    public init(tint: Color) {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public func makeBody(configuration: BorderedButtonStyle.Configuration) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

@available(*, unavailable)
extension BorderedButtonStyle : Sendable {
}

extension BorderedButtonStyle : ButtonStyleConvertible {
    package var buttonStyleRepresentation: some ButtonStyle {
        assertUnimplemented()
        return __MSUI_UnimplementedButtonStyle<Self>()
    }
}

package struct BorderedButtonStyle_Phone : ButtonStyle {
    package func makeBody(configuration: Configuration) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}
