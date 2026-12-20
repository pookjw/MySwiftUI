@_spi(Internal) public protocol EventBindingSource: AnyObject {
    func attach(to: EventBindingBridge)
    func `as`<T>(_ type: T.Type) -> T?
    func didBind(to: EventBinding, id: EventID, in: EventBindingBridge)
    func didUpdate(phase: GesturePhase<Void>, in: EventBindingBridge)
    func didUpdate(gestureCategory: GestureCategory, in: EventBindingBridge)
}

extension EventBindingSource {
    @_spi(Internal) public func `as`<T>(_ type: T.Type) -> T? {
        return nil
    }
    
    @_spi(Internal) public func didBind(to binding: EventBinding, id: EventID, in bridge: EventBindingBridge) {
    }
    
    @_spi(Internal) public func didUpdate(phase: GesturePhase<Void>, in bridge: EventBindingBridge) {
    }
    
    @_spi(Internal) public func didUpdate(gestureCategory: GestureCategory, in bridge: EventBindingBridge) {
    }
}
