public import MySwiftUICore

public struct AccessibilityChildBehavior {
    private var modifier: any AnyResolvableAccessibilityViewModifier
    
    public static var ignore: Self {
        assertUnimplemented()
    }
    
    public static var contain: Self {
        assertUnimplemented()
    }
    
    public static var combine: Self {
        assertUnimplemented()
    }
}

extension AccessibilityChildBehavior {
    struct Host : Hashable {
        func initialAttachment(for nodes: [AccessibilityNode]) -> AccessibilityAttachment {
            assertUnimplemented()
        }
    }
}

extension AccessibilityChildBehavior : Hashable {
    public static func == (lhs: AccessibilityChildBehavior, rhs: AccessibilityChildBehavior) -> Bool {
        assertUnimplemented()
    }
    
    public func hash(into hasher: inout Hasher) {
        assertUnimplemented()
    }
}

extension View {
    nonisolated public func accessibilityElement(children: AccessibilityChildBehavior = .ignore) -> some View {
        __MSUI_UnimplementedView<Self>()
    }
}
