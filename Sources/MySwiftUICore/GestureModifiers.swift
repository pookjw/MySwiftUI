extension View {
    nonisolated public func gesture<T>(_ gesture: T, including mask: GestureMask = .all) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func highPriorityGesture<T>(_ gesture: T, including mask: GestureMask = .all) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func simultaneousGesture<T>(_ gesture: T, including mask: GestureMask = .all) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
    
    @_alwaysEmitIntoClient nonisolated public func gesture<T>(_ gesture: T, isEnabled: Bool) -> some View where T : Gesture {
        self.gesture(gesture, including: isEnabled ? .all : .subviews)
    }
    
    @_alwaysEmitIntoClient nonisolated public func highPriorityGesture<T>(_ gesture: T, isEnabled: Bool) -> some View where T : Gesture {
        highPriorityGesture(gesture, including: isEnabled ? .all : .subviews)
    }
    
    @_alwaysEmitIntoClient nonisolated public func simultaneousGesture<T>(_ gesture: T, isEnabled: Bool) -> some View where T : Gesture {
        simultaneousGesture(gesture, including: isEnabled ? .all : .subviews)
    }
    
    nonisolated public func gesture<T>(_ gesture: T, name: String, isEnabled: Bool = true) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func highPriorityGesture<T>(_ gesture: T, name: String, isEnabled: Bool = true) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
    
    nonisolated public func simultaneousGesture<T>(_ gesture: T, name: String, isEnabled: Bool = true) -> some View where T : Gesture {
        __MSUI_UnimplementedView<Self>()
    }
}
