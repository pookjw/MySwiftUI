// E4F8DC7FC027B5DEBED25AF2F78DD489
@_spi(Internal) internal import MySwiftUICore
internal import UIKit
private import MRUIKit

@MainActor
class OrnamentBridge<Content : View> {
    weak var hostingController: UIHostingController<Content>? = nil {
        didSet {
            updateSceneOrnamentFrameMonitor()
        }
    }
    
    fileprivate var ornamentsSeed: VersionSeed = .empty // 0x120
    private var ornaments: [Namespace.ID: OrnamentBridge<Content>.PresentationState] = .init() // 0x8a0
    fileprivate var sceneOrnamentFrameMonitor: SceneOrnamentFrameMonitor? = nil // 0x128
    fileprivate var shouldMonitorAllSceneOrnaments: Bool = false // 0x130
    
    init() {
    }
    
    final func addPreferences(to viewGraph: ViewGraph) {
        viewGraph.addPreference(OrnamentPresentation.Key.self)
    }
    
    final func didMoveToWindow() {
        updateSceneOrnamentFrameMonitor()
    }
    
    fileprivate var ornamentsItem: MRUIOrnamentsItem {
        assertUnimplemented()
    }
    
    fileprivate final func updateOrnament(for state: OrnamentBridge<Content>.PresentationState) {
        assertUnimplemented()
    }
    
    fileprivate final func updateState(_ state: inout OrnamentBridge<Content>.PresentationState, for presentation: OrnamentPresentation) {
        assertUnimplemented()
    }
    
    fileprivate final func updateVisibility(state: OrnamentBridge<Content>.PresentationState, newPresentation: OrnamentPresentation) -> Bool {
        assertUnimplemented()
    }
    
    fileprivate final func updateSceneOrnamentFrameMonitor() {
        let platterOrnamentManager: AnyObject?
        if
            shouldMonitorAllSceneOrnaments,
            let window = hostingController!.host.window,
            let windowScene = window.windowScene
        {
           // <+160>
            platterOrnamentManager = windowScene._mrui_platterOrnamentManager
        } else {
            // <+200>
            platterOrnamentManager = nil
        }
        
        // <+204>
        // platterOrnamentManager -> sp + 0x8
        if let sceneOrnamentFrameMonitor, sceneOrnamentFrameMonitor.ornamentManager != nil {
            // <+224>
            assertUnimplemented()
        } else {
            guard platterOrnamentManager != nil else {
                return
            }
            
            // <+328>
            assertUnimplemented()
        }
    }
    
    final func preferencesDidChange(_ preferences: PreferenceValues) {
        /*
         self -> x20 -> x24
         preferences -> x0 -> x20
         */
        // <+944>
        // x27
        let presentation = preferences[OrnamentPresentation.Key.self]
        // x22
        let oldSeed = self.ornamentsSeed
        // x26
        let newSeed = presentation.seed
        
        guard !oldSeed.matches(newSeed) else {
            return
        }
        
        // <+1108>
        assertUnimplemented()
    }
    
    // TODO
}

extension OrnamentBridge {
    struct PresentationState {
        private var presentation: OrnamentPresentation
//        private var ornament: SwiftUIOrnament<AnyView>
    }
}

fileprivate final class SceneOrnamentFrameMonitor {
    weak var ornamentManager: MRUIPlatterOrnamentManager?
    var onFramesMayHaveChanged: (() -> Void)?
    var observations: [ObjectIdentifier: [NSKeyValueObservation]]
    
    init(ornamentManager: MRUIPlatterOrnamentManager, onFramesMayHaveChanged: @escaping () -> Void) {
        self.ornamentManager = ornamentManager
        self.onFramesMayHaveChanged = onFramesMayHaveChanged
        self.observations = [:]
        
        for ornament in ornamentManager._ornaments(includingInternalOrnaments: true) {
            self.observe(ornament: ornament)
        }
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(ornamentAdded(_:)),
            name: ._MRUIPlatterOrnamentManagerDidAddOrnament,
            object: ornamentManager
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(ornamentRemoved(_:)),
            name: ._MRUIPlatterOrnamentManagerDidRemoveOrnament,
            object: ornamentManager
        )
    }
    
    deinit {
        assertUnimplemented()
    }
    
    func observe(ornament: MRUIPlatterOrnament) {
        assertUnimplemented()
    }
    
    @objc func ornamentAdded(_: Notification) {
        assertUnimplemented()
    }
    
    @objc func ornamentRemoved(_: Notification) {
        assertUnimplemented()
    }
}

enum OrnamentPosition {
    case fixed(sceneAnchor: UnitPoint, offset: CGSize)
    case computed(attachmentAnchor: OrnamentAttachmentAnchor.Storage, contentAlignment: Alignment3D, layoutDirection: LayoutDirection)
}

struct OrnamentPresentation {
    private var content: AnyView
    private var viewID: Namespace.ID
    private var isVisible: Bool
    private var position: OrnamentPosition
    private var zOffset: CGFloat?
    private var isInternal: Bool
    private var environment: EnvironmentValues
    private var onDismiss: () -> Void
    private var transaction: Transaction?
    private var usesRemoteVisibility: Bool
    
    // TODO
}

extension OrnamentPresentation {
    struct Key : HostPreferenceKey {
        static let defaultValue: [Namespace.ID: OrnamentPresentation] = [:]
        
        static func reduce(value: inout [Namespace.ID: OrnamentPresentation], nextValue: () -> [Namespace.ID: OrnamentPresentation]) {
            assertUnimplemented()
        }
        
        static var _isReadableByHost: Bool {
            assertUnimplemented()
        }
        
        static var _includesRemovedValues: Bool {
            assertUnimplemented()
        }
    }
}
