// ED8966F32E79CAE8636A59B86DBA4A31
internal import UIKit
@_spi(Internal) private import MySwiftUICore
private import AttributeGraph

@MainActor final class SharingActivityPickerBridge {
    weak var host: ViewRendererHost? = nil // 0x10
    var overrideArrowDirections: UIPopoverArrowDirection? = nil // 0x20
    weak var presenterOverride: UIViewController? = nil // 0x30
    weak var barItemAnchor: UIBarButtonItem? = nil // 0x38
    fileprivate var activePresentation: SharingActivityPickerPresentation? = nil // 0x40
    fileprivate var presented: UIActivityViewController? = nil // 0xd8
    fileprivate var lastPresentationSeed: VersionSeed = .empty // 0x938
    fileprivate lazy var popoverPresentationDelegate: PopoverPresentationDelegate = {
        assertUnimplemented()
    }() // 0x940 (storage)
    fileprivate var hasPendingAnchorUpdate: Bool = false // 0x7a8
    
    init() {
    }
    
    @MainActor
    func hostRemovedFromWindow() {
        guard activePresentation != nil else {
            return
        }
        
        onNextMainRunLoop {
            self.reset()
        }
    }
    
    func preferencesDidChange(_ preferenceValues: PreferenceValues) {
        /*
         self -> x20 -> x28
         preferenceValues -> x0 -> x20
         */
        // <+184>
        // x22
        let presentationPreference = preferenceValues[SharingActivityPickerPresentation.Key.self]
        // x29 - 0x100
        let presentationValue = presentationPreference.value
        
        if presentationValue.count > 1 {
            return
        } 
        
        // x19 + 0x8
        let uiPresenterViewController: UIViewController?
        if let presenterOverride {
            uiPresenterViewController = presenterOverride
        } else {
            guard let viewController = host!.uiPresenterViewController else {
                return
            }
            
            uiPresenterViewController = viewController
        }
        let _ = uiPresenterViewController
        
        // <+332>
        // x26
        let newSeed = presentationPreference.seed
        // x27
        let oldSeed = lastPresentationSeed
        guard !newSeed.matches(oldSeed) else {
            return
        }
        
        // <+540>
        assertUnimplemented()
    }
    
    func transformDidChange() {
        guard !hasPendingAnchorUpdate else {
            return
        }
        
        // sp + 0x140
        let _ = activePresentation
        // sp + 0x1e0
        let copy_2 = activePresentation
        
        guard copy_2 != nil, let presented, presented.popoverPresentationController != nil else {
            return
        } 
        
        assertUnimplemented()
    }
    
    fileprivate func reset() {
        assertUnimplemented()
    }
    
    func popoverShouldAdapt(for delegate: PopoverPresentationDelegate) -> Bool {
        assertUnimplemented()
    }
    
    func popoverSource(for delegate: PopoverPresentationDelegate) -> PopoverPresentationDelegate.PopoverSource? {
        assertUnimplemented()
    }
    
    func popoverWillDismiss(for delegate: PopoverPresentationDelegate) {
        assertUnimplemented()
    }
    
    @inline(always)
    final func addPreferences(to viewGraph: ViewGraph) {
        viewGraph.addPreference(SharingActivityPickerPresentation.Key.self)
    }
}

fileprivate struct SharingActivityPickerPresentation : @unchecked Sendable {
    private var source: SharingPickerSource
    private var anchor: Anchor<CGRect?>
    private var environmentAttr: Attribute<EnvironmentValues>
}

extension SharingActivityPickerPresentation {
    struct Key : HostPreferenceKey {
        static let defaultValue: [SharingActivityPickerPresentation] = []
        
        static func reduce(value: inout [SharingActivityPickerPresentation], nextValue: () -> [SharingActivityPickerPresentation]) {
            assertUnimplemented()
        }
    }
}
