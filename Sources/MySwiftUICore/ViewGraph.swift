// 7D9EDEF832940A362646A6E979F296C8
package import AttributeGraph
package import CoreGraphics
internal import QuartzCore
private import Spatial

@_spi(Internal) public final class ViewGraph : GraphHost, @unchecked Sendable {
    package override func timeDidChange() {
        assertUnimplemented()
    }

    package static var current: ViewGraph {
        return GraphHost.currentHost as! ViewGraph
    }
    
    private let rootViewType: Any.Type // 0xb0
    private let makeRootView: (AnyAttribute, _ViewInputs) -> _ViewOutputs // 0xb8
    package internal(set) weak var delegate: ViewGraphDelegate? = nil // 0xc8
    private(set) var features = ViewGraphFeatureBuffer(contents: UnsafeHeterogeneousBuffer()) // 0xd8
    private(set) var centersRootView = true // 0xe8
    private let rootView: AnyAttribute // 0xec
    @Attribute private(set) var rootTransform: ViewTransform // 0xf0
    var _transform: Attribute<ViewTransform> // 0xf4
    package var transform: ViewTransform {
        get {
            return self._transform.value
        }
        set {
            self._transform.value = newValue
        }
    }
    @Attribute package private(set) var zeroPoint: CGPoint // 0xf8
    @Attribute var proposedSize: ViewSize // 0xfc
    @Attribute var safeAreaInsets: _SafeAreaInsetsModifier // 0x100
    @Attribute private var containerShape: UnevenRoundedRectangle // 0x104
    @Attribute private var rootGeometry: ViewGeometry // 0x108
    @Attribute private var position: CGPoint // 0x10c
    @Attribute private var dimensions: ViewSize // 0x110
    @OptionalAttribute var containerSize: ViewSize? // 0x114
    @Attribute private var gestureTime: Time // 0x118
    @Attribute private var gestureEvents: [EventID : any EventType] // 0x11c
    @Attribute private var inheritedPhase: _GestureInputs.InheritedPhase // 0x120
    @Attribute private var gestureResetSeed: UInt32 // 0x124
    @OptionalAttribute private var rootPhase: GesturePhase<Void>? // 0x128
    @OptionalAttribute private var gestureDebug: GestureDebug.Data? // 0x12c
    @OptionalAttribute private var gestureCategory: GestureCategory? // 0x130
    @Attribute private var gesturePreferenceKeys: PreferenceKeys // 0x134
    private var eventSubgraph: Subgraph? = nil // 0x138
    @Attribute private(set) var defaultLayoutComputer: LayoutComputer // 0x140
    @WeakAttribute var rootResponders: [ViewResponder]? // 0x144
    @WeakAttribute fileprivate var rootLayoutComputer: LayoutComputer? // 0x14c
    @WeakAttribute var rootDisplayList: (DisplayList, DisplayList.Version)? // 0x154
    package var sizeThatFitsObservers = ViewGraphGeometryObservers<SizeThatFitsMeasurer>() // 0x160
    package internal(set) var accessibilityEnabled = false // 0x168
    package var requestedOutputs: ViewGraph.Outputs {
        didSet {
            if requestedOutputs != oldValue {
                uninstantiate(immediately: false)
            }
        }
    }
    private var disabledOutputs = ViewGraph.Outputs(rawValue: 0) // 0x16a
    private(set) var mainUpdates: Int = 0 // 0x170
    package var nextUpdate = (views: ViewGraph.NextUpdate(), gestures: ViewGraph.NextUpdate()) // 0x178
    private(set) weak var _preferenceBridge: PreferenceBridge? = nil // 0x1b8
    private(set) var bridgedPreferences: [(any PreferenceKey.Type, AnyAttribute)] = [] // 0x1c0
    
    package init<T : View>(rootViewType: T.Type = T.self, requestedOutputs: ViewGraph.Outputs = .defaults) {
        // <+224>
        self.rootViewType = rootViewType
        self.requestedOutputs = requestedOutputs
        
        // x29 - 0xc8
        let data = GraphHost.Data()
        
        let oldCurrent = Subgraph.current
        Subgraph.current = data.globalSubgraph
        
        defer {
            Subgraph.current = oldCurrent
            CustomEventTrace.instantiateEnd(data.globalSubgraph)
        }
        
        CustomEventTrace.instantiateBegin(data.globalSubgraph)
        
        let rootView = Attribute(type: rootViewType)
        CustomEventTrace.recordNamedProperty(.rootView, rootView)
        self.rootView = rootView.identifier
        
        // <+588>
        let tramsform = Attribute(RootTransform())
        CustomEventTrace.recordNamedProperty(.transform, tramsform)
        self._rootTransform = tramsform
        self._transform = tramsform
        
        // <+752>
        self._zeroPoint = Attribute(value: .zero)
        
        // <+824>
        let proposedSize = Attribute(value: ViewSize.zero)
        CustomEventTrace.recordNamedProperty(.size, proposedSize)
        self._proposedSize = proposedSize
        
        // <+976>
        if requestedOutputs.contains(.layout) {
            let containerSize = Attribute(value: ViewSize.zero)
            CustomEventTrace.recordNamedProperty(.containerSize, containerSize)
            self._containerSize = OptionalAttribute(containerSize)
        } else {
            self._containerSize = OptionalAttribute()
        }
        
        // <+1148>
        let safeAreaInsets: Attribute<_SafeAreaInsetsModifier>
        if isLinkedOnOrAfter(.v7) {
            safeAreaInsets = Attribute(
                value: _SafeAreaInsetsModifier(
                    elements: [],
                    nextInsets: nil
                )
            )
        } else {
            safeAreaInsets = Attribute(
                value: _SafeAreaInsetsModifier(
                    elements: [
                        SafeAreaInsets.Element(
                            regions: .container,
                            insets: .zero,
                            cornerInsets: nil
                        )
                    ],
                    nextInsets: nil
                )
            )
        }
        CustomEventTrace.recordNamedProperty(.safeArea, safeAreaInsets)
        self._safeAreaInsets = safeAreaInsets
        
        // <+1644>
        self._containerShape = Attribute(RootContainerShape())
        // <+1724>
        self._defaultLayoutComputer = Attribute(value: LayoutComputer.defaultValue)
        // <+1816>
        self._gestureTime = Attribute(value: Time.zero)
        // <+1864>
        self._gestureEvents = Attribute(value: [:])
        // <+1936>
        self._inheritedPhase = Attribute(value: _GestureInputs.InheritedPhase.defaultValue)
        // <+1984>
        self._gestureResetSeed = Attribute(value: 0)
        // <+2024>
        self._gesturePreferenceKeys = Attribute(value: PreferenceKeys())
        // <+2068>
        self._rootGeometry = Attribute(RootGeometry(proposedSize: self._proposedSize, safeAreaInsets: OptionalAttribute(self._safeAreaInsets)))
        // <+2148>
        self._position = self._rootGeometry.origin()
        // <+2168>
        self._dimensions = self._rootGeometry.size()
        
        // <+2244>
        self.makeRootView = { [zeroPoint = _zeroPoint, proposedSize = _proposedSize, containerShape = _containerShape, safeAreaInsets = _safeAreaInsets] attribute, inputs in
            // x29 = sp + 0x490
            /*
             attribute = sp, #0xc
             inputs = x29 - 0xc0 (sp + 0x3d0) 
             
             T = sp + 0x10
             protocol witness T : View = sp + 0x18
             _containerShape = x25
             _safeAreaInsets = x28
             */
            // sp + 0x310
            var copy_1 = inputs
            // sp + 0x370
            var copy_2 = inputs
            copy_2.position = zeroPoint
            copy_2.containerPosition = zeroPoint
            copy_2.size = proposedSize
            
            copy_2.setContainerShape(containerShape, isSystemShape: true)
            copy_1 = copy_2
            
            // inlined
            let outputs = _SafeAreaInsetsModifier.makeDebuggableView(modifier: _GraphValue(safeAreaInsets), inputs: copy_1) { [oldInputs = inputs] _, inputs in
                /*
                 inputs = x19
                 oldInputs = x3
                 T = x20
                 protocol conformance T : View = x22
                 */
                // x29 = sp + 0x320
                // $s7SwiftUI9ViewGraphC04rootC4Type16requestedOutputsACxm_AC0H0VtcAA0C0RzlufcAA01_cH0VSo11AGAttributea_AA01_C6InputsVtcfU_AjA01_D0V_ANtcfU_Tf0nnnsnn_n
                var copy = inputs
                copy.position = oldInputs.position
                copy.containerPosition = oldInputs.containerPosition
                copy.size = oldInputs.size
                
                // <+252>
                // inlined
                return T.makeDebuggableView(view: _GraphValue(Attribute<T>(identifier: attribute)), inputs: copy)
            }
            
            return outputs
        }
        
        super.init(data: data)
    }
    
    deinit {
        removePreferenceOutlets(isInvalidating: true)
        features.contents.destroy()
    }
    
    package var updatesWillBeVisible: Bool {
        assertUnimplemented()
    }
    
    @_spi(Internal) public override var graphDelegate: (any GraphDelegate)? {
        return delegate
    }
    
    package override var parentHost: GraphHost? {
        guard let preferenceBridge = _preferenceBridge else {
            return nil
        }
        
        return preferenceBridge.viewGraph
    }
    
    public override func hostKind() -> CustomEventTrace.InstantiationEventType.Kind {
        assertUnimplemented()
    }

    package override func isHiddenForReuseDidChange() {
        if let preferenceBridge = self._preferenceBridge {
            if self.data.isHiddenForReuse {
                // <+100>
                for preference in self.bridgedPreferences {
                    guard let viewGraph = preferenceBridge.viewGraph else {
                        continue
                    }
                    
                    guard let existing = preferenceBridge.bridgedPreferences.first(where: { $0.key == preference.0 }) else {
                        continue
                    }
                    
                    guard let attribute = existing.combiner.attribute else {
                        continue
                    }
                    
                    // <+356>
                    var found = false
                    
                    func removeChild<T : PreferenceKey>(key: T.Type) {
                        attribute.mutateBody(as: PreferenceCombiner<T>.self, invalidating: true) { combiner in
                            // $s7SwiftUI16PreferenceBridgeC11removeValue_3for14isInvalidatingySo11AGAttributea_AA0C3Key_pXpSbtFADL_3keySbxm_tAaIRzlFyAA0C8CombinerVyxGzXEfU_
                            if let index = combiner.attributes.firstIndex(where: { $0.attribute?.identifier == preference.1 }) {
                                combiner.attributes.remove(at: index)
                                found = true
                            }
                        }
                    }
                    
                    removeChild(key: preference.0)
                    
                    // <+508>
                    guard found else {
                        continue
                    }
                    
                    
                    viewGraph.graphInvalidation(from: preference.1)
                }
                
                // <+964>
                // inlined
                preferenceBridge.removeHostValues(
                    for: self.data.$hostPreferenceKeys,
                    isInvalidating: false
                )
                
                // <+1460>
            } else {
                // <+540>
                for preference in self.bridgedPreferences {
                    // inlined
                    preferenceBridge.addValue(preference.1, for: preference.0)
                }
                
                // <+1188>
                if !(self.hostPreferenceValues == WeakAttribute()) {
                    // inlined
                    preferenceBridge.addHostValues(
                        self.hostPreferenceValues,
                        for: self.data.$hostPreferenceKeys
                    )
                }
                
                // <+1460>
            }
            
            // <+1460>
        } else {
            // <+1460>
        }
        
        // <+1460>
        for feature in self.features {
            feature.isHiddenForReuseDidChange(graph: self)
        }
        
        if
            (self.isInstantiated || !self.data.isHiddenForReuse),
            let delegate
        {
            delegate.graphDidChange()
        }
    }
    
    package final func append<T : ViewGraphFeature>(feature: T) {
        features.append(feature)
    }
    
    package final func setRootView<Content : View>(_ rootView: Content) {
        self.rootView.unsafeCast(to: Content.self).value = rootView
    }
    
    @discardableResult
    package final func invalidateTransform() -> Bool {
        let rootTransform = self.$rootTransform
        
        guard !rootTransform.valueState.contains(.unknown0) else {
            return false
        }
        
        rootTransform.invalidateValue()
        
        if let delegate {
            delegate.graphDidChange()
        }
        
        return true
    }
    
    package func updateOutputs(at timestamp: Time) {
        self.beginNextUpdate(at: timestamp)
        
        var w27 = false
        var sp = false
        var sp04 = false
        var w28 = false
        var w21 = false
        var w25 = false
        
        // sp + 0x8
        for _ in 0..<8 {
            self.runTransaction()
            
            let updated = self.updatePreferences()
            w28 = (w28 || updated)
            w21 = (w21 || updated)
            
            let needsUpdate = self.sizeThatFitsObservers.needsUpdate(graph: self)
            w27 = (needsUpdate || w27)
            w25 = (needsUpdate || w25)
            
            for feature in self.features {
                guard (feature.flags & 1) == 0 else {
                    sp = true
                    sp04 = true
                    continue
                }
                
                guard feature.needsUpdate(graph: self) else {
                    continue
                }
                
                feature.flags |= 1
                sp = true
                sp04 = true
            }
            
            // <+384>
            guard self.data.globalSubgraph.isDirty(1) else {
                break
            }
        }
        
        // <+416>
        var w8 = sp
        let x29_51 = w8
        let x29_52 = w25
        w8 = w21
        let sp_18 = w8
        w8 = sp04
        w8 = (w8 || w28 || w27)
        
        guard w8 else {
            return
        }
        
        /*
         x0 = x29_51
         x1 = self
         w2 = 0
         x3 = sp_18
         x4 = x29_52
         ---
         x29_51 = x23
         self = x19
         0 = x22
         sp_18 = x24
         x29_52 = x21
         */
        let update: (Bool, Bool, Bool, Bool) -> Void = { [self] x23, x22, x24, x21 in
            // function signature specialization <Arg[0] = Stack Promoted from Box, Arg[3] = Stack Promoted from Box, Arg[4] = Stack Promoted from Box> of update() -> ()
            // self = x19
            if x23 {
                for feature in self.features {
                    if (feature.flags & 1) != 0 {
                        feature.outputsDidChange(graph: self)
                    }
                }
            }
            
            // <+216>
            if x24 {
                if let delegate {
                    delegate.preferencesDidChange()
                }
                
                // x24
                if let preferenceBridge = _preferenceBridge {
                    let identifier = data.$hostPreferenceKeys.projectedValue.identifier
                    if let graph = preferenceBridge.viewGraph {
                        graph.graphInvalidation(from: identifier)
                    }
                }
            }
            
            // <+420>
            if x23 {
                for feature in self.features {
                    if (feature.flags & 1) != 0 {
                        feature.update(graph: self)
                        feature.flags &= 0xfffffffe
                    }
                }
            }
            
            if x21 {
                sizeThatFitsObservers.notify()
            }
        }
        
        update(x29_51, false, sp_18, x29_52)
        self.mainUpdates &-= 1
    }
    
    func updateOutputsAsync(at timestamp: Time) -> (list: DisplayList, version: DisplayList.Version)? {
        /*
         self -> x20 -> x21
         return pointer -> x8 -> x19
         */
        self.beginNextUpdate(at: timestamp)
        
        guard
            let rootDisplayListAttribute = self.$rootDisplayList,
            !rootDisplayListAttribute.valueState.contains([.unknown0, .unknown4]),
            let hostPreferenceValuesAttribute = self.hostPreferenceValues.attribute,
            !hostPreferenceValuesAttribute.valueState.contains([.unknown0, .unknown4])
        else {
            return nil
        }
        
        if !self.sizeThatFitsObservers.store.isEmpty {
            guard
                let rootLayoutComputerAttribute = self.$rootLayoutComputer,
                !rootLayoutComputerAttribute.valueState.contains([.unknown0, .unknown4])
            else {
                return nil
            }
        }
        
        // <+216>
        for feature in self.features {
            guard let allowsAsyncUpdate = feature.allowsAsyncUpdate(graph: self) else {
                feature.flags |= 2
                continue
            }
            
            feature.flags &= 0xfffffffd
            
            if !allowsAsyncUpdate {
                return nil
            }
        }
        
        var result: (list: DisplayList, version: DisplayList.Version)? = nil
        
        self.data.graph!.withMainThreadHandler { handler in
            // $s7SwiftUI9ViewGraphC18updateOutputsAsync2atAA11DisplayListV4list_AG7VersionV7versiontSgAA4TimeV_tFyyyXEXEfU_
            Update.syncMain(handler)
        } do: {
            // $s7SwiftUI9ViewGraphC18updateOutputsAsync2atAA11DisplayListV4list_AG7VersionV7versiontSgAA4TimeV_tFyyXEfU0_TA
            /*
             self -> x0 -> x21
             result -> x1 -> x29 - 0xe0
             */
            var x290xc8 = false
            var x23 = false
            var x290xd0 = false
            var x290xd4 = false
            var w19 = false
            var w27 = false
            var x28 = 0
            
            while true {
                self.runTransaction(
                    nil,
                    do: {
                        // noop
                    },
                    id: nil
                )
                
                if self.updatePreferences() {
                    w27 = true
                    x290xc8 = w27
                }
                
                // <+252>
                if self.sizeThatFitsObservers.needsUpdate(graph: self) {
                    x290xd4 = true
                    x290xd0 = true
                }
                
                // <+312>
                for feature in self.features {
                    if (feature.flags & 2) != 0 {
                        continue
                    }
                    
                    if (feature.flags & 1) != 0 {
                        w19 = true
                        x23 = true
                        continue
                    }
                    
                    if feature.needsUpdate(graph: self) {
                        feature.flags |= 1
                        w19 = true
                        x23 = true
                    }
                }
                
                // <+448>
                x28 &+= 1
                let isDirtry = self.data.globalSubgraph.isDirty(1)
                
                if x28 == 8 {
                    break
                }
                
                if isDirtry {
                    continue
                } else {
                    break
                }
            }
            
            // <+476>
            let shouldUpdate = (w27 || w19 || x290xd4)
            let x26 = x290xd0
            let x24 = x290xc8
            
            if shouldUpdate {
                let update: () -> Void = {
                    /*
                     x23 -> x0 -> x23
                     self -> x1 -> x19
                     true -> w2 -> w22
                     x24 -> x3 -> x24
                     x26 -> x4 -> x21
                     */
                    if x23 {
                        // <+84>
                        for feature in self.features {
                            if feature.flags & 2 != 0 {
                                continue
                            }
                            
                            if feature.flags & 1 == 0 {
                                continue
                            }
                            
                            feature.outputsDidChange(graph: self)
                        }
                    }
                    
                    // <+220>
                    if x24 {
                        if let delegate = self.delegate {
                            delegate.preferencesDidChange()
                        }
                        
                        // <+316>
                        if let preferenceBridge = self._preferenceBridge {
                            let w20 = self.data.$hostPreferenceKeys
                            if let viewGraph = preferenceBridge.viewGraph {
                                viewGraph.graphInvalidation(from: w20.identifier)
                            }
                        }
                    }
                    
                    // <+420>
                    if x23 {
                        for feature in self.features {
                            if feature.flags & 2 != 0 {
                                continue
                            }
                            
                            if feature.flags & 1 == 0 {
                                continue
                            }
                            
                            feature.update(graph: self)
                            feature.flags &= 0xfffffffe
                        }
                    }
                    
                    // <+600>
                    if x26 {
                        self.sizeThatFitsObservers.notify()
                    }
                }
                
                Update.syncMain {
                    update()
                }
                
                self.mainUpdates &-= 1
            }
            
            // <+792>
            result = self.rootDisplayList ?? (DisplayList(), DisplayList.Version())
        }
        
        return result!
    }
    
    func updateGraphPhase(oldParentPhase: _GraphInputs.Phase?, newParentPhase: _GraphInputs.Phase) {
        /*
         oldParentPhase = w23
         newParentPhase = w22
         */
        guard let oldParentPhase else {
            // <+52>
            data.phase = newParentPhase
            return
        }
        
        if abs(Int(newParentPhase.resetSeed) - Int(oldParentPhase.resetSeed)) >= 1 {
            // <+112>
            data.phase.resetSeed &+= 1
            
            if let delegate {
                delegate.graphDidChange()
            }
        }
        
        // <+264>
        if (oldParentPhase.isInserted != newParentPhase.isInserted) {
            data.phase.isBeingRemoved = newParentPhase.isBeingRemoved
        }
        
        // <+364>
    }
    
    func updatePreferenceBridge(environment: EnvironmentValues, deferredUpdate: @escaping () -> Void) {
        /*
         self = x23
         environment = x20, x21
         deferredUpdate = x22
         */
        // x21
        guard let preferenceBridge_1 = environment.preferenceBridge else {
            return
        }
        
        if
            let preferenceBridge_2 = _preferenceBridge,
            preferenceBridge_1 === preferenceBridge_2
        {
            // <+300>
        } else {
            // <+148>
            if GraphHost.isUpdating {
                // <+184>
                Update.enqueueAction(reason: nil, deferredUpdate)
            } else {
                // <+268>
                self.setPreferenceBridge(to: preferenceBridge_1, isInvalidating: false)
            }
        }
    }
    
    @_spi(Internal) public override func instantiateOutputs() {
        let outputs = data.rootSubgraph.apply {
            // self = x22
            // x29 - 0x80
            let original = _ViewInputs(
                data.inputs,
                position: $position,
                size: $dimensions,
                transform: _transform,
                containerPosition: $zeroPoint,
                hostPreferenceKeys: data.$hostPreferenceKeys
            )
            // x29 - 0xe0
            var inputs = original
            
            // w27
            let requestedOutputs = requestedOutputs
            
            if requestedOutputs.contains(.layout) {
                // <+176>
                inputs.requestsLayoutComputer = true
                inputs.needsGeometry = true
                inputs.containerSize = _containerSize
            }
            
            // <+200>
            inputs.preferences.add(HostPreferencesKey.self)
            
            // <+408>
            if requestedOutputs.contains(.displayList) {
                unsafe inputs.preferences.add(DisplayList.Key.self)
            }
            
            // <+600>
            if requestedOutputs.contains(.viewResponders) {
                inputs.preferences.add(ViewRespondersKey.self)
            }
            
            // <+792>
            if let preferenceBridge = _preferenceBridge {
                preferenceBridge.wrapInputs(&inputs)
            }
            
            _ViewDebug.initialize(inputs: &inputs)
            
            if inputs.needsGeometry {
                inputs.makeRootMatchedGeometryScope()
            }
            
            if inputs.base.options.contains(.needsStableDisplayListIDs) {
                // <+1560>
                inputs.base.pushStableType(rootViewType)
            }
            
            // <+980>
            $rootGeometry.mutateBody(as: RootGeometry.self, invalidating: true) { geometry in
                geometry.$layoutDirection = inputs.layoutDirection
            }
            
            for feature in self.features {
                feature.modifyViewInputs(inputs: &inputs, graph: self)
            }
            
            var outputs = makeRootView(rootView, inputs)
            
            for feature in self.features {
                feature.modifyViewOutputs(outputs: &outputs, inputs: inputs, graph: self)
            }
            
            return outputs
        }
        
        // <+148>
        $rootGeometry.mutateBody(as: RootGeometry.self, invalidating: true) { geometry in
            geometry.$childLayoutComputer = outputs.layoutComputer
        }
        
        if
            requestedOutputs.contains(.displayList),
            let displayList: Attribute<DisplayList> = unsafe outputs.preferences[DisplayList.Key.self] // x25
        {
            // <+256>
            self._rootDisplayList = data.rootSubgraph.apply {
                let attribute = Attribute(RootDisplayList(content: displayList, time: data.$time))
                return WeakAttribute(attribute)
            }
        }
        
        // <+448>
        if requestedOutputs.contains(.viewResponders) {
            let value: Attribute<[ViewResponder]>? = outputs.preferences[ViewRespondersKey.self]
            self.$rootResponders = value
        }
        
        // <+504>
        if requestedOutputs.contains(.layout) {
            self._rootLayoutComputer = WeakAttribute(outputs.layoutComputer)
        }
        
        // <+524>
        let preferenceValues: Attribute<PreferenceValues>? = outputs.preferences[HostPreferencesKey.self]
        self.hostPreferenceValues = WeakAttribute(preferenceValues)
        self.makePreferenceOutlets(outputs: outputs)
    }
    
    public override func uninstantiateOutputs() {
        // self -> x20 -> x19
        self.removePreferenceOutlets(isInvalidating: false)
        
        for feature in self.features {
            feature.uninstantiate(graph: self)
        }
        
        // <+144>
        self.$rootGeometry.mutateBody(as: RootGeometry.self, invalidating: true) { rootGeometry in
            // $sSo11AGAttributea14AttributeGraphE10mutateBody2as12invalidating_yxm_SbyxzXEtlFySvXEfU_7SwiftUI12RootGeometryV_Tg503$s7h7UI9Viewc31C20uninstantiateOutputsyyFyAA12jK7VzXEfU_Tf3npf_n
            rootGeometry.$childLayoutComputer = nil
            rootGeometry.$layoutDirection = nil
        }
        
        self._rootLayoutComputer = WeakAttribute()
        self._rootResponders = WeakAttribute()
        self._rootDisplayList = WeakAttribute()
        self.hostPreferenceValues = WeakAttribute()
    }
    
    fileprivate var rootViewInsets: EdgeInsets {
        let insets = self.safeAreaInsets
        // inlined
        var result = insets.combined(layoutDirection: nil)
        result.xFlipIfRightToLeft { self.environment.layoutDirection }
        return result
    }
    
    func setSize(_ size: ViewSize) {
        guard $proposedSize.setValue(size) else {
            return
        }
        
        if let delegate {
            delegate.graphDidChange()
        }
    }
    
    fileprivate func setPreferenceBridge(to bridge: PreferenceBridge?, isInvalidating: Bool) {
        /*
         self = x19
         bridge = x21
         isInvalidating = x22
         */
        guard _preferenceBridge !== bridge else {
            return
        }
        
        self.removePreferenceOutlets(isInvalidating: isInvalidating)
        self._preferenceBridge = nil
        
        if self.isInstantiated {
            self.uninstantiate(immediately: isInvalidating)
        }
        
        // <+136>
        self._preferenceBridge = bridge
        
        if let preferenceBridge = self._preferenceBridge {
            preferenceBridge.addChild(self)
        }
        
        self.updateRemovedState()
    }
    
    private func beginNextUpdate(at timestamp: Time) {
        if data.time != timestamp {
            data.time = timestamp
            nextUpdate.views = ViewGraph.NextUpdate()
        }
        
        data.updateSeed &+= 1
        mainUpdates = Int(bitPattern: data.graph!.counter(options: [.unknown1, .unknown3]))
    }
    
    fileprivate func makePreferenceOutlets(outputs: _ViewOutputs) {
        /*
         self = x21
         outputs = x22
         */
        // x19
        guard let preferenceBridge = _preferenceBridge else {
            return
        }
        
        // x29 - 0xf4
        let debugProperties = outputs.preferences.debugProperties
        for preference in preferenceBridge.requestedPreferences {
            guard let attribute = outputs.preferences[anyKey: preference] else {
                continue
            }
            
            if !self.data.isHiddenForReuse {
                preferenceBridge.addValue(attribute, for: preference)
            }
            
            self.bridgedPreferences.append((preference, attribute))
        }
        
        // <+412>
        guard
            !self.data.isHiddenForReuse,
            let hostPreference = outputs.preferences[HostPreferencesKey.self]
        else {
            return
        }
        
        // <+452>
        // w22
        let weakAttribute = WeakAttribute(hostPreference)
        // w20
        let hostPreferenceKeys = self.data.$hostPreferenceKeys
        
        // x21
        guard
            let viewGraph = preferenceBridge.viewGraph,
            let hostPreferencesCombiner = preferenceBridge.$hostPreferencesCombiner
        else {
            return
        }
        
        hostPreferencesCombiner.mutateBody(as: HostPreferencesCombiner.self, invalidating: true) { combiner in
            // $s7SwiftUI16PreferenceBridgeC13addHostValues_3fory14AttributeGraph04WeakI0VyAA0cG0VG_AF0I0VyAA0C4KeysVGtFyAA0F19PreferencesCombinerVzXEfU_TA.56
            /*
             combiner -> x0
             hostPreferenceKeys -> x1
             weakAttribute -> x2
             */
            combiner.addChild(keys: hostPreferenceKeys, values: weakAttribute)
        }
        
        viewGraph.graphInvalidation(from: hostPreferenceKeys.identifier)
    }
    
    func setSafeAreaInsets(_ elements: [SafeAreaInsets.Element]) -> Bool {
        /*
         elements = x21
         */
        let changed = $safeAreaInsets.setValue(_SafeAreaInsetsModifier(elements: elements, nextInsets: nil))
        guard changed else {
            return false
        }
        
        if let delegate {
            delegate.graphDidChange()
        }
        
        return true
    }
    
    package subscript<T : ViewGraphFeature>(_ type: T.Type) -> UnsafeMutablePointer<T>? {
        return unsafe features[type]
    }
    
    private func removePreferenceOutlets(isInvalidating: Bool) {
        /*
         self -> x20
         isInvalidating -> w0 -> w19
         */
        // x21
        guard let preferenceBridge = _preferenceBridge else {
            return
        }
        
        if !self.bridgedPreferences.isEmpty {
            // <+84>
            assertUnimplemented()
        }
        
        // <+524>
        self.bridgedPreferences = []
        // <+544>
        preferenceBridge.removeHostValues(for: self.data.$hostPreferenceKeys, isInvalidating: isInvalidating)
        preferenceBridge.removeChild(self)
    }
    
    package var viewGraphInputs: _GraphInputs {
        // return register -> x19
        // sp + 0x90
        var copy_1 = data.inputs
        
        guard let preferenceBridge = _preferenceBridge else {
            return copy_1
        }
        
        copy_1.customInputs = preferenceBridge.bridgedViewInputs
        return copy_1
    }
    
    package func observeVolumeResizeProposal(_ size: _ProposedSize3D) {
        if let feature = self.features[ContentSizedSceneFeature<VolumeThatFitsMeasurer>.self] {
            // <+224>
            if let resize = Log.resize {
                resize.log(level: .debug, "Observe \(ResizeLogs.proposal(size))")
            }
            
            // <+772>
            feature.pointee.$sizesForProposals.mutateBody(as: SizeThatFitsRule<VolumeThatFitsMeasurer>.self, invalidating: true) { rule in
                // $s7SwiftUI24ContentSizedSceneFeatureV11addObserver3fory8ProposalQz_tFyAA16SizeThatFitsRuleVyxGzXEfU_AA06VolumelM8MeasurerV_TG5TA
                rule.proposals.insert(size)
            }
        } else {
            // <+360>
            if let resize = Log.resize {
                resize.log(level: .error, "Missing ContentSizedVolumeFeature")
            }
        }
    }
    
    package func stopObservingVolumeResizeProposal(_ size: _ProposedSize3D) {
        if let feature = self.features[ContentSizedSceneFeature<VolumeThatFitsMeasurer>.self] {
            // <+224>
            if let resize = Log.resize {
                resize.log(level: .debug, "Remove \(ResizeLogs.proposal(size))")
            }
            
            // <+772>
            feature.pointee.$sizesForProposals.mutateBody(as: SizeThatFitsRule<VolumeThatFitsMeasurer>.self, invalidating: true) { rule in
                // $s7SwiftUI24ContentSizedSceneFeatureV13stopObserving8proposaly8ProposalQz_tFyAA16SizeThatFitsRuleVyxGzXEfU_AA06VolumelM8MeasurerV_TG5TA
                rule.proposals.remove(size)
            }
        } else {
            // <+360>
            if let resize = Log.resize {
                resize.log(level: .error, "Missing ContentSizedVolumeFeature")
            }
        }
    }
    
    package func observeWindowResizeProposal(_ size: _ProposedSize) {
        if let feature = unsafe self.features[ContentSizedSceneFeature<SizeThatFitsMeasurer>.self] {
            // <+208>
            if let resize = Log.resize {
                resize.log(level: .debug, "Observe \(ResizeLogs.proposal(size))")
            }
            
            // <+740>
            unsafe feature.pointee.$sizesForProposals.mutateBody(as: SizeThatFitsRule<SizeThatFitsMeasurer>.self, invalidating: true) { rule in
                // $s7SwiftUI24ContentSizedSceneFeatureV11addObserver3fory8ProposalQz_tFyAA16SizeThatFitsRuleVyxGzXEfU_AA0klM8MeasurerV_TG5TA
                rule.proposals.insert(size)
            }
        } else {
            // <+344>
            if let resize = Log.resize {
                resize.log(level: .error, "Missing ContentSizedWindowFeature")
            }
        }
    }
    
    package func stopObservingWindowResizeProposal(_ size: _ProposedSize) {
        if let feature = unsafe self.features[ContentSizedSceneFeature<SizeThatFitsMeasurer>.self] {
            // <+208>
            if let resize = Log.resize {
                resize.log(level: .debug, "Remove \(ResizeLogs.proposal(size))")
            }
            
            // <+740>
            unsafe feature.pointee.$sizesForProposals.mutateBody(as: SizeThatFitsRule<SizeThatFitsMeasurer>.self, invalidating: true) { rule in
                // $s7SwiftUI24ContentSizedSceneFeatureV13stopObserving8proposaly8ProposalQz_tFyAA16SizeThatFitsRuleVyxGzXEfU_AA0klM8MeasurerV_TG5TA
                rule.proposals.remove(size)
            }
        } else {
            // <+344>
            if let resize = Log.resize {
                resize.log(level: .error, "Missing ContentSizedWindowFeature")
            }
        }
    }
    
    package func sizeThatFits(_ size: _ProposedSize) -> CGSize {
        guard self.requestedOutputs.contains(.layout) else {
            fatalError("Cannot fetch layout computer without layout output")
        }
        
        self.instantiateIfNeeded()
        return ViewGraph.sizeThatFits(size, layoutComputer: self.rootLayoutComputer, insets: self.rootViewInsets)
    }
    
    package func depthThatFits(_ size: _ProposedSize3D) -> CGFloat {
        guard self.requestedOutputs.contains(.layout) else {
            fatalError("Cannot fetch layout computer without layout output")
        }
        
        self.instantiateIfNeeded()
        return ViewGraph.depthThatFits(size, layoutComputer: self.rootLayoutComputer, insets: self.rootViewInsets)
    }
    
    static func sizeThatFits(_ size: _ProposedSize, layoutComputer: LayoutComputer?, insets: EdgeInsets) -> CGSize {
        var d0 = insets.top
        var d1 = insets.leading
        var d2 = insets.bottom
        let d3 = insets.trailing
        let d8 = d0
        let d10 = d1
        let d11 = d2
        let d9 = d3
        
        // layoutComputer -> x20
        let w19: UInt8
        var d12: CGFloat
        if let _d12 = size.width {
            w19 = 0
            d0 = d10 + d9
            d0 = _d12 - d0
            d1 = 0
            d12 = (d0 >= 0) ? d0 : d1
        } else {
            w19 = 1
            d12 = 0
        }
        
        // <+108>
        let w21: UInt8
        var d14 = size.height ?? 0
        let d13: CGFloat
        
        if size.height != nil {
            // <+252>
            w21 = 0
            d0 = d8 + d11
            d0 = d14 - d0
            d1 = 0
            d14 = (d0 >= 0) ? d0 : d1
        } else {
            w21 = 1
        }
        
        if let layoutComputer {
            // <+128>
            let size = layoutComputer.sizeThatFits(_ProposedSize(width: (w19 == 1) ? nil : d12, height: (w21 == 1) ? nil : d14))
            d0 = size.width
            d1 = size.height
            d13 = d0
            d12 = d1
            // <+300>
        } else {
            // <+280>
            d13 = (w19 == 1) ? 10 : d12
            d12 = (w21 == 1) ? 10 : d14
            // <+300>
        }
        
        d1 = -d11
        d0 = -d9
        d0 = d0 - d10
        d0 = d13 - d0
        d2 = 0
        d0 = (d0 >= 0) ? d0 : d2
        d1 = d1 - d8
        d1 = d12 - d1
        d1 = (d1 >= 0) ? d1 : d2
        
        return CGSize(width: d0, height: d1)
    }
    
    static func depthThatFits(_ size: _ProposedSize3D, layoutComputer: LayoutComputer?, insets: EdgeInsets) -> CGFloat {
        var d0 = insets.top
        var d1 = insets.leading
        var d2 = insets.bottom
        var d3 = insets.trailing
        
        var d8 = size.width ?? 0
        let x9 = size.depth ?? 0
        let w10: UInt8
        if let width = size.width {
            // <+64>
            w10 = 0
            d1 = d1 + d3
            d1 = d8 - d1
            d3 = 0
            d1 = (d1 >= 0) ? d1 : d3
            // <+88>
        } else {
            // <+52>
            w10 = 1
            d1 = d8
            // <+88>
        }
        
        // <+88>
        let d9 = size.height ?? 0
        let w11: UInt8
        if let height = size.height {
            // <+116>
            w11 = 0
            d0 = d0 + d2
            d0 = d9 - d0
            d2 = 0
            d0 = (d0 >= 0) ? d0 : d2
            // <+140>
        } else {
            // <+104>
            w11 = 1
            d0 = d9
            // <+140>
        }
        
        // <+140>
        let d10 = x9
        
        if let layoutComputer {
            // <+152>
            d2 = 0
            d2 = (d10 >= 0) ? d10 : d2
            let w13 = (size.depth == nil)
            let x12 = d2
            let x9 = (size.depth == nil) ? x9 : x12
            d0 = layoutComputer.depthThatFits(_ProposedSize3D(width: (w10 == 1) ? nil : d1, height: (w11 == 1) ? nil : d0, depth: w13 ? nil : x9))
            d8 = d0
            // <+312>
        } else {
            // <+248>
            let defaultSize = _ProposedSize3D.defaultSize
            d0 = defaultSize.width
            d1 = defaultSize.height
            d2 = defaultSize.depth
            
            d0 = (size.width == nil) ? d0 : d8
            d1 = (size.height == nil) ? d1 : d9
            d2 = (size.depth == nil) ? d2 : d10
            let size = Size3D(width: d0, height: d1, depth: d2)
            d8 = size.depth
        }
        
        // <+312>
        return d8
    }
}

extension ViewGraph {
    package struct Outputs : OptionSet {
        package let rawValue: UInt8
        
        package init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
        
        package static var displayList: Outputs {
            return Outputs(rawValue: 1 << 0)
        }
        
        package static var platformItemList: Outputs {
            return Outputs(rawValue: 1 << 1)
        }
        
        package static var viewResponders: Outputs {
            return Outputs(rawValue: 1 << 2)
        }
        
        package static var layout: Outputs {
            return Outputs(rawValue: 1 << 4)
        }
        
        package static var focus: Outputs {
            return Outputs(rawValue: 1 << 5)
        }
        
        package static var all: Outputs {
            return Outputs(rawValue: .max)
        }
        
        package static var defaults: Outputs {
            return [.displayList, .viewResponders, .layout, .focus]
        }
    }
}

extension ViewGraph {
    package struct NextUpdate {
        var time: Time = .infinity // 0x0
        private var _interval: TimeInterval = .infinity // 0x8
        private var _defaultIntervalWasRequested: Bool = false // 0x10
        private(set) var reasons: Set<UInt32> = [] // 0x18
        
        var interval: TimeInterval {
            return _interval.isFinite ? _interval : 0
        }
        
        init() {}
        
        mutating func interval(_ time: Double, reason: UInt32?) {
            var d0 = time
            
            let flag: Bool // true -> <+68> / false -> <+100>
            if d0 != 0 {
                // <+40>
                let d1 = self._interval
                d0 = (d0 < d1) ? d0 : d1
                self._interval = d0
                
                if self._defaultIntervalWasRequested {
                    // <+68>
                    flag = true
                } else {
                    // <+100>
                    flag = false
                }
            } else {
                self._defaultIntervalWasRequested = true
                // <+68>
                flag = true
            }
            
            if flag {
                // <+68>
                d0 = self._interval
                let d1 = (1.0 / 60.0)
                
                if d0 > d1 {
                    self._interval = .infinity
                    // <+100>
                }
            }
            
            // <+100>
            if let reason {
                self.reasons.insert(reason)
            }
        }
        
        package mutating func at(_ time: Time) {
            if !(time < self.time) {
            } else {
                self.time = time
            }
        }
    }
}

extension ViewGraph {
    // 원래 없음
    var rootDepthTransform: RootDepthTransform {
        return RootDepthTransform(
            transform: _transform,
            layoutDirection: OptionalAttribute(),
            proposedSize: _proposedSize,
            safeAreaInsets: OptionalAttribute($safeAreaInsets),
            childLayoutComputer: OptionalAttribute()
        )
    }
}

extension ViewGraph : ViewGraphRenderHost {
    func renderDisplayList(_ displayList: DisplayList, asynchronously: Bool, time: Time, nextTime: Time, targetTimestamp: Time?, version: DisplayList.Version, maxVersion: DisplayList.Version) -> Time {
        /*
         asynchronously = x25
         result pointer = x24
         displayList = ((x29 - 0x100) & (x29 - 0xf4) & w23)
         time = d8
         nextTime = d9
         targetTimestamp = x27 (value) / w28 (case)
         version = x21
         maxVersion = x19
         */
        // x29 = sp + 0x70
        // x22
        guard let delegate else {
            return Time(seconds: .infinity)
        }
        
        // <+140>
        
        // w23(displayList.properties) = (x29 - 0x14 - 0x100)
        // x21(version) = (x29 - 0x10 - 0x100)
        // x19(maxVersion) = (x29 = 0x8 - 0x100)
        
        guard
            // x21
            let renderDelegate = delegate.as(ViewGraphRenderDelegate.self),
            // x23
            let viewRenderer = delegate.as(DisplayList.ViewRenderer.self)
        else {
            return Time(seconds: .infinity)
        }
        
        let casted = unsafe _unsafeReferenceCast(
            renderDelegate, to: (ViewGraphRenderDelegate & Sendable).self
        )
        
        @MainActor func renderOnMainThread() -> Time {
            var context = ViewGraphRenderContext(contentsScale: 0, opaqueBackground: false)
            casted.updateRenderContext(&context)
            CustomEventTrace.animationTick(onMain: true, time: time)
            
            let renderingRootView = casted.renderingRootView
            return casted.withMainThreadRender(wasAsync: asynchronously) { [displayList] in
                // $s7SwiftUI9ViewGraphC17renderDisplayList_14asynchronously4time8nextTime15targetTimestamp7version10maxVersionAA0K0VAA0fG0V_SbA3LSgAN0P0VAQtF0E12OnMainThreadL_ALyFALyXEfU_
                // inlined
                let environment = DisplayList.ViewRenderer.Environment(contentsScale: context.contentsScale)
                return viewRenderer.render(rootView: renderingRootView, from: displayList, time: time, nextTime: nextTime, version: version, maxVersion: maxVersion, environment: environment)
            }
        }
        
        // <+276>
        if asynchronously {
            CustomEventTrace.animationTick(onMain: false, time: time)
            if
                !viewRenderer.configChanged,
                let renderer = viewRenderer.renderer
            {
                // x29 - 0xa8
                let renderAsyncTime = renderer.renderAsync(to: displayList, time: time, targetTimestamp: targetTimestamp, version: version, maxVersion: maxVersion)
                // d10
                if let renderAsyncTime {
                    // <+1832>
                    // d9
                    let d9: Time
                    if nextTime < renderAsyncTime {
                        d9 = nextTime
                    } else {
                        d9 = renderAsyncTime
                    }
                    
                    let interval = d9 - time
                    let d10 = viewRenderer.configuration.minFrameInterval
                    let d0: Double
                    if d10 <= interval {
                        d0 = interval
                    } else {
                        d0 = d10
                    }
                    return time + d0
                }
            }
            
            // <+552>
            var nextTime = nextTime
            Update.syncMain { @MainActor in
                nextTime = renderOnMainThread()
            }
            return nextTime
        } else {
            // <+1164>
            var renderedTime = nextTime
            Update.syncMain { @MainActor in
                renderedTime = renderOnMainThread()
            }
            return renderedTime
        }
    }
}

fileprivate struct RootTransform : Rule {
    var value: ViewTransform {
        if
            let delegate = ViewGraph.current.delegate,
            let provider = delegate.as(RootTransformProvider.self)
        {
            return provider.rootTransform()
        } else {
            return ViewTransform()
        }
    }
}

package protocol ViewGraphFeature {
    mutating func modifyViewInputs(inputs: inout _ViewInputs, graph: ViewGraph)
    mutating func modifyViewOutputs(outputs: inout _ViewOutputs, inputs: _ViewInputs, graph: ViewGraph)
    mutating func uninstantiate(graph: ViewGraph)
    mutating func isHiddenForReuseDidChange(graph: ViewGraph)
    func allowsAsyncUpdate(graph: ViewGraph) -> Bool?
    nonisolated mutating func needsUpdate(graph: ViewGraph) -> Bool
    mutating func update(graph: ViewGraph)
    mutating func outputsDidChange(graph: ViewGraph)
}

extension ViewGraphFeature {
    package func modifyViewOutputs(outputs: inout _ViewOutputs, inputs: _ViewInputs, graph: ViewGraph) {
        // noop
    }
    
    package func uninstantiate(graph: ViewGraph) {
        // noop
    }
    
    package func isHiddenForReuseDidChange(graph: ViewGraph) {
        // noop
    }
    
    package func allowsAsyncUpdate(graph: ViewGraph) -> Bool? {
        return true
    }
    
    package nonisolated func needsUpdate(graph: ViewGraph) -> Bool {
        return false
    }
    
    package func update(graph: ViewGraph) {
        // noop
    }
    
    package func modifyViewInputs(inputs: inout _ViewInputs, graph: ViewGraph) {
        // noop
    }
    
    package func outputsDidChange(graph: ViewGraph) {
        // noop
    }
}

package struct ViewGraphGeometryObservers<T : ViewGraphGeometryMeasurer> {
    fileprivate private(set) var store: [T.Proposal: ViewGraphGeometryObservers<T>.Observer] = [:]
    
    package mutating func addObserver(
        for proposal: T.Proposal,
        exclusive: Bool = true,
        callback: @escaping (T.Size, T.Size) -> Void
    ) {
        /*
         sself -> x20 -> x29 - 0x60
         proposal -> x0 -> x28
         exclusive -> w1 -> w19
         callback -> x2/x3 -> x29 - 0x68 / x21
         */
        // <+132>
        if exclusive {
            self.removeAll()
        }
        
        self.store[proposal] = ViewGraphGeometryObservers<T>.Observer(callback: callback)
    }
    
    package mutating func stopObserving(proposal: T.Proposal) {
        self.store.removeValue(forKey: proposal)
    }
    
    mutating func removeAll() {
        self.store.removeAll(keepingCapacity: false)
    }
    
    func resetObserver(for proposal: T.Proposal) {
        assertUnimplemented()
    }
}

extension ViewGraphGeometryObservers {
    fileprivate final class Observer {
        var storage: ViewGraphGeometryObservers.Observer.Storage
        let callback: (T.Size, T.Size) -> Void
        
        init(callback: @escaping (T.Size, T.Size) -> Void) {
            self.storage = .none
            self.callback = callback
        }
        
        func reset() -> Bool {
            storage = .invalid
            return true
        }
    }
}

extension ViewGraphGeometryObservers.Observer {
    fileprivate enum Storage {
        case value(T.Size)
        case pending(T.Size, T.Size)
        case none
        case invalid
    }
}

package protocol ViewGraphGeometryMeasurer {
    associatedtype Proposal : Hashable
    associatedtype Size : Equatable
    
    static func measure(given: Proposal, in graph: ViewGraph) -> Size
    static func measure(proposal: Proposal, layoutComputer: LayoutComputer, insets: EdgeInsets) -> Size
    static var invalidValue: Size { get }
}

extension ViewGraphGeometryObservers where T == SizeThatFitsMeasurer {
    nonisolated func needsUpdate(graph: ViewGraph) -> Bool {
        // <+64>
        guard !graph.data.isHiddenForReuse else {
            return false
        }
        
        guard !store.isEmpty else {
            return false
        }
        
        // <+132>
        // <+172>
        // sp + 0xc
        var needsUpdate = false
        
        // <+280>
        for size in store.keys {
            // <+332>
            guard graph.requestedOutputs.contains(.layout) else {
                fatalError("Cannot fetch layout computer without layout output")
            }
            
            // <+348>
            graph.instantiateIfNeeded()
            
            // <+404>
            // (d9, d8)
            let sizeThatFits = ViewGraph.sizeThatFits(
                size,
                layoutComputer: graph.rootLayoutComputer,
                insets: graph.rootViewInsets
            )
            
            // <+440>
            let observer = store[size]!
            let currentSize: CGSize
            
            // <+504>
            switch observer.storage {
            case .value(let size):
                // <+548>
                currentSize = size
            case .pending(let size, _):
                // <+524>
                if sizeThatFits == size {
                    // <+220>
                    observer.storage = .value(sizeThatFits)
                    continue
                }
                
                currentSize = size
            case .none:
                // <+588>
                let invalidValue = SizeThatFitsMeasurer.invalidValue
                // <+620>
                observer.storage = .pending(invalidValue, sizeThatFits)
                // <+636>
                needsUpdate = true
                continue
            case .invalid:
                // <+200>
                // <+220>
                observer.storage = .value(sizeThatFits)
                continue
            }
            
            if sizeThatFits != currentSize {
                // <+568>
                store[size]!.storage = .pending(currentSize, sizeThatFits)
                // <+636>
                needsUpdate = true
            }
        }
        
        // <+708>
        return needsUpdate
    }
    
    func notify() {
        for proposal in self.store.keys {
            let observer = self.store[proposal]!
            
            switch observer.storage {
            case .pending(let old, let new):
                if old != new {
                    observer.callback(old, new)
                }
                observer.storage = .value(new)
            case .value, .none, .invalid:
                break
            }
        }
    }
}

extension ViewGraphGeometryObservers where T == VolumeThatFitsMeasurer {
    nonisolated mutating func needsUpdate(graph: ViewGraph) -> Bool {
        // <+68>
        guard !graph.data.isHiddenForReuse else {
            return false
        }
        
        guard !store.isEmpty else {
            return false
        }
        
        // <+188>
        var needsUpdate = false
        
        // <+284>
        for size in store.keys {
            // <+336>
            // d10, d9
            let measuredSize = VolumeThatFitsMeasurer.measure(
                given: size,
                in: graph
            )
            
            // <+788>
            let observer = store[size]!
            let currentSize: Size3D
            // <+852>
            switch observer.storage {
            case .value(let size):
                // <+908>
                currentSize = size
            case .pending(let size, _):
                // <+876>
                if measuredSize == size {
                    // <+1000>
                    observer.storage = .value(measuredSize)
                    continue
                }
                currentSize = size
            case .none:
                // <+1024>
                let invalidValue = VolumeThatFitsMeasurer.invalidValue
                // <+1056>
                observer.storage = .pending(invalidValue, measuredSize)
                // <+1088>
                needsUpdate = true
                continue
            case .invalid:
                // <+956>
                // <+1000>
                observer.storage = .value(measuredSize)
                continue
            }
            
            if measuredSize != currentSize {
                // <+936>
                store[size]!.storage = .pending(currentSize, measuredSize)
                // <+1088>
                needsUpdate = true
            }
        }
        
        // <+1164>
        return needsUpdate
    }
    
    func notify() {
        for proposal in self.store.keys {
            let observer = self.store[proposal]!
            
            switch observer.storage {
            case .pending(let old, let new):
                if old != new {
                    observer.callback(old, new)
                }
                observer.storage = .value(new)
            case .value, .none, .invalid:
                break
            }
        }
    }
}

package protocol ViewGraphRenderDelegate : AnyObject {
    var renderingRootView: AnyObject {
        get
    }
    
    func updateRenderContext(_ context: inout ViewGraphRenderContext)
    @MainActor func withMainThreadRender(wasAsync: Bool, _ body: @MainActor () -> Time) -> Time
    func renderIntervalForDisplayLink(timestamp: Time) -> Double
}

extension ViewGraphRenderDelegate {
    @MainActor package func withMainThreadRender(wasAsync: Bool, _ body: @MainActor () -> Time) -> Time {
        return body()
    }
    
    package func renderIntervalForDisplayLink(timestamp: Time) -> Double {
        assertUnimplemented()
    }
}

package struct ViewGraphRenderContext : Sendable {
    package var contentsScale: CGFloat
    package var opaqueBackground: Bool
}

fileprivate struct RootDisplayList : AsyncAttribute, Rule {
    @Attribute var content: DisplayList
    @Attribute var time: Time
    
    var value: (DisplayList, DisplayList.Version) {
        // $s14AttributeGraph0A0VyACyxGqd__c5ValueQyd__RszAA4RuleRd__lufcADSPyqd__GXEfU_ySv_So11AGAttributeatcyXEfU_ySv_AJtcfu_7SwiftUI11DisplayListV_AM7VersionVt_AK04RoothI033_7D9EDEF832940A362646A6E979F296C8LLVTt1g5
        let displayList = content
        let version = DisplayList.Version(forUpdate: ())
        
        displayList.applyViewGraphTransform(time: $time, version: version)
        
        return (displayList, version)
    }
}

extension ViewGraphHost {
    package func tearDown(delegate: ViewGraphRootValueUpdater) {
        delegate.invalidate()
        Update.ensure {
            let viewGraph = viewGraph
            viewGraph.setPreferenceBridge(to: nil, isInvalidating: false)
            viewGraph.invalidate()
        }
    }
}
