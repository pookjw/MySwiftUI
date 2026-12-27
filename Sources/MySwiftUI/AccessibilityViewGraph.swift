// F0D6FE3E66D6447B1F7FC2D6B4BA3CAB
@_spi(Internal) internal import MySwiftUICore
internal import AttributeGraph

struct AccessibilityViewGraph {
    private var relationshipScope: AccessibilityRelationshipScope? = nil
    @WeakAttribute private var rootNodes: AccessibilityNodeList?
    private var lastNodeVersion: DisplayList.Version = DisplayList.Version()
    private var nodesReadSinceLastUpdate: Bool = false
    @WeakAttribute private var hostPreferences: PreferenceValues?
    @OptionalAttribute private var accessibilityFocusStore: AccessibilityFocusStore?
    @OptionalAttribute private var accessibilityFocus: AccessibilityFocus?
    private var needsFocusUpdate: Bool = true
    private var focusStoreEnabled: Bool = false
    private var lastStoreVersion = DisplayList.Version()
    
    init(graph: ViewGraph) {
        let oldCurrent = Subgraph.current
        Subgraph.current = graph.globalSubgraph
        
        let accessibilityFocusStore: OptionalAttribute<AccessibilityFocusStore>
        let accessibilityFocus: OptionalAttribute<AccessibilityFocus>
        if graph.requestedOutputs.isSuperset(of: .focus) {
            accessibilityFocusStore = OptionalAttribute(Attribute(value: AccessibilityFocusStore()))
            accessibilityFocus = OptionalAttribute(Attribute(value: AccessibilityFocus()))
        } else {
            accessibilityFocusStore = OptionalAttribute()
            accessibilityFocus = OptionalAttribute()
        }
        self._accessibilityFocusStore = accessibilityFocusStore
        self._accessibilityFocus = accessibilityFocus
        
        Subgraph.current = oldCurrent
    }
    
    private var rootFocusStoreList: AccessibilityFocusStoreList? {
        assertUnimplemented()
    }
}

extension AccessibilityViewGraph : @preconcurrency ViewGraphFeature {
    mutating func modifyViewInputs(inputs: inout _ViewInputs, graph: ViewGraph) {
        // $s7SwiftUI22AccessibilityViewGraphV06modifyD6Inputs6inputs5graphyAA01_dG0Vz_AA0dE0CtF
        /*
         self = x19
         inputs = x25
         graph = x28
         */
        
        inputs.needsAccessibility = true
        inputs.preferences.add(AccessibilityNodesKey.self)
        inputs.textAccessibilityProvider = SwiftUITextAccessibilityProvider.self
        inputs.imageAccessibilityProvider = SwiftUIImageAccessibilityProvider.self
        inputs.privacyReductionAccessibilityProvider = SwiftUIPrivacyReductionAccessibilityProvider.self
        inputs.layoutAccessibilityProvider = SwiftUILayoutAccessibilityProvider.self
        inputs.gestureAccessibilityProvider = SwiftUIGestureAccessibilityProvider.self
        inputs.opacityAccessibilityProvider = SwiftUIOpacityAccessibilityProvider.self
        inputs.contentShapeAccessibilityProvider = SwiftUIContentShapeAccessibilityProvider.self
        inputs.allowsHitTestingAccessibilityProvider = SwiftUIAllowsHitTestingAccessibilityProvider.self
        inputs.hiddenAccessibilityProvider = SwiftUIHiddenAccessibilityProvider.self
        inputs.accessibilityPreferenceProvider = AccessibilityNodesKey.self
        inputs.customHoverEffectAccessibilityProvider = SwiftUICustomHoverEffectsAccessibilityProvider.self
        inputs.remoteEffectsAccessibilityProvider = SwiftUIRemoteEffectsAccessibilityProvider.self
        
        // <+436>
        if graph.requestedOutputs.isSuperset(of: .layout) {
            inputs.needsAccessibilityGeometry = true
            inputs.base.accessibilityCapturesViewResponders = true
        }
        
        // <+624>
        inputs.makeRootAccessibilityRelationshipScope()
        self.relationshipScope = unsafe inputs[AccessibilityRelationshipScope.self]
        
        // <+712>
        inputs.base.accessibilityFocusStore = _accessibilityFocusStore
        inputs.base.accessibilityFocus = _accessibilityFocus
        
        if graph.requestedOutputs.contains(.focus) && focusStoreEnabled && (graph.parentHost != nil) {
            graph.removePreference(AccessibilityFocusStoreList.Key.self)
            focusStoreEnabled = false
        }
    }
    
    @MainActor mutating func modifyViewOutputs(outputs: inout _ViewOutputs, inputs: _ViewInputs, graph: ViewGraph) {
        /*
         self = x19
         inputs = x20
         outputs = x22
         */
        // x23
        var copy = inputs
        copy.base.accessibilityCapturesViewResponders = false
        
        let nodeList = AccessibilityContainerModifier
            .makeResolvableTransform(
                inputs: copy,
                outputs: outputs,
                includeGeometry: true,
                for: AccessibilityContainerResolver<AccessibilityChildBehavior.Host>.self
            )
        
        outputs[AccessibilityNodesKey.self] = nodeList
        self._rootNodes = WeakAttribute(outputs[AccessibilityNodesKey.self])
        self._hostPreferences = WeakAttribute(outputs[HostPreferencesKey.self])
    }
    
    mutating func uninstantiate(graph: ViewGraph) {
        self._rootNodes = WeakAttribute()
        self._hostPreferences = WeakAttribute()
        self.relationshipScope = nil
    }
    
    nonisolated func allowsAsyncUpdate(graph: ViewGraph) -> Bool? {
        return nil
    }
    
    nonisolated mutating func needsUpdate(graph: ViewGraph) -> Bool {
        guard graph.accessibilityEnabled else {
            return false
        }
        
        let hasFocus = graph.requestedOutputs.isSuperset(of: .focus)
        if hasFocus {
            if !focusStoreEnabled {
                if graph.parentHost == nil {
                    graph.addPreference(AccessibilityFocusStoreList.Key.self)
                    focusStoreEnabled = true
                    return true
                }
            }
            if let rootFocusStoreList, lastStoreVersion != rootFocusStoreList.version {
                return true
            }
        }
        
        // <+664>
        
        if nodesReadSinceLastUpdate, let rootNodes, lastNodeVersion != rootNodes.version {
            return true
        }
        
        return hasFocus && needsFocusUpdate
    }
    
    func update(graph: ViewGraph) {
        assertUnimplemented()
    }
}

struct SwiftUITextAccessibilityProvider : TextAccessibilityProvider {
    static func makeView(content: StyledTextContentView, text: Text, resolved: ResolvedStyledText) -> some View {
        return AccessibilityStaticTextModifier<StyledTextContentView>(
            configuration: AccessibilityStaticTextModifier<StyledTextContentView>.Configuration(
                label: text,
                layoutProperties: resolved.layoutProperties,
                isDynamic: resolved.isDynamic,
                isEmpty: resolved.isEmpty
            )
        )
            .body(content: content)
            .modifier(
                AccessibilityLargeContentViewModifier<PlaceholderLargeContentView, Text>(
                    flags: PlaceholderLargeContentView(),
                    largeContentView: text
                )
            )
    }
}

struct SwiftUIImageAccessibilityProvider : ImageAccessibilityProvider {
    static func makeView(resolved: Image.Resolved, configuration: AccessibilityImageConfiguration) -> some View {
        return resolved
            .modifier(AccessibilityImageModifier(configuration: configuration))
    }
}

struct SwiftUIPrivacyReductionAccessibilityProvider : PrivacyReductionAccessibilityProvider {
    static func makeModifier(shouldRedact: Bool) -> __MSUI_UnimplementedViewModifier<Self> /* TODO */ {
        __MSUI_UnimplementedViewModifier<Self>()
    }
}

struct SwiftUILayoutAccessibilityProvider : LayoutAccessibilityProvider {
    static func makeAccessibility(inputs: _ViewInputs, outputs: inout _ViewOutputs) {
        assertUnimplemented()
    }
}

struct SwiftUIGestureAccessibilityProvider : GestureAccessibilityProvider {
    
}

struct SwiftUIOpacityAccessibilityProvider : OpacityAccessibilityProvider {
    static func makeOpacity(effect: @autoclosure () -> Attribute<_OpacityEffect>, inputs: _ViewInputs, outputs: inout _ViewOutputs) {
        /*
         effect -> x0/x1 -> x22/x23
         inputs -> x2 -> x21
         outputs -> x3 -> x19
         */
        // <+96>
        guard inputs.preferences.contains(AccessibilityNodesKey.self) else {
            return
        }
        
        let list = AccessibilityOpacityModifier.makeResolvableTransform(
            context: effect(),
            inputs: inputs,
            outputs: outputs,
            includeGeometry: false,
            for: AccessibilityOpacityAttachment.self
        )
        
        outputs[AccessibilityNodesKey.self] = list
    }
}

struct SwiftUIContentShapeAccessibilityProvider : ContentShapeAccessibilityProvider {
    static func makeAccessibility(kind: @autoclosure () -> Attribute<ContentShapeKinds>?, inputs: _ViewInputs, outputs: inout _ViewOutputs) {
        assertUnimplemented()
    }
}

struct SwiftUIAllowsHitTestingAccessibilityProvider : AllowsHitTestingAccessibilityProvider {
    static func makeView(modifier: _GraphValue<_AllowsHitTestingModifier>, inputs: _ViewInputs, outputs: inout _ViewOutputs) {
        let allowsHitTesting = modifier[{ modifier in
            // $s7SwiftUI30_ActivationBehaviorHoverEffectV011_makeCustomeF06effect6inputs4bodyAA01_heF7OutputsVAA11_GraphValueVyACG_AA01_heF6InputsVAiNctFZ09AttributeM013PointerOffsetVyAcA0eF13PhaseOverrideV7StorageOSgGACzXEfU_
            return .of(&modifier.allowsHitTesting)
        }]
        
        outputs.preferences.makePreferenceTransformer(
            inputs: inputs.preferences,
            key: AccessibilityLargeContentViewTree.Key.self,
            transform: Attribute(
                AccessibilityLargeContentViewHitTestingTransform(allowsHitTesting: allowsHitTesting.value)
            ) // $s7SwiftUI0A39UIAllowsHitTestingAccessibilityProviderV05_makefdE8Modifier8modifier6inputs7outputsyAA11_GraphValueVyAA07_AllowsdeI0VG_AA11_ViewInputsVAA01_P7OutputsVztFZ09AttributeM00S0VyyAA0f12LargeContentP4TreeOzcGyXEfu_TA
        )
    }
}

struct SwiftUIHiddenAccessibilityProvider : HiddenAccessibilityProvider {
    static func removeAccessibilityKeys(inputs: inout _ViewInputs) {
        // inputs -> x0 -> x19
        inputs.preferences.remove(AccessibilityNodesKey.self)
        inputs.preferences.remove(AccessibilityAttachment.Key.self)
    }
}

struct SwiftUICustomHoverEffectsAccessibilityProvider : CustomHoverEffectAccessibilityProvider {
    static func makeAccessibility(identity: _DisplayList_Identity, inputs: _CustomHoverEffectInputs, outputs: inout _CustomHoverEffectOutputs, effectList: () -> Attribute<CustomHoverEffectList>) {
        assertUnimplemented()
    }
}

struct SwiftUIRemoteEffectsAccessibilityProvider : RemoteEffectsAccessibilityProvider {
    
}

struct AccessibilityOpacityModifier : AccessibilityViewModifier {
    private let opacity: Double
    
    static var options: AccessibilityModifierOptions {
        return []
    }
    
    func willCreateNode(for nodes: [AccessibilityNode]) -> Bool {
        return false
    }
    
    func initialAttachment(for nodes: [AccessibilityNode]) -> AccessibilityAttachment {
        assertUnimplemented()
    }
    
    func updatedAttachment(for token: AccessibilityAttachmentToken, nodes: [AccessibilityNode], atIndex index: Int) -> AccessibilityAttachment {
        assertUnimplemented()
    }
    
    func createOrUpdateNode(viewRendererHost: ViewRendererHost?, existingNode: AccessibilityNode?) -> AccessibilityNode {
        assertUnimplemented()
    }
    
    func scrapeableContent(environment: EnvironmentValues, idiom: AnyInterfaceIdiom) -> ScrapeableContent.Content? {
        assertUnimplemented()
    }
    
    nonisolated static func makeAccessibilityViewModifier(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    var supportsPlaceholders: Bool {
        return false
    }
}

struct AccessibilityOpacityAttachment : ResolvableAccessibilityModifierRule {
    @Attribute private var context: _OpacityEffect
    
    static func makeAnyAccessibilityModifier(context: AnyAttribute) -> AnyAttribute {
        assertUnimplemented()
    }
    
    init(context: Attribute<_OpacityEffect>) {
        self._context = context
    }
    
    var value: AccessibilityOpacityModifier {
        assertUnimplemented()
    }
}

fileprivate struct AccessibilityLargeContentViewHitTestingTransform : Rule {
    @Attribute private(set) var allowsHitTesting: Bool
    
    var value: (inout AccessibilityLargeContentViewTree) -> Void {
        assertUnimplemented()
    }
}

struct AccessibilityStaticTextModifier<T : View> : AccessibilityConfigurationModifier {
    private(set) var configuration: AccessibilityStaticTextModifier<T>.Configuration
    
    var resolvedLayoutProperties: AccessibilityTextLayoutProperties {
        return .custom(self.configuration.layoutProperties)
    }
    
    func body(content: T) -> some View {
        content
            .accessibility(AccessibilityProperties(reserving: 4))
            .accessibilityVisibility(
                AccessibilityNullableOptionSet<AccessibilityVisibility>(
                    adding: [self.configuration.isEmpty ? .transparent : .element]
                )
            )
            .accessibilityLabel(self.configuration.label)
            .accessibilityTextLayoutProperties(self.resolvedLayoutProperties)
            .accessibilityAddTraits(self.configuration.isDynamic ? [.isStaticText, .updatesFrequently] : [.isStaticText])
    }
}

extension AccessibilityStaticTextModifier {
    struct Configuration {
        fileprivate private(set) var label: Text
        fileprivate private(set) var layoutProperties: TextLayoutProperties // 0x24 (offset field)
        fileprivate private(set) var isDynamic: Bool // 0x28 (offset field)
        fileprivate private(set) var isEmpty: Bool // 0x2c (offset field)
    }
}

fileprivate struct AccessibilityLargeContentViewModifier<T : AccessibilityLargeContentViewFlags, U> : MultiViewModifier, PrimitiveViewModifier {
    private(set) var flags: T
    private(set) var largeContentView: U
    
    nonisolated static func _makeView(modifier: _GraphValue<AccessibilityLargeContentViewModifier<T, U>>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        var copy = inputs
        
        let behavior_1 = inputs[LargeContentViewerBehavior.self]
        let behavior_2 = T.behavior
        
        if behavior_2 != .placeholder {
            // <+424>
        } else {
            // <+416>
            if behavior_1 == nil {
                // <+440>
                return body(_Graph(), inputs)
            } else {
                // <+424>
            }
        }
        
        if (behavior_2 == .disabled) && (behavior_1 != .enabled) {
            // <+440>
            return body(_Graph(), inputs)
        }
        
        // <+484>
        copy[LargeContentViewerBehavior.self] = .disabled
        var outputs = body(_Graph(), copy)
        
        let transform = AccessibilityLargeContentViewModifier<T, U>.AccessibilityLargeContentViewTransform(
            behavior: T.behavior,
            size: inputs.size,
            position: inputs.position,
            transform: inputs.transform,
            modifier: modifier.value,
            platformItemList: OptionalAttribute(),
            isEnabled: OptionalAttribute(),
            inputs: inputs,
            subgraph: .current!
        )
        
        outputs.preferences.makePreferenceTransformer(
            inputs: inputs.preferences,
            key: AccessibilityLargeContentViewTree.Key.self,
            transform: Attribute(transform)
        )
        
        return outputs
    }
}

extension AccessibilityLargeContentViewModifier {
    fileprivate struct AccessibilityLargeContentViewTransform : StatefulRule {
        static var comparisonMode: AGComparisonMode {
            return .unknown2
        }
        
        static var flags: AnyAttribute.TypeFlags {
            return [.unknown3]
        }
        
        // TODO
        
        init(
            behavior: AccessibilityLargeContentViewBehavior,
            size: Attribute<ViewSize>,
            position: Attribute<CGPoint>,
            transform: Attribute<ViewTransform>,
            modifier: Attribute<AccessibilityLargeContentViewModifier<T, U>>,
            platformItemList: OptionalAttribute<PlatformItemList>,
            isEnabled: OptionalAttribute<Bool>,
            inputs: _ViewInputs,
            subgraph: Subgraph
        ) {
            assertUnimplemented()
        }
        
        typealias Value = (inout AccessibilityLargeContentViewTree) -> Void
        
        func updateValue() {
            assertUnimplemented()
        }
        
        func makeContentView() {
            assertUnimplemented()
        }
    }
}

struct PlaceholderLargeContentView : AccessibilityLargeContentViewFlags {
    static var behavior: AccessibilityLargeContentViewBehavior {
        return .placeholder
    }
}

enum AccessibilityLargeContentViewBehavior : UInt8, Hashable {
    case disabled = 0
    case placeholder = 1
    case enabled = 2
}

fileprivate struct LargeContentViewerBehavior : ViewInput {
    static var defaultValue: AccessibilityLargeContentViewBehavior? {
        return nil
    }
}

protocol AccessibilityLargeContentViewFlags {
    static var behavior: AccessibilityLargeContentViewBehavior { get }
}

struct AccessibilityImageModifier : AccessibilityViewModifier {
    fileprivate private(set) var configuration: AccessibilityImageConfiguration
    
    static var options: AccessibilityModifierOptions {
        return [.unknown0, .unknown1]
    }
    
    func willCreateNode(for nodes: [AccessibilityNode]) -> Bool {
        assertUnimplemented()
    }
    
    func initialAttachment(for nodes: [AccessibilityNode]) -> AccessibilityAttachment {
        assertUnimplemented()
    }
    
    func updatedAttachment(for token: AccessibilityAttachmentToken, nodes: [AccessibilityNode], atIndex index: Int) -> AccessibilityAttachment {
        assertUnimplemented()
    }
    
    func createOrUpdateNode(viewRendererHost: ViewRendererHost?, existingNode: AccessibilityNode?) -> AccessibilityNode {
        assertUnimplemented()
    }
    
    func scrapeableContent(environment: EnvironmentValues, idiom: AnyInterfaceIdiom) -> ScrapeableContent.Content? {
        assertUnimplemented()
    }
    
    nonisolated static func makeAccessibilityViewModifier(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        var outputs = body(_Graph(), inputs)
        
        guard !inputs.preferences.contains(AccessibilityNodesKey.self) else {
            return outputs
        }
        
        guard inputs.preferences.contains(AccessibilityAttachment.Key.self) else {
            return outputs
        }
        
        let tree = OptionalAttribute(outputs[AccessibilityAttachment.Key.self])
        let attachment = modifier.value.attachment
        
        let transform = AccessibilityAttachment.DeferredTransform(
            tree: tree,
            attachment: attachment
        )
        
        outputs[AccessibilityAttachment.Key.self] = Attribute(transform)
        return outputs
    }
    
    var supportsPlaceholders: Bool {
        return false
    }
    
    nonisolated var attachment: AccessibilityAttachment {
        assertUnimplemented()
    }
}
