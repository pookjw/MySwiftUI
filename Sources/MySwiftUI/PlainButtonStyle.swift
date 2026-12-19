public import MySwiftUICore

@available(iOS 13.0, macOS 10.15, tvOS 13.0, watchOS 6.0, *)
public struct PlainButtonStyle : PrimitiveButtonStyle {
    public init() {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public func makeBody(configuration: PlainButtonStyle.Configuration) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

@available(*, unavailable)
extension PlainButtonStyle : Sendable {
}

extension PlainButtonStyle : ButtonStyleConvertible {
    package var buttonStyleRepresentation: some ButtonStyle {
        __MSUI_UnimplementedButtonStyle<Self>()
    }
}
