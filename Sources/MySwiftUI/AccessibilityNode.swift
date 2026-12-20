// EE68159C4F54001FA5A3813EBA5DD945
@_spi(Internal) internal import MySwiftUICore
internal import AttributeGraph
internal import CoreGraphics
internal import Spatial

struct AccessibilityNodeList {
    private var nodes: [AccessibilityNode] = []
    private(set) var version: DisplayList.Version
    
    init(nodes: [AccessibilityNode], version: DisplayList.Version) {
        self.nodes = nodes
        self.version = version
    }
}

final class AccessibilityNode {
    var platformElementPropertiesDirty: Bool
    
    init() {
        assertUnimplemented()
    }
    
    deinit {
        assertUnimplemented()
    }
    
    // TODO
}

extension _GraphInputs {
    @inline(always) // 원래 없음
    var accessibilityCapturesViewResponders: Bool {
        get {
            return self[AccessibilityCapturesViewResponders.self]
        }
        set {
            self[AccessibilityCapturesViewResponders.self] = newValue
        }
    }
}

fileprivate struct AccessibilityCapturesViewResponders : ViewInputBoolFlag {
}

struct AccessibilityNodesKey : PreferenceKey {
    @safe nonisolated(unsafe) static let defaultValue = AccessibilityNodeList(nodes: [], version: DisplayList.Version())
    
    static func reduce(value: inout AccessibilityNodeList, nextValue: () -> AccessibilityNodeList) {
        assertUnimplemented()
    }
}

struct AccessibilityViewResponderUpdater {
    @OptionalAttribute private var viewResponders: [ViewResponder]?
    @OptionalAttribute private var kind: ContentShapeKinds?
    private let token: AccessibilityAttachmentToken?
    private var idHash: Int
    private var attachment: WeakAttribute<AccessibilityGeometryStorage.Responders>?
    private var subgraph: Subgraph
    
    init(
        viewResponders: OptionalAttribute<[ViewResponder]>,
        kind: OptionalAttribute<ContentShapeKinds>,
        token: AccessibilityAttachmentToken?,
        idHash: Int,
        attachment: WeakAttribute<AccessibilityGeometryStorage.Responders>?,
        subgraph: Subgraph
    ) {
        self._viewResponders = viewResponders
        self._kind = kind
        self.token = token
        self.idHash = idHash
        self.attachment = attachment
        self.subgraph = subgraph
    }
    
    func updateAccessibilityNodes(list: inout AccessibilityNodeList, listChanged: Bool, source: AnyAttribute) {
        assertUnimplemented()
    }
}

final class AccessibilityGeometryStorage {
    // TODO
    
    var frame: CGRect? {
        assertUnimplemented()
    }
    
    var size3D: Size3D? {
        assertUnimplemented()
    }
    
    var viewSpaceTransform: AffineTransform3D? {
        assertUnimplemented()
    }
}

extension AccessibilityGeometryStorage {
    struct Responders {
        private var responders: [ViewResponder]
        private var seed: UInt32
    }
    
    struct Size {
        private var transform: ViewTransform
        private var size: CGSize
        private var seed: UInt32
    }
}

struct AccessibilityGeometryUpdater {
    @Attribute private var size: ViewSize
    @Attribute private var position: CGPoint
    @Attribute private var transform: ViewTransform
    @OptionalAttribute private var kind: ContentShapeKinds?
    private let token: AccessibilityAttachmentToken?
    private var id: UniqueID
    private var attachment: WeakAttribute<AccessibilityGeometryStorage.Size>?
    private var subgraph: Subgraph
    
    init(
        size: Attribute<ViewSize>,
        position: Attribute<CGPoint>,
        transform: Attribute<ViewTransform>,
        kind: OptionalAttribute<ContentShapeKinds>,
        token: AccessibilityAttachmentToken?,
        id: UniqueID,
        attachment: WeakAttribute<AccessibilityGeometryStorage.Size>?,
        subgraph: Subgraph
    ) {
        self._size = size
        self._position = position
        self._transform = transform
        self._kind = kind
        self.token = token
        self.id = id
        self.attachment = attachment
        self.subgraph = subgraph
    }
    
    func updateAccessibilityNodes(list: inout AccessibilityNodeList, listChanged: Bool, source: AnyAttribute) {
        assertUnimplemented()
    }
}

extension AccessibilityNodeList : Equatable {
    static func == (lhs: AccessibilityNodeList, rhs: AccessibilityNodeList) -> Bool {
        assertUnimplemented()
    }
}

extension AccessibilityGeometryStorage : CustomStringConvertible {
    var description: String {
        assertUnimplemented()
    }
}
