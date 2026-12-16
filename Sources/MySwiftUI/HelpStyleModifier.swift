internal import MySwiftUICore

struct HelpStyleModifier<Style> : StyleModifier {
    @safe nonisolated(unsafe) var style: Style
    
    nonisolated init(style: Style) {
        self.style = style
    }
    
    func styleBody(configuration: HelpStyleConfiguration) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}

struct HelpStyleConfiguration {
    // TODO
}
