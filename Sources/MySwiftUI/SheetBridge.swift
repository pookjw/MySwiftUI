// 9124433AF4D3FE5B3E95880733BE7575
@_spi(Internal) internal import MySwiftUICore
internal import UIKit
private import _UIKitPrivate
private import _UIKitShims

@MainActor class SheetBridge<T: HostPreferenceKey> : NSObject where T.Value == SheetPreference.Value {
    var requiresTransparentHostKey: Bool {
        assertUnimplemented()
    }
    
    final weak var host: ViewRendererHost? = nil {
        didSet {
            self.transitioningDelegate.host = self.host
        }
    }
    fileprivate var seed: VersionSeed = .empty
    fileprivate var presentationOptionsTracker = VersionSeedTracker<PresentationOptionsPreferenceKey>(seed: .empty)
    fileprivate var backgroundTracker = VersionSeedTracker<ContainerBackgroundKeys.HostTransparency>(seed: .empty)
    fileprivate var interactiveDismissTracker = VersionSeedTracker<InteractiveDismissDisabledKey>(seed: .empty)
    fileprivate var remotePresentationDelayTracker = VersionSeedTracker<RemotePresentationDelayKey>(seed: .empty)
    fileprivate var interactiveDismissHandlerSeed = VersionSeedTracker<InteractiveDismissAttemptKey>(seed: .invalid)
    private var interactiveDismissHandler: (() -> Void)? = nil
    fileprivate var hasWindow: Bool = false
    fileprivate private(set) var transitioningDelegate = SheetTransitioningDelegate()
    final var presentationState = PresentationState()
    private(set) weak var presenterOverride: UIViewController? = nil
    fileprivate var lastEnvironment = EnvironmentValues()
    final let clientNeedsOutOfWindowPresentationSuppression: Bool = {
        guard let bundleIdentifier = Bundle.main.bundleIdentifier else {
            return false
        }
        
        return bundleIdentifier == "com.apple.Translate"
    }()
    
    fileprivate final var presenter: UIViewController? {
        if let presenterOverride {
            return presenterOverride
        }
        
        return self.host!.uiPresenterViewController
    }
    
    fileprivate final var presenterHasWindow: Bool {
        assertUnimplemented()
    }
    
    @inline(__always) // 원래 없음
    final var needsDelayedPresentation: Bool {
        return self.clientNeedsOutOfWindowPresentationSuppression && !self.presenterHasWindow
    }
    
    override init() {
        super.init()
    }
    
    func addPreferences(to viewGraph: ViewGraph) {
        viewGraph.addPreference(T.self)
        viewGraph.addPreference(ContainerBackgroundKeys.HostTransparency.self)
        viewGraph.addPreference(PresentationOptionsPreferenceKey.self)
        viewGraph.addPreference(InteractiveDismissAttemptKey.self)
        viewGraph.addPreference(InteractiveDismissDisabledKey.self)
        viewGraph.addPreference(RemotePresentationDelayKey.self)
    }
    
    final func didMoveToWindow() {
        hasWindow = host!.uiView?.window != nil
        
        if clientNeedsOutOfWindowPresentationSuppression && presenterHasWindow {
            var presentationState = presentationState
            let delayedPresentation = presentationState.delayedPresentation
            presentationState.didMoveToNonNilWindow()
            self.presentationState = presentationState
            
            if
                let delayedPresentation,
                let viewController = self.presenter
            {
                present(delayedPresentation.presentation, from: viewController, animated: delayedPresentation.animated, existingPresentedVC: nil, isPreempting: false)
            }
        }
    }
    
    final func preferencesDidChange(_ preferenceValues: PreferenceValues) {
        /*
         self -> x20 -> x19 + 0x1b8
         preferenceValues -> x0 -> x19 + 0x178
         x19 = x29 - 0x380
         */
        // <+1628>
        // x19 + 0x1b0
        let sheet = preferenceValues[T.self]
        // <+1648>
        // self -> x21
        // x25
        let lastEnvironment = lastEnvironment
        
        // <+1716>
        // x19 + 0x250 -> w8
        let presentationWantsTransparentBackground = lastEnvironment.presentationWantsTransparentBackground
        // x26 -> x19 + 0x158
        let transparency_1: PreferenceValues.Value<ContainerBackgroundKeys.Transparency>
        if presentationWantsTransparentBackground {
            // <+1760>
            transparency_1 = PreferenceValues.Value(value: .transparent, seed: .empty)
        } else {
            // <+1804>
            transparency_1 = preferenceValues[ContainerBackgroundKeys.HostTransparency.self]
        }
        
        // <+1840>
        // x19 + 0x1a0
        let presentationOptions_1 = preferenceValues[PresentationOptionsPreferenceKey.self]
        
        // <+1900>
        // self -> x26
        // x28
        let interactiveDismissAttempt = preferenceValues[InteractiveDismissAttemptKey.self]
        
        // <+1948>
        if !interactiveDismissHandlerSeed.seed.matches(interactiveDismissAttempt.seed) {
            // <+1996>
            interactiveDismissHandlerSeed = VersionSeedTracker<InteractiveDismissAttemptKey>(seed: interactiveDismissAttempt.seed)
            // <+2032>
            interactiveDismissHandler = interactiveDismissAttempt.value
        }
        
        // <+2120>
        if
            let hostingController = host!.uiViewController as? PresentationHostingController<AnyView>,
            case .sheetBridge = hostingController.presentingBridgeKind,
            let delayedController = self.host!.uiViewController as? PresentationHostingController<AnyView>
        {
            // <+2372>
            // delayedController -> x19 + 0x148
            let remotePresentationDelay = preferenceValues[RemotePresentationDelayKey.self]
            
            if !self.remotePresentationDelayTracker.seed.matches(remotePresentationDelay.seed) {
                self.remotePresentationDelayTracker.seed = remotePresentationDelay.seed
                let value = remotePresentationDelay.value
                
                if delayedController.isDelayingRemotePresentation && !value {
                    // <+2648>
                    delayedController._endDelayingPresentation()
                    delayedController.isDelayingRemotePresentation = false
                }
            }
        }
        
        // <+2692>
        // self -> x26
        // sheet -> x24
        if self.seed.matches(sheet.seed) {
            // <+2824>
            guard
                let presented = self.host!.uiViewController as? PresentationHostingController<AnyView>,
                case .sheetBridge = presented.presentingBridgeKind,
                let presenter = self.presenter as? PresentationHostingController<AnyView>
            else {
                // <+5720>
                return
            }
            
            // presenter -> x19 + 0x198
            // <+3084>
            let presentationOptions_2 = preferenceValues[PresentationOptionsPreferenceKey.self]
            
            if !self.presentationOptionsTracker.seed.matches(presentationOptions_2.seed) {
                // <+3216>
                self.presentationOptionsTracker.seed = presentationOptions_2.seed
                _ = presentationOptions_2.value
                presenter.updateSheet(with: presentationOptions_1.value)
            }
            
            // <+3312>
            // <+3364>
            let transparency_2 = preferenceValues[ContainerBackgroundKeys.HostTransparency.self]
            
            if !self.backgroundTracker.seed.matches(transparency_2.seed) {
                // <+3468>
                self.backgroundTracker.seed = transparency_2.seed
                _ = transparency_2.value
                presenter.setBackgroundTransparency(preferenceValue: transparency_1.value)
            }
            
            // <+3548>
            // <+3608>
            let interactiveDismissDisabled_1 = preferenceValues[InteractiveDismissDisabledKey.self]
            if !self.interactiveDismissTracker.seed.matches(interactiveDismissDisabled_1.seed) {
                // <+3696>
                self.interactiveDismissTracker.seed = interactiveDismissDisabled_1.seed
                _ = interactiveDismissDisabled_1.value
            }
            
            // <+3748>
            let interactiveDismissDisabled_2 = preferenceValues[InteractiveDismissDisabledKey.self].value
            presenter.lastInteractiveDismissDisabled = interactiveDismissDisabled_2
            
            // <+5780>
            return
        } else {
            // <+3920>
            self.seed = sheet.seed
            
            // <+3984>
            // x19 + 0x190 -> x19 + 0xf0
            let sheetPreference: SheetPreference?
            switch sheet.value {
            case .notPresented(_):
                // <+4088>
                sheetPreference = nil
            case .sheet(let preference):
                // <+4060>
                sheetPreference = preference
            case .unspecified:
                // <+4124>
                sheetPreference = nil
            }
            
            // <+4192>
            // x21
            let transaction: Transaction?
            
            if let sheetPreference {
                // <+4360>
                transaction = sheetPreference.transaction
                // <+4496>
            } else {
                // <+4232>
                if let presentingViewID = self.presentationState.presentingViewID {
                    // <+4428>
                    transaction = sheet.value.dismissalTransaction(for: presentingViewID)
                } else {
                    // <+4496>
                    transaction = nil
                }
                
                // <+4496>
            }
            
            // <+4496>
            let hasNoModifier: Bool
            if let presentingViewID = self.presentationState.presentingViewID {
                // <+4588>
                if sheet.value.viewIDs.contains(presentingViewID) {
                    // <+4664>
                    hasNoModifier = false
                } else {
                    // <+4704>
                    hasNoModifier = true
                }
            } else {
                // <+4704>
                hasNoModifier = true
            }
            
            let animated: Bool
            if let transaction {
                // <+4676>
                animated = !transaction.disablesAnimations
            } else {
                // <+4716>
                animated = false
            }
            
            // <+4720>
            self.presentationState.presentationDidChange(
                sheetPreference,
                animated: animated,
                hasNoModifier: hasNoModifier
            )
            
            // <+4772>
            if self.presentationState.isPresentationMode {
                let presentedVC = self.presentationState.presentedVC!
                
                // <+4996>
                if let sheetPreference {
                    // <+5376>
                    if let transaction {
                        // <+5812>
                        if self.presentationState.hasIdentityMatching(sheetPreference) {
                            // <+5952>
                            self.update(presentation: sheetPreference, in: presentedVC, transaction: transaction)
                            // <+5776>
                            return
                        } else {
                            // <+6264>
                            if let presenter = self.presenter {
                                // <+6352>
                                // inlined
                                self.dismissAndPresentAgain(
                                    preference: sheetPreference,
                                    presented: presentedVC,
                                    animated: animated,
                                    hasNoModifier: hasNoModifier,
                                    presenter: presenter
                                )
                                
                                // <+5780>
                                return
                            } else {
                                // <+7028>
                                return
                            }
                        }
                    } else {
                        // <+5428>
                    }
                } else {
                    // <+5056>
                    // <+5428>
                }
                
                // <+5428>
                self.presentationState.dismiss(willPresentAgain: false, hasNoModifier: hasNoModifier)
                
                if hasNoModifier {
                    presentedVC.didPresenterLoseModifierRecursively = true
                }
                
                // <+5504>
                onNextMainRunLoop { [weak self] in
                    // $s7SwiftUI11SheetBridgeC20preferencesDidChangeyyAA16PreferenceValuesVFyycfU4_AA0cH0V3KeyV_Tg5TA
                    NotificationCenter.default.post(
                        name: SheetBridgeNotifications.willDismiss,
                        object: nil
                    )
                    
                    let presentingViewController = presentedVC.presentingViewController ?? presentedVC
                    presentingViewController.dismiss(animated: animated) {
                        // $s7SwiftUI11SheetBridgeC20preferencesDidChangeyyAA16PreferenceValuesVFyycfU4_yycfU_AA0cH0V3KeyV_Tg5TA
                        // $s7SwiftUI11SheetBridgeC20preferencesDidChangeyyAA16PreferenceValuesVFyycfU4_yycfU_AA0cH0V12InspectorKeyV_Tg5Tm
                        guard let self else {
                            return
                        }
                        
                        self.host!.invalidateProperties(.transform, mayDeferUpdate: false)
                    }
                }
                
                // <+5780>
                return
            } else {
                // <+5088>
                guard let presenter = self.presenter else {
                    return
                }
                
                // <+5196>
                guard let sheetPreference else {
                    return
                }
                
                // <+6108>
                self.contingentlyPresent(sheetPreference, from: presenter, animated: animated)
                return
            }
        }
    }
    
    // unnamed
    final func _update(environment: EnvironmentValues) {
        // environment = x23
        // x22
        let lastEnvironment = lastEnvironment
        
        if lastEnvironment.presentationWantsTransparentBackground != environment.presentationWantsTransparentBackground {
            // <+244>
            if !environment.presentationWantsTransparentBackground || host!.hostingView?.popoverBridge != nil {
                // <+320>
                host!.viewGraph.addPreference(ContainerBackgroundKeys.HostTransparency.self)
            } else {
                // <+412>
                host!.viewGraph.removePreference(ContainerBackgroundKeys.HostTransparency.self)
            }
        }
        
        // <+508>
        self.lastEnvironment = environment
    }
    
    fileprivate final func present(
        _ preference: SheetPreference,
        from viewController: UIViewController,
        animated: Bool,
        existingPresentedVC: PresentationHostingController<AnyView>?,
        isPreempting: Bool
    ) {
        /*
         self -> x20
         preference -> x0 -> x23 -> x29 - 0x98
         viewController -> x1 -> x28 -> x29 - 0xa0
         animated -> w2 -> x29 - 0xbc
         existingPresentedVC -> x3 -> x21
         isPreempting -> w4 -> x29 - 0xa4
         */
        // <+612>
        if let existingPresentedVC {
            existingPresentedVC.rootView = preference.content
        }
        
        // <+792>
        NotificationCenter.default.post(name: SheetPopoverBridgeNotifications.willPresent, object: nil)
        
        // <+868>
        let hostingController: PresentationHostingController<AnyView> = Update.ensure {
            // $s7SwiftUI11SheetBridgeC7present33_9124433AF4D3FE5B3E95880733BE7575LL_4from8animated19existingPresentedVC12isPreemptingyAA0C10PreferenceV_So16UIViewControllerCSbAA019PresentationHostingU0CyAA7AnyViewVGSgSbtFARyXEfU_TA
            @MainActor func makeHostingController() -> PresentationHostingController<AnyView> {
                let hostingController = PresentationHostingController<AnyView>(
                    rootView: preference.content,
                    delegate: self,
                    placement: preference.placement,
                    legacyDrawsBackground: preference.drawsBackground
                )
                
                hostingController
                    .host
                    .viewGraph
                    .addPreference(CompositeNavigationSplitViewVisibility.Key.self)
                
                return hostingController
            }
            
            if let existingPresentedVC {
                return existingPresentedVC
            } else {
                return makeHostingController()
            }
        }
        
        // <+988>
        hostingController.host.delegate = self
        // <+1044>
        self.transitioningDelegate.sourceRect = preference.sourceRect
        // <+1096>
        hostingController.transitioningDelegate = self.transitioningDelegate
        
        // <+1164>
        hostingController.host.base.environmentOverride = preference.environment
        hostingController.setupDelayIfNeeded()
        hostingController.setupSheet(for: .sheetBridge, presenter: viewController, placement: preference.placement)
        
        if let explicitPreferredColorScheme = self.lastEnvironment.explicitPreferredColorScheme {
            hostingController.setPresentationColorScheme(explicitPreferredColorScheme)
        }
        
        // <+1568>
        if let popoverPresentationController = hostingController.popoverPresentationController {
            popoverPresentationController.configureSourceEntity(with: preference.entityContext)
        }
        
        // <+1636>
        if let presentationController = hostingController.presentationController as? UISheetPresentationController {
            presentationController.configureSourceEntity(with: preference.entityContext)
            // <+1760>
        } else {
            // <+1700>
            if let popoverPresentationController = hostingController.popoverPresentationController {
                let adaptiveSheetPresentationController: UISheetPresentationController?
#if os(visionOS)
                adaptiveSheetPresentationController = popoverPresentationController.msui_adaptiveSheetPresentationController
#else
                adaptiveSheetPresentationController = popoverPresentationController.adaptiveSheetPresentationController
#endif
                
                adaptiveSheetPresentationController?.configureSourceEntity(with: preference.entityContext)
                // <+1760>
            } else {
                // <+1760>
            }
        }
        
        // <+1760>
        let presentationSeed = self.seed
        
        if isPreempting {
            self.presentationState.presentPreemptingDismissal(
                preference,
                presentedVC: hostingController,
                presentationSeed: presentationSeed
            )
        } else {
            self.presentationState.present(
                preference,
                presentedVC: hostingController,
                presentationSeed: presentationSeed
            )
        }
        
        // <+1868>
        let seed = self.seed
        
        Update.enqueueAction(reason: nil) { [weak self] in
            // $s7SwiftUI11SheetBridgeC7present33_9124433AF4D3FE5B3E95880733BE7575LL_4from8animated19existingPresentedVC12isPreemptingyAA0C10PreferenceV_So16UIViewControllerCSbAA019PresentationHostingU0CyAA7AnyViewVGSgSbtFyycfU1_TA
            /*
             self -> x0 -> x24
             isPreempting -> w1 -> w25
             viewController -> x2 -> x29 - 0xd8
             animated -> w3 -> x29 - 0xec
             seed -> x4 -> x29 - 0xe8
             hostingController -> x5 -> x23
             T -> x6/x7
             */
            // <+336>
            // x24
            guard let self else {
                return
            }
            
            // <+372>
            // hostingController -> x23 -> x29 - 0x100
            guard self.presentationState.isPresentationMode else {
                return
            }
            
            if
                !isPreempting,
                let presentedViewController = viewController.presentedViewController,
                !presentedViewController.isBeingDismissed,
                !(presentedViewController is UISearchController)
            {
                // <+628>
                if
                    presentedViewController.preferredTransition != nil,
                    let casted = presentedViewController as? PresentationHostingController<AnyView>,
                    let lastZoomPresentationSource = casted.lastZoomPresentationSource
                {
                    if lastZoomPresentationSource.window == nil {
                        casted.preferredTransition = nil
                    }
                    
                    // <+792>
                } else {
                    // <+792>
                }
                
                // <+792>
                viewController.dismiss(animated: animated, completion: nil)
            }
            
            // <+816>
            guard
                let presentationSeed = self.presentationState.presentationSeed,
                presentationSeed.matches(seed)
            else {
                return
            }
            
            // <+996>
            if animated {
                // <+1004>
                viewController.present(hostingController, animated: true, completion: nil)
            } else {
                UIViewController._performWithoutDeferringTransitions {
                    // $s7SwiftUI11SheetBridgeC7present33_9124433AF4D3FE5B3E95880733BE7575LL_4from8animated19existingPresentedVC12isPreemptingyAA0C10PreferenceV_So16UIViewControllerCSbAA019PresentationHostingU0CyAA7AnyViewVGSgSbtFyycfU1_yyXEfU_TA
                    viewController.present(hostingController, animated: false, completion: nil)
                }
            }
        }
    }
    
    final func update(environment: inout EnvironmentValues) {
        /*
         self -> x20 - >x21
         environment -> x0 -> x19
         */
        // <+96>
        // x20
        let copy_1 = self.lastEnvironment
        let w27 = copy_1.presentationWantsTransparentBackground
        let w8 = environment.presentationWantsTransparentBackground
        
        if w27 != w8 {
            // <+236>
            assertUnimplemented()
        }
        
        // <+504>
        self.lastEnvironment = environment
    }
    
    func update(bridgeProperties: inout ViewGraphBridgeProperties) {
        // noop
    }
    
    func update(presentation preference: SheetPreference, in viewController: PresentationHostingController<AnyView>, transaction: Transaction) {
        /*
         self -> x20 -> x29 - 0x80
         preference -> x0 -> x26
         viewController -> x1 -> x27 / x29 - 0x78
         transaction -> x2 -> x29 - 0x88
         */
        // <+516>
        let host = viewController.host
        host.setRootView(preference.content, transaction: transaction)
        host.base.environmentOverride = preference.environment
        
        if host.colorScheme == nil {
            // <+1272>
            if let explicitPreferredColorScheme = self.lastEnvironment.explicitPreferredColorScheme {
                viewController.setPresentationColorScheme(explicitPreferredColorScheme)
            }
        }
        
        // <+1436>
        self.transitioningDelegate.sourceRect = preference.sourceRect
    }
    
    func contingentlyPresent(_ preference: SheetPreference, from viewController: UIViewController, animated: Bool) {
        /*
         self -> x20 -> x19
         preference -> x0 -> x29 - 0xc8
         viewController -> x1 -> x29 - 0xd0
         animated -> w2 -> x29 - 0xbc
         */
        // <+300>
        if self.presentationState.isDismissingFromSheetBridge {
            // <+380>
            if self.presentationState.isDismissalPreemptable && viewController._willPreemptRunningPresentationTransition {
                // <+464>
                if let presentedVC = self.presentationState.presentedVC {
                    presentedVC.wasPreempted = true
                }
                
                self.present(
                    preference,
                    from: viewController,
                    animated: animated,
                    existingPresentedVC: nil,
                    isPreempting: true
                )
            } else {
                // <+928>
                self.presentationState.enqueueDelayedPresentation_IsDismissing(preference, animated: animated)
            }
        } else {
            // <+592>
            // inlined
            if let existingPresentedVC = PresentationState.configuraPresentation(sheetBridge: self, viewController: viewController, preference: preference, animated: animated) {
                self.present(
                    preference,
                    from: viewController,
                    animated: animated,
                    existingPresentedVC: existingPresentedVC,
                    isPreempting: false
                )
            }
        }
    }
    
    fileprivate final func dismissAndPresentAgain(
        preference: SheetPreference?,
        presented: PresentationHostingController<AnyView>,
        animated: Bool,
        hasNoModifier: Bool,
        presenter: UIViewController
    ) {
        self.presentationState.dismiss(willPresentAgain: true, hasNoModifier: true)
        presented.didPresenterLoseModifierRecursively = true
        
        let completion: () -> Void = { [weak self] in
            // $s7SwiftUI11SheetBridgeC22dismissAndPresentAgain33_9124433AF4D3FE5B3E95880733BE7575LL10preference9presented8animated13hasNoModifier9presenteryAA0C10PreferenceVSg_AA29PresentationHostingControllerCyAA7AnyViewVGS2bSo06UIViewY0CtFyycfU_AL12InspectorKeyV_Tg5TA
            // $s7SwiftUI11SheetBridgeC22dismissAndPresentAgain33_9124433AF4D3FE5B3E95880733BE7575LL10preference9presented8animated13hasNoModifier9presenteryAA0C10PreferenceVSg_AA29PresentationHostingControllerCyAA7AnyViewVGS2bSo06UIViewY0CtFyycfU_AL12InspectorKeyV_Tg5Tm
            // <+460>
            guard
                let self,
                let preference
            else {
                return
            }
            
            // <+584>
            guard !self.presentationState.isPresentationMode else {
                return
            }
            
            // <+824>
            presented.host.rootView = preference.content
            // <+1072>
            presented.host.environmentOverride = preference.environment
            // <+1256>
            presented.setupSheet(
                for: .sheetBridge,
                presenter: presenter,
                placement: preference.placement
            )
            
            if let popoverPresentationController = presented.popoverPresentationController {
                popoverPresentationController.configureSourceEntity(with: preference.entityContext)
            }
            
            // <+1320>
            if let presentationController = presented.presentationController as? UISheetPresentationController {
                // <+1432>
                presentationController.configureSourceEntity(with: preference.entityContext)
            } else {
                // <+1384>
                if let popoverPresentationController = presented.popoverPresentationController {
                    let adaptiveSheetPresentationController: UISheetPresentationController?
#if os(visionOS)
                    adaptiveSheetPresentationController = popoverPresentationController.msui_adaptiveSheetPresentationController
#else
                    adaptiveSheetPresentationController = popoverPresentationController.adaptiveSheetPresentationController
#endif
                    
                    if let adaptiveSheetPresentationController {
                        adaptiveSheetPresentationController.configureSourceEntity(with: preference.entityContext)
                    }
                }
            }
            
            // <+1448>
            presenter.present(presented, animated: animated, completion: nil)
            
            // <+1476>
            self.presentationState.present(preference, presentedVC: presented, presentationSeed: self.seed)
        }
        
        Update.enqueueAction(reason: nil) {
            // $s7SwiftUI11SheetBridgeC22dismissAndPresentAgain33_9124433AF4D3FE5B3E95880733BE7575LL10preference9presented8animated13hasNoModifier9presenteryAA0C10PreferenceVSg_AA29PresentationHostingControllerCyAA7AnyViewVGS2bSo06UIViewY0CtFyycfU0_TA
            if
                let transitionCoordinator = presented.transitionCoordinator,
                let presentationController = presented.presentationController
            {
                if presentationController.dismissing() {
                    // <+96>
                    transitionCoordinator.animate(alongsideTransition: nil) { context in
                        completion()
                    }
                    
                    return
                } else {
                    // <+400>
                }
            }
            
            // <+252>
            if animated {
                // <+256>
                let viewController = presented.presentingViewController ?? presented
                // <+288>
                viewController.dismiss(animated: true) {
                    completion()
                }
                
                return
            } else {
                // <+416>
                UIViewController._performWithoutDeferringTransitions {
                    // $s7SwiftUI11SheetBridgeC22dismissAndPresentAgain33_9124433AF4D3FE5B3E95880733BE7575LL10preference9presented8animated13hasNoModifier9presenteryAA0C10PreferenceVSg_AA29PresentationHostingControllerCyAA7AnyViewVGS2bSo06UIViewY0CtFyycfU0_yyXEfU0_TA
                    let viewController = presented.presentingViewController ?? presented
                    viewController.dismiss(animated: false) {
                        completion()
                    }
                }
            }
        }
    }
    
    nonisolated var isBackingV5Inspector: Bool {
        return false
    }
    
    func sheetPresentationControllerDidChangeSelectedDetentIdentifier(_ sheetPresentationController: UISheetPresentationController) {
        assertUnimplemented()
    }
    
    nonisolated func willTransitionToRegularSizeClass() {
        assertUnimplemented()
    }
    
    deinit {
        assertUnimplemented()
    }
}

extension SheetBridge : UIHostingViewDelegate {
    final func hostingView<Content>(_ hostingView: _UIHostingView<Content>, didMoveTo window: UIWindow?) where Content : View {
        let viewGraph = hostingView.viewGraph
        
        if window != nil {
            viewGraph.addPreference(PreferredColorSchemeKey.self)
            hostingView.viewGraph.addPreference(CompositeNavigationSplitViewVisibility.Key.self)
        } else {
            viewGraph.removePreference(PreferredColorSchemeKey.self)
            hostingView.viewGraph.removePreference(CompositeNavigationSplitViewVisibility.Key.self)
        }
    }
    
    final func hostingView<Content>(
        _ hostingView: _UIHostingView<Content>,
        willUpdate environment: inout EnvironmentValues
    ) where Content : View {
        /*
         self -> x20
         hostingView -> x0 -> x25
         environment -> x1 -> x19
         */
        // <+176>
        if
            let presenter,
            let viewIfLoadded = presenter.viewIfLoaded,
            let window = viewIfLoadded.window,
            let screen = window.myUIScreen
        {
            let sheetSize = UIViewController.defaultFormSheetSize(forScreenSize: screen.bounds.size)
            environment.defaultPresentationSize = sheetSize
        }
        
        // <+352>
        if let colorScheme = hostingView.colorScheme {
            environment.explicitPreferredColorScheme = colorScheme
        }
    }
    
    final func hostingView<Content>(
        _ hostingView: _UIHostingView<Content>,
        didUpdate environment: MySwiftUICore::EnvironmentValues
    ) where Content : MySwiftUICore::View {
        // noop
    }
    
    final func hostingView<Content>(_ hostingView: _UIHostingView<Content>, willUpdate properties: inout ViewGraphBridgeProperties) where Content : View {
        // noop
    }
    
    final func hostingView<Content>(_ hostingView: _UIHostingView<Content>, didChangePreferences preferences: PreferenceValues) where Content : View {
        // <+328>
        guard
            let viewController = unsafe hostingView.viewController,
            let casted = viewController as? PresentationHostingController<AnyView>
        else {
            return
        }
        
        if let colorScheme = preferences[PreferredColorSchemeKey.self].value {
            casted.setPresentationColorScheme(colorScheme)
        }
        
        casted.lastColumnCount = preferences[CompositeNavigationSplitViewVisibility.Key.self].value
    }
    
    final func hostingView<Content>(_ hostingView: _UIHostingView<Content>, didChangePlatformItemList list: PlatformItemList) where Content : View {
        // noop
    }
    
    final func hostingView<Content>(_ hostingView: _UIHostingView<Content>, willModifyViewInputs inputs: inout _ViewInputs) where Content : View {
        // noop
    }
}

extension SheetBridge : PresentationHostingControllerDelegate {
    nonisolated func didBeginInteractiveDismissal(_ viewController: UIViewController) {
        assertUnimplemented()
    }
    
    @MainActor func didDismissViewController(_ viewController: UIViewController, wasPreempted: Bool, modifierRemoved: Bool) {
        /*
         self -> x20 -> x21
         viewController -> x0 -> x29 - 0x88
         wasPreempted -> w1 -> w28
         modifierRemoved -> w2 -> w20
         */
        // <+292>
        guard !wasPreempted else {
            return
        }
        
        if modifierRemoved && _SemanticFeature<Semantics_v6>.isEnabled {
            // <+364>
            self.presentationState.dismiss(willPresentAgain: false, hasNoModifier: true)
        }
        
        // <+412>
        let delayedPresentation = self.presentationState.delayedPresentation
        self.presentationState.presentationDidDisappear()
        
        guard
            let delayedPresentation,
            let presenter
        else {
            return
        }
        
        // <+688>
        if
            let presentedVC = delayedPresentation.presentedVC,
            viewController === presentedVC
        {
            presentedVC.resetSheetControllerOscillationDetection()
        }
        
        // <+772>
        self.present(
            delayedPresentation.presentation,
            from: presenter,
            animated: delayedPresentation.animated,
            existingPresentedVC: delayedPresentation.presentedVC,
            isPreempting: false
        )
    }
}

extension SheetBridge : PresentationHostingControllerDismissDelegate {
    nonisolated func didDismissViewController(_ viewController: UIViewController, wasPreempted: Bool) {
        assertUnimplemented()
    }
}

enum SheetBridgeNotifications {
    static let willDismiss = Notification.Name(rawValue: "SheetBridgeWillDismiss")
}

enum SheetPopoverBridgeNotifications {
    static let willPresent = Notification.Name(rawValue: "PopoverBridgeWillPresent")
}

fileprivate final class SheetTransitioningDelegate : NSObject {
    weak var host: ViewRendererHost? = nil
    var sourceRect: Anchor<CGRect>? = nil
}

extension SheetTransitioningDelegate : UIViewControllerTransitioningDelegate {
    func animationController(forDismissed dismissed: UIViewController) -> (any UIViewControllerAnimatedTransitioning)? {
        guard
            let sourceRect,
            let host,
            let uiView = host.uiView
        else {
            return nil
        }
        
        let controller = _UISheetAnimationController()
        controller.isReversed = true
        
        let transform: ViewTransform = Update.ensure {
            // $s7SwiftUI18UIKitPopoverBridgeC20popoverHostTransform33_FE44D2068AD13DD2180BAE4B95800306LL3forAA04ViewH0VAA0D12PresentationV_tFAHyXEfU_TA
            return host.viewGraph.transform
        }
        
        controller.sourceFrame = sourceRect.convert(to: transform)
        controller.sourceView = uiView
        
        return controller
    }
    
    func animationController(forPresented presented: UIViewController, presenting: UIViewController, source: UIViewController) -> (any UIViewControllerAnimatedTransitioning)? {
        assertUnimplemented()
    }
    
    func animationController(for dismissed: UIViewController, dismissing: Bool) -> (any UIViewControllerAnimatedTransitioning)? {
        assertUnimplemented()
    }
}
