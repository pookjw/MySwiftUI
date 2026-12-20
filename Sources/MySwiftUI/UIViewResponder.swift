// 224F277BFC3CFE3DE5EC209B46CB1BA4
@_spi(Internal) internal import MySwiftUICore
internal import UIKit
internal import Spatial
internal import _UIKitPrivate

var uiViewGestureContainerIMP: OpaquePointer {
    assertUnimplemented()
}

final class UIViewResponder : PlatformViewResponderBase<UIView, UIViewContentResponder> {
    override func isViewDescendant(hitView: UIView, of view: UIView) -> Bool {
        assertUnimplemented()
    }
    
    private weak var focusAccessibilityNode: AccessibilityNode? = nil
    var keyPressHandlers: [KeyPress.Handler] = []
    fileprivate lazy var _shouldUsePlatformViewAsParentContainer: Bool = {
        assertUnimplemented()
    }()
    
    var shouldUsePlatformViewAsParentContainer: Bool {
        assertUnimplemented()
    }
    
    var focusItem: FocusItem? {
        assertUnimplemented()
    }
    
    var wantsSwiftUIFocusItem: Bool {
        assertUnimplemented()
    }
    
    override var platformViewIsEnabled: Bool {
        guard let hostView else {
            return super.platformViewIsEnabled
        }
        
        return hostView.isUserInteractionEnabled
    }
    
    override init() {
        super.init()
    }
    
    override init(host: ViewGraphDelegate?) {
        super.init(host: host)
    }
    
    override func extendPrintTree(string: inout String) {
        assertUnimplemented()
    }
    
    override func alignmentRect(hostView: UIView) -> CGRect {
        assertUnimplemented()
    }
    
    override func containsGlobalPoints(_ points: [Point3D], cacheKey: UInt32?, options: ViewResponder.ContainsPointsOptions) -> ViewResponder.ContainsPointsResult {
        /*
         self -> x20
         points -> x0 -> x28
         cacheKey -> x1 -> x21
         options -> x2 -> x23
         return pointer -> x8 -> x27
         */
        // <+288>
        if UnifiedHitTestingFeature.isEnabled {
            return super.containsGlobalPoints(points, cacheKey: cacheKey, options: options)
        }
        
        assertUnimplemented()
    }
    
    override func platformViewHitTest(globalPoint: CGPoint, cacheKey: UInt32?) -> UIView? {
        assertUnimplemented()
    }
    
    override func platformViewHitTest(globalPoint: Point3D, cacheKey: UInt32?) -> UIView? {
        guard
            let hostView, // x19
            let window = hostView.window // x21
        else {
            return nil
        }
        
        let caPoint3D = CAPoint3D(globalPoint)
        let converted = hostView.convert(caPoint3D, from: window)
        
        // x20
        let event: UIEvent?
        if let host = self.host, let provider = host.as(CurrentEventProvider.self) {
            event = provider.currentEvent
        } else {
            event = nil
        }
        
        return hostView.hitTest(CGPoint(x: converted.x, y: converted.y), with: event)
    }
    
    // TODO
}

struct UIViewContentResponder : ContentResponder {
    weak var eventProvider: CurrentEventProvider?
    weak var platformView: UIView?
    
    func contains(points: UnsafeBufferPointer<Point3D>, size: CGSize) -> BitVector64 {
        assertUnimplemented()
    }
    
    func contentPath(size: CGSize) -> Path {
        assertUnimplemented()
    }
    
    func contentPath(size: CGSize, kind: ContentShapeKinds) -> Path {
        assertUnimplemented()
    }
}

extension ViewResponder {
    var parentGestureContainer: (UIResponder & _UIGestureRecognizerContainer)? {
        // self -> x20 -> x19
        // x19
        var _parent: ViewResponder? = self
        
        while true {
            if let parent = _parent?.parent {
                // <+96>
                // parent -> x22
                if let gestureContainer = parent.gestureContainer {
                    return unsafe unsafeBitCast(gestureContainer, to: (UIResponder & _UIGestureRecognizerContainer).self)
                } else {
                    // <+112>
                    if
                        let casted = parent as? UIViewResponder,
                        casted._shouldUsePlatformViewAsParentContainer,
                        let representedView = casted.representedView
                    {
                        return representedView
                    } else {
                        // <+44>
                        if GraphHost.isUpdating {
                            // <+424>
                            if let host {
                                return host.uiView
                            } else {
                                return nil
                            }
                        } else {
                            _parent = parent
                            continue
                        }
                    }
                }
            } else {
                // <+184>
                if
                    let host = _parent?.host,
                    let eventHost = host.as(EventGraphHost.self),
                    let responderNode = eventHost.responderNode
                {
                    // responderNode -> x20
                    // <+320>
                    if _parent === responderNode {
                        // <+340>
                        return self.host?.uiView
                    } else {
                        return nil
                    }
                } else {
                    return nil
                }
            }
        }
    }
}
