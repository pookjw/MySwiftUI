// 062C14327F4C9197D92807A7F4DF7F3B
internal import UIKit
internal import _UIKitPrivate
@_spi(Internal) internal import MySwiftUICore

class UIKitGestureRecognizer : UIGestureRecognizer, EventBindingSource, _UIScrollEventRespondable, _UITransformEventRespondable {
    private static var nextTouchSerialID: UInt32 = 0
    weak var eventBridge: EventBindingBridge? = nil {
        didSet {
            didAttach(to: eventBridge)
        }
    }
    
    final let twoHandedInteractionRelationshipGesture = UIKitRelationshipGestureRecognizer()
    private var inFlightTouchSerialIDs: [ObjectIdentifier : UInt32] = [:]
    private var initialScale: CGFloat = 1.0
    private var initialAngle: Angle = .zero
    private var scrollConverter = ScrollEventConverter()
    private var gestureCategory = GestureCategory(rawValue: 0)
    
    func attach(to bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    func `as`<T>(_ type: T.Type) -> T? {
        assertUnimplemented()
    }
    
    func didBind(to binding: EventBinding, id: EventID, in bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    func didUpdate(phase: GesturePhase<Void>, in bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    func didUpdate(gestureCategory: GestureCategory, in bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    fileprivate func serialIDForTouch(_ touch: UITouch) -> EventID {
        assertUnimplemented()
    }
    
    fileprivate func updateTwoHandedInteraction() {
        assertUnimplemented()
    }
    
    func _scrollingChanged(with event: UIScrollEvent) {
        assertUnimplemented()
    }
    
    func _transformChanged(with event: UITransformEvent) {
        assertUnimplemented()
    }
    
    func didAttach(to bridge: EventBindingBridge?) {
        // noop
    }
    
    func eventBindingSourceDidUpdate(gestureCategory: GestureCategory, in bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    func eventBindingSourceDidUpdate(phase: GesturePhase<()>, in bridge: EventBindingBridge) {
        assertUnimplemented()
    }
    
    override init(target: Any?, action: Selector?) {
        assertUnimplemented()
    }
    
    required init?(coder: NSCoder) {
        assertUnimplemented()
    }
    
    override func reset() {
        assertUnimplemented()
    }
    
    override func canBePrevented(by preventingGestureRecognizer: UIGestureRecognizer) -> Bool {
        assertUnimplemented()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func pressesBegan(_ presses: Set<UIPress>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func pressesChanged(_ presses: Set<UIPress>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func pressesEnded(_ presses: Set<UIPress>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIEvent) {
        assertUnimplemented()
    }
    
    init() {
        super.init(target: nil, action: nil)
        
        allowedPressTypes = [
            NSNumber(integerLiteral: UIPress.PressType.upArrow.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.downArrow.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.leftArrow.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.rightArrow.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.select.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.menu.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.playPause.rawValue),
            NSNumber(integerLiteral: UIPress.PressType.back.rawValue)
        ]
        delaysTouchesEnded = false
    }
}
