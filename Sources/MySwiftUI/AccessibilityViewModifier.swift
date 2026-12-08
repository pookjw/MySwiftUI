// 71F62EDC1DAE3BBC7A74521E45BA5A66

internal import AttributeGraph
@_spi(Internal) internal import MySwiftUICore
private import CoreGraphics

protocol AccessibilityViewModifier : PrimitiveViewModifier, MultiViewModifier {
    static var options: AccessibilityModifierOptions { get }
    func willCreateNode(for nodes: [AccessibilityNode]) -> Bool
    func initialAttachment(for nodes: [AccessibilityNode]) -> AccessibilityAttachment
    func updatedAttachment(for token: AccessibilityAttachmentToken, nodes: [AccessibilityNode], atIndex index: Int) -> AccessibilityAttachment
    func createOrUpdateNode(viewRendererHost: ViewRendererHost?, existingNode: AccessibilityNode?) -> AccessibilityNode
    func scrapeableContent(environment: EnvironmentValues, idiom: AnyInterfaceIdiom) -> ScrapeableContent.Content?
    nonisolated static func makeAccessibilityViewModifier(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs
    var supportsPlaceholders: Bool { get }
}

extension AccessibilityViewModifier {
    nonisolated static func configureInputsForGeometry(_ inputs: inout _ViewInputs) {
        // <+156>
        guard
            inputs.needsGeometry &&
            Self.options.contains(.unknown0) &&
            inputs.preferences.contains(AccessibilityNodesKey.self)
        else {
            return
        }
        
        // <+256>
        if inputs.needsAccessibilityGeometry {
            inputs.needsAccessibilityGeometry = false
        }
        
        // <+280>
        guard inputs.base.accessibilityCapturesViewResponders else {
            return
        }
        
        inputs.preferences.add(ViewRespondersKey.self)
    }
    
    nonisolated static func makeAccessibilityViewModifier(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        return body(_Graph(), inputs)
    }
    
    public nonisolated static func _makeView(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        /*
         self -> x20 -> x29 - 0xb0
         modifier -> x0 -> x29 - 0xa8
         inputs -> x1 -> x23
         body -> x2/x3 -> x29 - 0xc8
         */
        // <+1076>
        if inputs.preferences.contains(AccessibilityNodesKey.self) {
            // <+1144>
            // x29 - 0xb8
            let options = Self.options
            // x26
            var copy_1 = inputs
            Self.configureInputsForGeometry(&copy_1)
            let needsDisplayListAccessibility = inputs.needsDisplayListAccessibility
            // inputs -> x23 -> x21
            
            if needsDisplayListAccessibility {
                // <+1256>
                copy_1.containerPosition = inputs.animatedPosition()
                // <+1272>
            } else {
                // <+1272>
            }
            
            // <+1272>
            // x23
            var id = ScrapeableID.none
            
            if options.contains(.unknown1) && inputs.isScrapeable {
                // <+1304>
                id = ScrapeableID()
                copy_1.scrapeableParentID = id
                // <+1384>
            } else {
                // <+1384>
            }
            
            // <+1384>
            // modifier -> x29 - 0xa8 -> x28
            // x22
            var outputs = Self.makeAccessibilityViewModifier(
                modifier: modifier,
                inputs: copy_1,
                body: body
            )
            
            if inputs.needsDisplayListAccessibility {
                // <+1452>
                // x29 - 0xc0
                let attachment: OptionalAttribute<AccessibilityAttachment.Tree>
                if inputs.preferences.contains(AccessibilityAttachment.Key.self) {
                    // <+1524>
                    attachment = OptionalAttribute(outputs[AccessibilityAttachment.Key.self])
                    // <+2840>
                } else {
                    // <+2824>
                    attachment = OptionalAttribute()
                    // <+2840>
                }
                
                let transform = DisplayListTransform(
                    identity: inputs.pushIdentity(),
                    archivable: inputs[ArchivedViewInput.self].isArchived,
                    idiom: inputs.base.interfaceIdiom,
                    options: inputs[DisplayList.Options.self],
                    accessor: AccessibilityViewModifierAccessor<Self>.self,
                    modifier: modifier.value.identifier,
                    size: inputs.animatedSize(),
                    position: inputs.animatedPosition(),
                    containerPosition: inputs.containerPosition,
                    environment: inputs.environment,
                    content: OptionalAttribute(outputs[DisplayList.Key.self]),
                    deferredAttachment: attachment,
                    nodeList: OptionalAttribute(outputs[AccessibilityNodesKey.self])
                )
                
                let transformAttribute = Attribute(transform)
                outputs[DisplayList.Key.self] = transformAttribute
                // <+3640>
            } else {
                // <+3640>
            }
            
            // <+3640>
            let transformList = Self.makePropertiesTransform(
                modifier: modifier.value.identifier,
                inputs: inputs,
                outputs: outputs,
                includeGeometry: options.contains(.unknown0),
                resolvableModifier: nil,
                scrapeableID: id
            )
            
            outputs[AccessibilityNodesKey.self] = transformList
            return outputs
        } else {
            // <+1588>
            // inputs -> x23 -> x21
            // x29 - 0xb8
            var copy_1: _ViewInputs
            // x24
            var outputs: _ViewOutputs
            
            if
                inputs.preferences.hasPlatformItemList && inputs.preferences.contains(AccessibilityAttachment.Key.self)
            {
                // <+1720>
                // x29 - 0x80
                let flags = inputs[PlatformItemListFlagsInput.self]
                copy_1 = inputs
                
                if flags.contains(.unknown4) {
                    // <+1812>
                    copy_1[PlatformItemListFlagsInput.self].subtract(.unknown4)
                    // <+1872>
                    outputs = Self.makeAccessibilityViewModifier(
                        modifier: modifier,
                        inputs: inputs,
                        body: body
                    )
                    
                    let transform = Attribute(
                        PlatformItemListTransform(
                            deferredAttachment: OptionalAttribute(outputs[AccessibilityAttachment.Key.self]),
                            environment: inputs.environment
                        )
                    )
                    
                    outputs.transformPlatformItemList(
                        inputs: inputs,
                        transform: transform
                    )
                    
                    // <+2244>
                } else {
                    // <+2208>
                    copy_1 = inputs
                    outputs = Self.makeAccessibilityViewModifier(
                        modifier: modifier,
                        inputs: inputs,
                        body: body
                    )
                    // <+2244>
                }
            } else {
                // <+2176>
                // <+2208>
                copy_1 = inputs
                outputs = Self.makeAccessibilityViewModifier(
                    modifier: modifier,
                    inputs: inputs,
                    body: body
                )
                // <+2244>
            }
            
            // <+2244>
            if inputs.requestsPlatformItem(for: .accessibility) {
                // <+2308>
                // w23
                let attachment = OptionalAttribute(outputs[AccessibilityAttachment.Key.self])
                // w19
                let envAttribute = Attribute(
                    PlatformAccessibilityEnv(
                        environment: inputs.environment,
                        tracker: PropertyList.Tracker()
                    )
                )
                // outputs -> x24 -> x26
                let system = inputs.base.platformSystem
                
                let transformAttribute = Attribute(
                    PlatformAccessibilityTransform(
                        deferredAttachment: attachment,
                        environment: envAttribute,
                        system: system
                    )
                )
                
                let transformValue = _GraphValue(transformAttribute)
                AccessibilityPlatformItemTransform.transformPlatformItemsOutputs(&outputs, inputs: inputs, modifier: transformValue)
                // <+2812>
            }
            
            // <+2812>
            // <+3784>
            return outputs
        }
    }
    
    func updatedAttachment(for token: AccessibilityAttachmentToken, nodes: [AccessibilityNode], atIndex index: Int) -> AccessibilityAttachment {
        assertUnimplemented()
    }
    
    nonisolated fileprivate static func makePropertiesTransform(
        modifier: AnyAttribute,
        inputs: _ViewInputs,
        outputs: _ViewOutputs,
        includeGeometry: Bool,
        resolvableModifier: ResolvableModifier?,
        scrapeableID: ScrapeableID
    ) -> Attribute<AccessibilityNodeList> {
        // $s7SwiftUI25AccessibilityViewModifierPAAE23makePropertiesTransform33_71F62EDC1DAE3BBC7A74521E45BA5A66LL8modifier6inputs7outputs15includeGeometry010resolvableE012scrapeableID14AttributeGraph0Y0VyAA0C8NodeListVGSo11AGAttributea_AA01_D6InputsVAA01_D7OutputsVSbAA010ResolvableE0AELLVSgAA010ScrapeableX0VtFZAA0c9ContainerE0V_Tt5g5
        // x29 = sp + 0x440
        // x28 = sp + 0x50
        /*
         modifier = sp + 0x344
         inputs = sp + 0x3b8
         outputs = x22
         includeGeometry = sp + 0x390
         resolvableModifier = sp + 0x378
         scrapeableID = sp + 0x360
         */
        // <+828>
        // sp + 0x3a4
        let empty = AnyAttribute.empty
        // sp + 0x31c
        let treeAttribute: AnyAttribute
        if unsafe inputs.preferences.contains(AccessibilityAttachment.Key.self) {
            // <+884>
            let tree: Attribute<AccessibilityAttachment.Tree>? = unsafe outputs[AccessibilityAttachment.Key.self]
            treeAttribute = tree?.identifier ?? .empty
        } else {
            // <+940>
            treeAttribute = .empty
        }
        
        // <+964>
        /*
         inputs = x21
         outputs = x27
         */
        let size = inputs.size // x22
        let position = inputs.position // sp + 0x3a0
        let transform = inputs.transform // sp + 0x39c
        
        // <+1000>
        // outputs -> sp + 0x338
        // size -> sp + 0x318
        // sp + 0x50
        let responderUpdater: AccessibilityViewResponderUpdater?
        // sp + 0xd0
        let geometryUpdater: AccessibilityGeometryUpdater?
        if includeGeometry && inputs.needsGeometry {
            // <+1044>
            if inputs.base.accessibilityCapturesViewResponders {
                // <+1116>
                // x19
                let viewResponders: Attribute<[ViewResponder]>? = outputs[ViewRespondersKey.self]
                
                responderUpdater = AccessibilityViewResponderUpdater(
                    viewResponders: OptionalAttribute(viewResponders),
                    kind: OptionalAttribute(),
                    token: nil,
                    idHash: 0,
                    attachment: nil,
                    subgraph: .current!
                )
                // <+1432>
            } else {
                // <+1400>
                responderUpdater = nil
                // <+1432>
            }
            
            // <+1432>
            if inputs.needsAccessibilityGeometry {
                // <+1476>
                geometryUpdater = AccessibilityGeometryUpdater(
                    size: size,
                    position: position,
                    transform: transform,
                    kind: OptionalAttribute(),
                    token: nil,
                    id: UniqueID(),
                    attachment: nil,
                    subgraph: .current!
                )
                // <+1740>
            } else {
                // <+1700>
                geometryUpdater = nil
                // <+1740>
            }
            // <+1740>
            // <+1772>
        } else {
            // <+1320>
            responderUpdater = nil
            geometryUpdater = nil
            // <+1772>
        }
        
        // <+1772>
        // x25
        let propertiesTransform = PropertiesTransform(
            accessor: AccessibilityViewModifierAccessor<Self>.self,
            modifier: modifier,
            localID: scrapeableID,
            parentID: inputs.scrapeableParentID,
            idiom: inputs.base.interfaceIdiom,
            position: position,
            size: size,
            transform: transform,
            environment: inputs.environment,
            phase: inputs.viewPhase,
            deferredAttachment: OptionalAttribute(base: AnyOptionalAttribute(treeAttribute)),
            nodeList: outputs[AccessibilityNodesKey.self] ?? Attribute(identifier: empty),
            resolvableModifier: resolvableModifier,
            responderUpdater: responderUpdater,
            geometryUpdater: geometryUpdater,
            isInPlatformItemList: !inputs.needsGeometry,
            parentNode: nil,
            removedParentNode: nil,
            resetSeed: 0
        )
        
        // x22
        let attribute = Attribute(propertiesTransform)
        // <+2404>
        attribute.flags = .removable
        
        if scrapeableID != .none {
            attribute.flags.formUnion(.scrapeable)
        }
        
        return attribute
    }
    
    nonisolated static func makeResolvableTransform<T : ResolvableAccessibilityModifierStatefulRule>(
        context: Attribute<T.Context>,
        inputs: _ViewInputs,
        outputs: _ViewOutputs,
        includeGeometry: Bool,
        for type: T.Type
    ) -> Attribute<AccessibilityNodeList>? where T.Value == Self {
        /*
         self -> w0 -> x29 - 0x7c
         inputs -> x1 -> x24
         outputs -> x2 -> x29 - 0x60
         includeGeometry -> w3 -> x29 - 0x6c
         */
        // <+176>
        guard inputs.preferences.contains(AccessibilityNodesKey.self) else {
            return nil
        }
        
        // <+240>
        let modifier = ResolvableModifier(context: context.identifier, type: T.self)
        
        let attribute = Self.makePropertiesTransform(modifier: .empty, inputs: inputs, outputs: outputs, includeGeometry: includeGeometry, resolvableModifier: modifier, scrapeableID: .none)
        
        return attribute
    }
    
    nonisolated static func makeResolvableTransform<T : ResolvableAccessibilityModifierRule>(
        context: Attribute<T.Context>,
        inputs: _ViewInputs,
        outputs: _ViewOutputs,
        includeGeometry: Bool,
        for type: T.Type
    ) -> Attribute<AccessibilityNodeList>? where T.Value == Self {
        assertUnimplemented()
    }
    
    nonisolated static func makeResolvableTransform<T : ResolvableAccessibilityModifierRule>(
        context: Attribute<T.Context>,
        inputs: _ViewInputs,
        outputs: _ViewOutputs,
        includeGeometry: Bool,
        for type: T.Type
    ) -> Attribute<AccessibilityNodeList>? where T.Value == Self, Self == AccessibilityOpacityModifier {
        if type == AccessibilityOpacityAttachment.self {
            // $s7SwiftUI25AccessibilityViewModifierPAAE23makeResolvableTransform7context6inputs7outputs15includeGeometry3for14AttributeGraph0O0VyAA0C8NodeListVGSgALy7ContextQyd__G_AA01_D6InputsVAA01_D7OutputsVSbqd__mt5ValueQyd__RszAA0gcE4RuleRd__lFZAA0c7OpacityE0V_AA0cX10AttachmentVTt3t4g5
            /*
             context -> x0 -> x25
             inputs -> x1 -> x22
             outputs -> x2 -> x29 - 0x58
             includeGeometry -> w3 -> w23
             */
            // <+156>
            guard inputs.preferences.contains(AccessibilityNodesKey.self) else {
                return nil
            }
            
            // <+224>
            return AccessibilityOpacityModifier.makePropertiesTransform(
                modifier: .empty,
                inputs: inputs,
                outputs: outputs,
                includeGeometry: includeGeometry,
                resolvableModifier: ResolvableModifier(
                    context: context.identifier,
                    type: AccessibilityOpacityAttachment.self
                ),
                scrapeableID: .none
            )
        } else {
            assertUnimplemented()
        }
    }
    
    nonisolated static func makeResolvableTransform<T : AnyResolvableAccessibilityViewModifier>(
        inputs: _ViewInputs,
        outputs: _ViewOutputs,
        includeGeometry: Bool,
        for: T.Type
    ) -> Attribute<AccessibilityNodeList>? {
        // $s7SwiftUI25AccessibilityViewModifierPAAE23makeResolvableTransform6inputs7outputs15includeGeometry3for14AttributeGraph0N0VyAA0C8NodeListVGSgAA01_D6InputsV_AA01_D7OutputsVSbqd__mtAA03AnygcdE0Rd__lFZAA0c9ContainerE0V_AA0cU8ResolverVyAA0C13ChildBehaviorV4HostVGTt2t3g5
        /*
         inputs = x22
         outputs = x21
         includeGeometry = x23
         */
        
        guard inputs.preferences.contains(AccessibilityNodesKey.self) else {
            return nil
        }
        
        let resolvableModifier = ResolvableModifier(context: .empty, type: T.self)
        return Self.makePropertiesTransform(modifier: .empty, inputs: inputs, outputs: outputs, includeGeometry: includeGeometry, resolvableModifier: resolvableModifier, scrapeableID: .none)
    }
}

protocol AnyResolvableAccessibilityViewModifier {
    static func makeAnyAccessibilityModifier(context: AnyAttribute) -> AnyAttribute
}

protocol ResolvableAccessibilityModifierRule : Rule, AnyResolvableAccessibilityViewModifier {
    associatedtype Context
    
    init(context: Attribute<Self.Context>)
}

protocol ResolvableAccessibilityModifierStatefulRule : StatefulRule, AnyResolvableAccessibilityViewModifier {
    associatedtype Context
    
    init(context: Attribute<Self.Context>)
}

struct AccessibilityContainerModifier : AccessibilityViewModifier {
    static var options: AccessibilityModifierOptions {
        assertUnimplemented()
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
    
    func createOrUpdateNode(viewRendererHost: (any ViewRendererHost)?, existingNode: AccessibilityNode?) -> AccessibilityNode {
        assertUnimplemented()
    }
    
    func scrapeableContent(environment: EnvironmentValues, idiom: AnyInterfaceIdiom) -> ScrapeableContent.Content? {
        assertUnimplemented()
    }
    
    static func makeAccessibilityViewModifier(modifier: _GraphValue<AccessibilityContainerModifier>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    let supportsPlaceholders: Bool
    
    func body(content: Content) -> Never {
        assertUnimplemented()
    }
    
    private let behavior: AccessibilityChildBehavior
}

struct AccessibilityContainerResolver<T> : AnyResolvableAccessibilityViewModifier {
    static func makeAnyAccessibilityModifier(context: AnyAttribute) -> AnyAttribute {
        assertUnimplemented()
    }
}

fileprivate struct ResolvableModifier {
    var subgraph: Subgraph
    var context: AnyAttribute
    var base: (any AnyResolvableAccessibilityViewModifier.Type)
    
    init<T : AnyResolvableAccessibilityViewModifier>(context: AnyAttribute, type: T.Type) {
        self.subgraph = .current!
        self.context = context
        self.base = type
    }
    
    static func makePropertiesTransform(modifier: AnyAttribute, inputs: _ViewInputs, outputs: _ViewOutputs, includeGeometry: Bool, resolvableModifier: ResolvableModifier?, scrapeableID: ScrapeableID) -> Attribute<AccessibilityNodeList> {
        assertUnimplemented()
    }
}

fileprivate class AnyAccessibilityViewModifierAccessor {}

fileprivate final class AccessibilityViewModifierAccessor<T> : AnyAccessibilityViewModifierAccessor {
    
}

fileprivate struct PropertiesTransform : ScrapeableAttribute, StatefulRule, RemovableAttribute, CustomStringConvertible {
    static func willRemove(attribute: AnyAttribute) {
        let transform = unsafe attribute
            ._bodyPointer
            .assumingMemoryBound(to: PropertiesTransform.self)
        let mutable = unsafe UnsafeMutablePointer(mutating: transform)
        unsafe mutable[].removedParentNode = unsafe mutable[].parentNode
        unsafe mutable[].parentNode = nil
    }
    
    static func scrapeContent(from attribute: AnyAttribute) -> ScrapeableContent.Item? {
        assertUnimplemented()
    }
    
    static func didReinsert(attribute: AnyAttribute) {
        let transform = unsafe UnsafeMutableRawPointer(mutating: attribute._bodyPointer)
            .assumingMemoryBound(to: PropertiesTransform.self)
        
        unsafe transform.pointee.parentNode = transform.pointee.removedParentNode
        
        if let parentNode = unsafe transform.pointee.parentNode {
            parentNode.platformElementPropertiesDirty = true
        }
    }
    
    let accessor: AnyAccessibilityViewModifierAccessor.Type // 0x0
    var modifier: AnyAttribute // 0x8
    let localID: ScrapeableID // 0xc
    let parentID: ScrapeableID // 0x10
    let idiom: AnyInterfaceIdiom // 0x18
    @Attribute var position: CGPoint // 0x28
    @Attribute var size: ViewSize // 0x2c
    @Attribute var transform: ViewTransform // 0x30
    @Attribute var environment: EnvironmentValues // 0x34
    @Attribute var phase: _GraphInputs.Phase // 0x38
    @OptionalAttribute var deferredAttachment: AccessibilityAttachment.Tree? // 0x3c
    @Attribute var nodeList: AccessibilityNodeList // 0x40
    var resolvableModifier: ResolvableModifier? // 0x48
    var responderUpdater: AccessibilityViewResponderUpdater? // ??
    var geometryUpdater: AccessibilityGeometryUpdater? // ??
    var isInPlatformItemList: Bool // 0xe0
    var parentNode: AccessibilityNode? // 0x50 (offset field)
    weak var removedParentNode: AccessibilityNode? // 0x54 (offset field)
    var resetSeed: UInt32 // 0xf8
    
    var description: String {
        assertUnimplemented()
    }
    
    typealias Value = AccessibilityNodeList
    
    func updateValue() {
        assertUnimplemented()
    }
}

extension View {
    nonisolated public func accessibilityHidden(_ hidden: Bool) -> ModifiedContent<Self, AccessibilityAttachmentModifier> {
        let visibility: AccessibilityNullableOptionSet<AccessibilityVisibility>
        if hidden {
            visibility = AccessibilityNullableOptionSet<AccessibilityVisibility>(adding: .hidden)
        } else {
            visibility = AccessibilityNullableOptionSet<AccessibilityVisibility>(removing: .hidden)
        }
        
        return self.accessibility(isEnabled: true) { properties in
            // $s7SwiftUI4ViewPAAE23accessibilityVisibilityyAA15ModifiedContentVyxAA31AccessibilityAttachmentModifierVGAA0H17NullableOptionSetVyAA0hE0VGFyAA0H10PropertiesVzXEfU_TA
            properties.visibility = visibility
        }
    }
    
    nonisolated func accessibility(isEnabled: Bool, body: (inout AccessibilityProperties) -> Void) -> ModifiedContent<Self, AccessibilityAttachmentModifier> {
        var properties = AccessibilityProperties()
        
        if isEnabled {
            body(&properties)
        }
        
        let attachment = AccessibilityAttachment.properties(properties)
        return self.accessibility(attachment)
    }
    
    nonisolated func accessibility(_ attachment: AccessibilityAttachment) -> ModifiedContent<Self, AccessibilityAttachmentModifier> {
        let modifier = AccessibilityAttachmentModifier(
            storage: MutableBox(attachment),
            behavior: nil
        )
        
        return self.modifier(modifier)
    }
    
    nonisolated func accessibility(_ properties: AccessibilityProperties) -> ModifiedContent<Self, AccessibilityAttachmentModifier> {
        return self
            .accessibility(AccessibilityAttachment.properties(properties))
    }
}

extension ModifiedContent where Modifier == AccessibilityAttachmentModifier {
    func accessibilityVisibility(_ visibilities: AccessibilityNullableOptionSet<AccessibilityVisibility>) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        return self.update(isEnabled: true) { properties in
            // $s7SwiftUI15ModifiedContentVA2A31AccessibilityAttachmentModifierVRs_rlE23accessibilityVisibilityyACyxAEGAA0E17NullableOptionSetVyAA0eI0VGFyAA0E10PropertiesVzXEfU_TA
            var copy = visibilities
            
            if let visibility = properties.visibility {
                copy.merge(with: visibility)
            }
            
            properties.visibility = copy
        }
    }
    
    func accessibilityLabel(_ text: Text, isEnabled: Bool) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        return self.update(isEnabled: isEnabled) { properties in
            // $s7SwiftUI15ModifiedContentVA2A31AccessibilityAttachmentModifierVRs_rlE18accessibilityLabel_9isEnabledACyxAEGAA4TextV_SbtFyAA0E10PropertiesVzXEfU_TA
            let storage = AccessibilityLabelStorage(texts: [text])
            properties.label = storage
        }
    }
    
    func accessibilityLabel(_ text: Text) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        let storage = AccessibilityLabelStorage(texts: [text])
        
        return self.update(isEnabled: true) { properties in
            // $s7SwiftUI15ModifiedContentVA2A31AccessibilityAttachmentModifierVRs_rlE25accessibilityLabelStorageyACyxAEGAA0eiJ0VFyAA0E10PropertiesVzXEfU_TA
            properties.label = storage
        }
    }
    
    func accessibilityTextLayoutProperties(_ textLayoutProperties: AccessibilityTextLayoutProperties) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        return self.update(isEnabled: true) { properties in
            // $s7SwiftUI15ModifiedContentVA2A31AccessibilityAttachmentModifierVRs_rlE33accessibilityTextLayoutPropertiesyACyxAEGAA0eijK0OFyAA0eK0VzXEfU_TA
            properties.textLayoutProperties = textLayoutProperties
        }
    }
    
    func accessibilityAddTraits(_ traits: AccessibilityTraits) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        let traitsSet = AccessibilityNullableOptionSet<AccessibilityTraitSet>(adding: traits)
        
        return self.update(isEnabled: true) { properties in
            // $s7SwiftUI15ModifiedContentVA2A31AccessibilityAttachmentModifierVRs_rlE19accessibilityTraitsyACyxAEGAA0E17NullableOptionSetVyAA0e5TraitL0VGFyAA0E10PropertiesVzXEfU_TA
            var copy = traitsSet
            
            if let _traits = properties.traits {
                copy.merge(with: _traits)
            }
            
            properties.traits = copy
        }
    }
    
    func update(isEnabled: Bool, body: (inout AccessibilityProperties) -> Void) -> ModifiedContent<Content, AccessibilityAttachmentModifier> {
        if isEnabled {
            body(&self.modifier.storage.value.properties)
        }
        
        return self
    }
}

public struct AccessibilityAttachmentModifier : AccessibilityViewModifier {
    @safe private(set) nonisolated(unsafe) var storage: MutableBox<AccessibilityAttachment>
    let behavior: AccessibilityChildBehavior?
    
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
        /*
         modifier -> x0 -> x29 - 0x70
         inputs -> x1 -> x23
         body -> x2/x3 -> x25/x20
         */
        // x19
        var outputs = body(_Graph(), inputs)
        
        guard
            !inputs.preferences.contains(AccessibilityNodesKey.self) &&
                inputs.preferences.contains(AccessibilityAttachment.Key.self)
        else {
            return outputs
        }
        
        // <+344>
        // w25
        let tree = outputs[AccessibilityAttachment.Key.self]
        // w21
        let attachment = modifier.value.storage[keyPath: \.value]
        
        // <+648>
        let transform = AccessibilityAttachment.DeferredTransform(
            tree: OptionalAttribute(tree),
            attachment: attachment
        )
        let transformAttribute = Attribute(transform)
        
        outputs[AccessibilityAttachment.Key.self] = transformAttribute
        return outputs
    }
    
    var supportsPlaceholders: Bool {
        assertUnimplemented()
    }
}

struct AccessibilityModifierOptions : OptionSet {
    static var unknown0: AccessibilityModifierOptions {
        return AccessibilityModifierOptions(rawValue: 1 << 0)
    }
    
    static var unknown1: AccessibilityModifierOptions {
        return AccessibilityModifierOptions(rawValue: 1 << 1)
    }
    
    let rawValue: UInt32
}

fileprivate struct DisplayListTransform : Rule, CustomStringConvertible {
    let identity: _DisplayList_Identity
    let archivable: Bool
    let idiom: AnyInterfaceIdiom
    let options: DisplayList.Options
    let accessor: AnyAccessibilityViewModifierAccessor.Type
    let modifier: AnyAttribute
    @Attribute private(set) var size: ViewSize
    @Attribute private(set) var position: CGPoint
    @Attribute private(set) var containerPosition: CGPoint
    @Attribute private(set) var environment: EnvironmentValues
    @OptionalAttribute var content: DisplayList?
    @OptionalAttribute var deferredAttachment: AccessibilityAttachment.Tree?
    @OptionalAttribute var nodeList: AccessibilityNodeList?
    
    var value: DisplayList {
        assertUnimplemented()
    }
    
    func mergeAttachments(list: inout DisplayList, attachments: inout [AccessibilityAttachment], frame: CGRect) -> Bool {
        assertUnimplemented()
    }
    
    var description: String {
        assertUnimplemented()
    }
}

fileprivate struct PlatformItemListTransform : Rule, CustomStringConvertible {
    @OptionalAttribute var deferredAttachment: AccessibilityAttachment.Tree?
    @Attribute private(set) var environment: EnvironmentValues
    
    var value: (inout PlatformItemList) -> Void {
        assertUnimplemented()
    }
    
    var description: String {
        assertUnimplemented()
    }
}

fileprivate struct PlatformAccessibilityEnv : StatefulRule {
    @Attribute private(set) var environment: EnvironmentValues
    let tracker: PropertyList.Tracker
    
    typealias Value = EnvironmentValues
    
    func updateValue() {
        assertUnimplemented()
    }
}

fileprivate struct PlatformAccessibilityTransform : StatefulRule {
    @OptionalAttribute var deferredAttachment: AccessibilityAttachment.Tree?
    @Attribute private(set) var environment: EnvironmentValues
    let system: PlatformSystemDefinition
    
    typealias Value = AccessibilityPlatformItemTransform
    
    func updateValue() {
        assertUnimplemented()
    }
}

fileprivate struct AccessibilityPlatformItemTransform : UnaryPlatformItemsModifier, PrimitiveViewModifier {
    var accessibility: PlatformItem.AccessibilityContent?
    
    static nonisolated var features: PlatformItem.Features {
        assertUnimplemented()
    }
    
    static nonisolated func updateItems(modifier: Self, items: inout PlatformItems) {
        assertUnimplemented()
    }
    
    static nonisolated func updateItem(modifier: Self, item: inout PlatformItem) {
        assertUnimplemented()
    }
    
    // TODO
}
