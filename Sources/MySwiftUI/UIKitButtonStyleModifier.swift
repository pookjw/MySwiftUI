internal import MySwiftUICore

struct UIKitButtonStyleModifier<Style> : StyleModifier {
    @safe nonisolated(unsafe) var style: Style
    
    nonisolated init(style: Style) {
        self.style = style
    }
    
    func styleBody(configuration: UIKitButtonConfiguration) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

struct UIKitButtonConfiguration {
    // TODO
}

extension UIKitButtonConfiguration {
    struct Label : View, ViewAlias {
    }
}
