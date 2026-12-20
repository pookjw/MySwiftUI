// 1C3B77B617AD058A6802F719E38F5D79
internal import CoreGraphics
internal import AttributeGraph

protocol UnaryLayout : Animatable, MultiViewModifier, PrimitiveViewModifier {
    associatedtype PlacementContextType
    
    nonisolated func spacing(in context: SizeAndSpacingContext, child: LayoutProxy) -> Spacing
    nonisolated func placement(of proxy: LayoutProxy, in context: Self.PlacementContextType) -> _Placement
    nonisolated func sizeThatFits(in size: _ProposedSize, context: SizeAndSpacingContext, child: LayoutProxy) -> CGSize
    nonisolated func layoutPriority(child: LayoutProxy) -> Double
    nonisolated func ignoresAutomaticPadding(child: LayoutProxy) -> Bool
    static nonisolated func makeViewImpl(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs
}

extension UnaryLayout where PlacementContextType == PlacementContext {
    static nonisolated func makeViewImpl(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        /*
         inputs -> x1 -> x21
         body -> x2/x3 -> x23/x24
         */
        // w28
        let options = inputs.base.options
        
        guard !options.intersection([.viewRequestsLayoutComputer, .viewNeedsGeometry]).isEmpty else {
            return body(_Graph(), inputs)
        }
        
        // <+84>
        // modifier -> x0 -> x20
        let childLayoutComputer = OptionalAttribute<LayoutComputer>()
        let layoutComputer = UnaryLayoutComputer<Self>(
            layout: Self.makeAnimatable(value: modifier, inputs: inputs.base),
            environment: inputs.base.cachedEnvironment.value.environment,
            childLayoutComputer: childLayoutComputer
        )
        
        // w22
        let layoutComputerAttribute = Attribute(layoutComputer)
        // w26
        let geometryAttribute: Attribute<ViewGeometry>!
        var copy = inputs
        
        if options.contains(.viewNeedsGeometry) {
            // <+360>
            let layoutDirectionAttribute = copy.base.cachedEnvironment.value.attribute(id: .layoutDirection) { environment in
                return environment.layoutDirection
            }
            
            let geometry = UnaryChildGeometry<Self>(
                parentSize: copy.size,
                layoutDirection: layoutDirectionAttribute,
                parentLayoutComputer: layoutComputerAttribute,
                childLayoutComputer: OptionalAttribute()
            )
            
            // w26
            geometryAttribute = Attribute(geometry)
            // x29 - 0x88
            let sizeAttribute = geometryAttribute[keyPath: \.dimensions.size]
            copy.size = sizeAttribute
            // x29 - 0x13c
            let originAttribute = geometryAttribute[keyPath: \.origin]
            
            let query = LayoutPositionQuery(
                parentPosition: copy.position,
                localPosition: originAttribute
            )
            
            // x29 - 0x90
            let positionAttribute = Attribute(query)
            copy.position = positionAttribute
            copy.requestsLayoutComputer = true
            // <+724>
        } else {
            // <+724>
            geometryAttribute = nil
        }
        
        // <+724>
        // x29 - 0x140
        var outputs = body(_Graph(), copy)
        
        if options.contains(.viewNeedsGeometry) {
            // <+768>
            layoutComputerAttribute.mutateBody(as: UnaryLayoutComputer<Self>.self, invalidating: true) { rule in
                // $s7SwiftUI13UnaryLayout3DPAAE05_makeC12LayoutView3D8modifier6inputs4bodyAA12_ViewOutputsVAA11_GraphValueVyxG_AA01_K6InputsVAiA01_M0V_ANtctFZyAA0cF10Computer3D33_ED0B38D5641AD05527359F0D11736A2CLLVyxGzXEfU1_AA012_AspectRatioD1DV_Tg5TA
                rule.$childLayoutComputer = outputs.layoutComputer
            }
            
            geometryAttribute.mutateBody(as: UnaryChildGeometry<Self>.self, invalidating: true) { rule in
                // $s7SwiftUI11UnaryLayoutPA2A16PlacementContextV0eF4TypeRtzrlE12makeViewImpl8modifier6inputs4bodyAA01_I7OutputsVAA11_GraphValueVyxG_AA01_I6InputsVAmA01_O0V_ARtctFZyAA0C13ChildGeometry33_1C3B77B617AD058A6802F719E38F5D79LLVyxGzXEfU0_AA14MoveTransitionV04MoveD0V_Tg5TA
                /*
                 rule -> x0 -> x19
                 inputs -> x1 -> x23
                 layoutComputerAttribute -> w2 -> w22
                 outputs -> x3/x4
                 outputs.layoutComputer -> w20
                 */
                if inputs[EnableLayoutDepthStashing.self] {
                    // <+72>
                    // w21
                    let transformAttribute = inputs.transform
                    let depthAttribute = transformAttribute[keyPath: \.depth]
                    let layoutComputer = DepthStashingLayoutComputer(layoutComputer: layoutComputerAttribute, depth: depthAttribute)
                    let parentLayoutComputer = Attribute(layoutComputer)
                    rule.$parentLayoutComputer = parentLayoutComputer
                    
                    if let attribute = outputs.layoutComputer {
                        // <+184>
                        let layoutComputer = DepthStashingLayoutComputer(layoutComputer: attribute, depth: transformAttribute[keyPath: \.depth])
                        let childLayoutComputer = Attribute(layoutComputer)
                        // <+256>
                        rule.$childLayoutComputer = childLayoutComputer
                    } else {
                        // <+256>
                        rule.$childLayoutComputer = outputs.layoutComputer
                    }
                } else {
                    // <+256>
                    rule.$childLayoutComputer = outputs.layoutComputer
                }
            }
        }
        
        // <+1036>
        if options.contains(.viewRequestsLayoutComputer) {
            outputs.layoutComputer = layoutComputerAttribute
        }
        
        return outputs
    }
}

extension UnaryLayout where PlacementContextType == _PositionAwarePlacementContext {
    static nonisolated func makeViewImpl(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
}

extension UnaryLayout {
    public nonisolated static func _makeView(modifier: _GraphValue<Self>, inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewOutputs) -> _ViewOutputs {
        return Self.makeViewImpl(modifier: modifier, inputs: inputs, body: body)
    }
}

fileprivate struct UnaryLayoutComputer<T : UnaryLayout> : StatefulRule, AsyncAttribute, CustomStringConvertible where T.PlacementContextType == PlacementContext {
    @Attribute private(set) var layout: T
    @Attribute private(set) var environment: EnvironmentValues
    @OptionalAttribute var childLayoutComputer: LayoutComputer?
    
    var description: String {
        assertUnimplemented()
    }
    
    typealias Value = LayoutComputer
    
    func updateValue() {
        // w19
        let current = AnyAttribute.current!
        // x27
        let layout = self.layout
        // x26
        let engine = UnaryLayoutEngine<T>(
            layout: layout,
            layoutContext: SizeAndSpacingContext(
                context: AnyRuleContext(attribute: current),
                owner: current,
                environment: $environment
            ),
            child: LayoutProxy(
                context: AnyRuleContext(attribute: current),
                layoutComputer: $childLayoutComputer
            )
        )
        
        self.update(to: engine)
    }
}

fileprivate struct UnaryChildGeometry<T> : Rule, AsyncAttribute, CustomStringConvertible {
    @Attribute private(set) var parentSize: ViewSize
    @Attribute private(set) var layoutDirection: LayoutDirection
    @Attribute var parentLayoutComputer: LayoutComputer
    @OptionalAttribute var childLayoutComputer: LayoutComputer?
    
    var description: String {
        assertUnimplemented()
    }
    
    var value: ViewGeometry {
        let placement = self.parentLayoutComputer.childPlacement(at: self.parentSize)
        let proxy = LayoutProxy(context: AnyRuleContext(context), layoutComputer: self.$childLayoutComputer)
        return proxy.finallyPlaced(at: placement, in: self.parentSize.value, layoutDirection: self.layoutDirection)
    }
}

struct LayoutPositionQuery : Rule, AsyncAttribute {
    @Attribute private var parentPosition: CGPoint
    @Attribute private var localPosition: CGPoint
    
    init(parentPosition: Attribute<CGPoint>, localPosition: Attribute<CGPoint>) {
        self._parentPosition = parentPosition
        self._localPosition = localPosition
    }
    
    var value: CGPoint {
        return localPosition + parentPosition
    }
}

fileprivate struct UnaryLayoutEngine<T : UnaryLayout> : LayoutEngine where T.PlacementContextType == PlacementContext {
    // _FrameLayout 기준
    private let layout: T // 0x0
    private let layoutContext: SizeAndSpacingContext // 0x30
    private let child: LayoutProxy // 0x3c
    private var dimensionsCache = ViewSizeCache() // 0x48
    private var placementCache = ViewPlacementCache() // 0x90
    
    init(layout: T, layoutContext: SizeAndSpacingContext, child: LayoutProxy) {
        self.layout = layout
        self.layoutContext = layoutContext
        self.child = child
    }
    
    func layoutPriority() -> Double {
        return layout.layoutPriority(child: child)
    }
    
    func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    func spacing() -> Spacing {
        return layout.spacing(in: layoutContext, child: child)
    }
    
    mutating func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        // self -> x20 -> x22
        // x29 - 0x140
        let copy_1 = proposedSize
        let layout = self.layout
        // d10 / x29 - 0x178
        let layoutContext = self.layoutContext
        // d11 / x29 - 0x17c
        let child = self.child
        // dimensionsCache -> x23
        
        // <+340>
        return self.dimensionsCache.get(copy_1) {
            // <+1032>
            return layout.sizeThatFits(in: copy_1, context: layoutContext, child: child)
        }
    }
    
    mutating func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        /*
         self -> x20 -> x21
         alignmentKey -> x0 -> x19
         viewSize -> x1 -> sp + 0x10
         */
        // sp + 0x30
        let placement = self.childPlacement(at: viewSize)
        let d10 = placement.anchor.x
        let d9 = placement.anchor.y
        let d8 = placement.anchorPosition.x
        let d11 = placement.anchorPosition.y
        // placement -> sp + 0x30 -> sp + 0x10
        // sp + 0x30
        let dimensions = self.child.dimensions(in: placement.proposedSize_)
        let d12 = dimensions.width
        let sp = dimensions.height
        // <+132>
        let alignment = self.child.explicitAlignment(alignmentKey, at: dimensions.size)
        
        guard let alignment else {
            return nil
        }
        
        var d0 = alignment
        var d1 = d10 * d12
        var d2 = d9 * sp
        d2 = d11 - d2
        d1 = d8 - d1
        
        if alignmentKey.axis == .vertical {
            d1 = d2
        }
        
        d0 = d1 + d0
        return d0
    }
    
    mutating func childPlacement(at viewSize: ViewSize) -> _Placement {
        let layout = self.layout
        let child = self.child
        let layoutContext = self.layoutContext
        
        return self.placementCache.get(viewSize) {
            return layout.placement(of: child, in: PlacementContext(base: layoutContext, parentSize: viewSize))
        }
    }
    
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    mutating func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        /*
         proposedSize -> x21/w22 / x23/w24 / x25/w26
         */
        let size = self.sizeThatFits(
            _ProposedSize(
                width: proposedSize.width,
                height: proposedSize.height
            )
        )
        
        let placement = self.childPlacement(
            at: ViewSize(
                size,
                proposal: _ProposedSize(width: proposedSize.width, height: proposedSize.height)
            )
        )
        
        let unspecified = placement.proposedSize_.fixingUnspecifiedDimensions()
        
        return child.depth(
            in: _ProposedSize3D(
                width: unspecified.width,
                height: unspecified.height,
                depth: proposedSize.depth
            )
        )
    }
    
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        assertUnimplemented()
    }
}
