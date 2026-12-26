// A3C1DB6976F54697C11EFA754256BBD1
package import Spatial
package import CoreGraphics
internal import AttributeGraph

extension Image {
    package struct Resolved : UnaryView, PrimitiveView, @preconcurrency ShapeStyledLeafView, @preconcurrency LeafViewLayout, @preconcurrency InterpolatableContent, ImageProvider {
        typealias ShapeUpdateData = Image.Resolved.UpdateData
        
        package static func == (lhs: Image.Resolved, rhs: Image.Resolved) -> Bool {
            assertUnimplemented()
        }
        
        @safe nonisolated(unsafe) var image: GraphicsImage { // 0x0
            didSet {
                let options = self.styleResolverMode.options
                
                if let contents = self.image.contents {
                    if case .vectorGlyph(let glyph) = contents {
                        // <+108>
                        self.styleResolverMode = _ShapeStyle_ResolverMode(
                            rbSymbolStyleMask: glyph.animator.styleMask,
                            location: glyph.location
                        )
                    } else {
                        // <+244>
                        self.styleResolverMode = _ShapeStyle_ResolverMode(
                            foregroundLevels: (self.image.maskColor != nil) ? 1 : 0,
                            options: []
                        )
                    }
                } else {
                    // <+236>
                    self.styleResolverMode = _ShapeStyle_ResolverMode(
                        foregroundLevels: 0,
                        options: []
                    )
                }
                
                if options.contains(.background) {
                    self.styleResolverMode.options.formUnion(.background)
                } else {
                    self.styleResolverMode.options.subtract(.background)
                }
            }
        }
        
        private(set) var label: AccessibilityImageLabel? // 0x70
        @EquatableOptionalObject private var basePlatformItemImage: AnyObject? // 0x90
        @IndirectOptional var layoutMetrics: Image.LayoutMetrics? = nil // 0x98
        private(set) var decorative: Bool // 0xa0
        private var backgroundShape: SymbolVariants.Shape? = nil // 0xa1
        private var backgroundCornerRadius: Float? // 0xa4
        var styleResolverMode: _ShapeStyle_ResolverMode // 0xb0
        
        package nonisolated static func _makeView(view: _GraphValue<Image.Resolved>, inputs: _ViewInputs) -> _ViewOutputs {
            /*
             view -> x0 -> sp + 0x3c
             inputs -> x1
             */
            // x19 + 0x180 (sp + 0x500)
            let copy_1 = inputs
            // x19 + 0xc0 (sp + 0x440)
            var copy_2 = inputs
            
            let w22: Bool
            if copy_1.base.options.contains(.viewRequestsLayoutComputer) && isLinkedOnOrAfter(.v2) {
                // <+280>
                copy_2.base.options.subtract(.viewRequestsLayoutComputer)
                w22 = true
            } else {
                // <+144>
                w22 = false
            }
            
            // <+292>
            var outputs: _ViewOutputs
            if copy_1.preferences.contains(DisplayList.Key.self) || copy_1.preferences.contains(ViewRespondersKey.self) {
                // <+336>
                let pixelLength = copy_1.base.pixelLength
                
                if copy_1[ArchivedViewInput.self].flags.contains(.isArchived) {
                    // <+944>
                    let effect = Attribute(
                        ContentTransitionEffect.Init(
                            environment: copy_1.environment,
                            defaultTransition: .fadeIfDifferent
                        )
                    )
                    
                    let styles = copy_1.base.cachedEnvironment.value.resolvedShapeStyles(
                        for: copy_1,
                        role: .stroke,
                        mode: view.value.styleResolverMode
                    )
                    
                    // inlined
                    outputs = ContentTransitionEffect.makeDebuggableView(modifier: _GraphValue(effect), inputs: copy_2) { _, inputs in
                        return Image.Resolved.makeLeafView(
                            view: view,
                            inputs: inputs,
                            styles: styles,
                            interpolatorGroup: nil,
                            data: Image.Resolved.UpdateData(
                                time: copy_1.time,
                                position: copy_1.position,
                                size: copy_1.size,
                                pixelLength: pixelLength,
                                needsPrepare: false
                            )
                        )
                    }
                    
                    // <+2956>
                } else {
                    // <+528>
                    let interpolatorGroup = _ShapeStyle_InterpolatorGroup()
                    copy_2.containerPosition = copy_1.animatedPosition()
                    
                    let styles = copy_1.base.cachedEnvironment.value.resolvedShapeStyles(
                        for: copy_1,
                        role: .stroke,
                        mode: view.value.styleResolverMode
                    )
                    
                    let data = Image.Resolved.UpdateData(
                        time: copy_1.time,
                        position: copy_1.position,
                        size: copy_1.size,
                        pixelLength: pixelLength,
                        needsPrepare: !copy_1[UsingGraphicsRenderer.self]
                    )
                    
                    outputs = Image.Resolved.makeLeafView(
                        view: view,
                        inputs: copy_2,
                        styles: styles,
                        interpolatorGroup: interpolatorGroup,
                        data: data
                    )
                    
                    // <+900>
                    // inlined
                    outputs.interpolateDisplayList(
                        group: interpolatorGroup,
                        content: view.value,
                        inputs: copy_1,
                        animatesSize: true
                    )
                    
                    // <+2204>
                }
            } else {
                // <+1544>
                outputs = _ViewOutputs()
            }
            
            if w22 {
                // <+2224>
                outputs.layoutComputer = Attribute(ResolvedImageLayoutComputer(image: view.value))
            } else {
                // inlined
                Image.Resolved.makeLeafLayout(&outputs, view: view, inputs: copy_2)
            }
            
            // <+3084>
            if
                let rep = copy_1.requestedImageRepresentation,
                rep.shouldMakeRepresentation(inputs: copy_1)
            {
                // <+3096>
                let tintColor = copy_1.base.cachedEnvironment.value.attribute(id: .tintColor) { environment in
                    // $s7SwiftUI12_GraphInputsVAAE9tintColor09AttributeC00G0VyAA0F0VSgGvgAjA17EnvironmentValuesVcfu_32a6867a09b2da4ff42273561760cea5d5AmJTf3nnpk_n
                    return environment.tintColor
                }
                
                let foregroundStyle = copy_1.base.cachedEnvironment.value.attribute(id: .foregroundStyle) { environment in
                    // $s7SwiftUI12_GraphInputsVAAE15foregroundStyle09AttributeC00G0VyAA08AnyShapeF0VSgGvgAjA17EnvironmentValuesVcfu_33_744d34856e1d62daaf6c17a20215c847AmJTf3nnpk_n
                    return environment.foregroundStyle
                }
                
                let context = Attribute(
                    Image.Resolved.MakeRepresentableContext(
                        image: view.value,
                        tintColor: tintColor,
                        foregroundStyle: foregroundStyle
                    )
                )
                
                rep.makeRepresentation(inputs: copy_1, context: context, outputs: &outputs)
            }
            
            return outputs
        }
        
        package nonisolated static func _makeViewList(view: _GraphValue<Image.Resolved>, inputs: _ViewListInputs) -> _ViewListOutputs {
            return .unaryViewList(view: view, inputs: inputs)
        }
        
        package nonisolated static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
            return 1
        }
        
        package func contains(points: UnsafeBufferPointer<Point3D>, size: CGSize) -> BitVector64 {
            assertUnimplemented()
        }
        
        package func contentPath(size: CGSize) -> Path {
            assertUnimplemented()
        }
        
        package func contentPath(size: CGSize, kind: ContentShapeKinds) -> Path {
            assertUnimplemented()
        }
        
        static var animatesSize: Bool {
            assertUnimplemented()
        }
        
        func mustUpdate(data: Self.ShapeUpdateData, position: Attribute<CGPoint>, environment: Attribute<EnvironmentValues>) -> Bool {
            assertUnimplemented()
        }
        
        func shape(in size: CGSize) -> (shape: _ShapeStyle_RenderedShape.Shape, frame: CGRect) {
            assertUnimplemented()
        }
        
        static var hasBackground: Bool {
            assertUnimplemented()
        }
        
        func backgroundShape(in size: CGSize) -> (shape: _ShapeStyle_RenderedShape.Shape, frame: CGRect) {
            assertUnimplemented()
        }
        
        func isClear(styles: _ShapeStyle_Pack) -> Bool {
            assertUnimplemented()
        }
        
        func finalPlacement(oldIndex: Int, oldPlacedSubviews: [_LazyLayout_PlacedSubview], newPlacedSubviews: [_LazyLayout_PlacedSubview], wasRemovedFromSubviews: Bool, context: AnyRuleContext) -> _Placement {
            assertUnimplemented()
        }
        
        package func spacing() -> Spacing {
            assertUnimplemented()
        }
        
        package func sizeThatFits(in proposedSize: _ProposedSize) -> CGSize {
            assertUnimplemented()
        }
        
        static var defaultTransition: ContentTransition {
            assertUnimplemented()
        }
        
        func requiresTransition(to other: Self) -> Bool {
            assertUnimplemented()
        }
        
        var appliesTransitionsForSizeChanges: Bool {
            assertUnimplemented()
        }
        
        var addsDrawingGroup: Bool {
            assertUnimplemented()
        }
        
        func modifyTransition(state: inout ContentTransition.State, to other: Self) {
            assertUnimplemented()
        }
        
        func defaultAnimation(to other: Self) -> Animation? {
            assertUnimplemented()
        }
        
        package func resolve(in context: ImageResolutionContext) -> Image.Resolved {
            assertUnimplemented()
        }
        
        package func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
            assertUnimplemented()
        }
    }
}

extension Image.Resolved {
    nonisolated init(
        image: GraphicsImage,
        decorative: Bool,
        label: AccessibilityImageLabel?,
        basePlatformItemImage: AnyObject?,
        backgroundShape: SymbolVariants.Shape?,
        backgroundCornerRadius: CGFloat?
    ) {
        self.image = image
        self.label = label
        self._basePlatformItemImage = EquatableOptionalObject(wrappedValue: basePlatformItemImage)
        self.decorative = decorative
        self.styleResolverMode = image.styleResolverMode
        self.backgroundShape = backgroundShape
        
        var options = self.styleResolverMode.options
        options.subtract(.background)
        
        if backgroundShape != nil {
            options.formUnion(.background)
        }
        
        self.styleResolverMode.options = options
        
        if let backgroundCornerRadius {
            self.backgroundCornerRadius = Float(backgroundCornerRadius)
        } else {
            self.backgroundCornerRadius = nil
        }
    }
    
    struct UpdateData {
        @Attribute fileprivate private(set) var time: Time
        @Attribute fileprivate private(set) var position: CGPoint
        @Attribute fileprivate private(set) var size: ViewSize
        @Attribute fileprivate private(set) var pixelLength: CGFloat
        fileprivate private(set) var needsPrepare: Bool
    }
    
    fileprivate struct MakeRepresentableContext : AsyncAttribute, Rule {
        @Attribute private(set) var image: Image.Resolved
        @Attribute private(set) var tintColor: Color?
        @Attribute private(set) var foregroundStyle: AnyShapeStyle?
        
        var value: PlatformImageRepresentableContext {
            assertUnimplemented()
        }
    }
}

extension Image {
    package struct NamedResolved {
        private var name: String
        //        private var location: Image.Location
        private var value: Float?
        //        private var symbolRenderingMode: SymbolRenderingMode.Storage?
        private var isTemplate: Bool
        private var environment: EnvironmentValues
    }
}

fileprivate struct ResolvedImageLayoutComputer : AsyncAttribute, StatefulRule {
    @Attribute private(set) var image: Image.Resolved
    
    typealias Value = LayoutComputer
    
    func updateValue() {
        self.update(to: ResolvedImageLayoutEngine(image: self.image))
    }
}

fileprivate struct ResolvedImageLayoutEngine : LayoutEngine {
    private(set) var image: Image.Resolved
    
    func layoutPriority() -> Double {
        assertUnimplemented()
    }
    
    func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    func requiresSpacingProjection() -> Bool {
        assertUnimplemented()
    }
    
    func spacing() -> Spacing {
        assertUnimplemented()
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        assertUnimplemented()
    }
    
    func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat {
        assertUnimplemented()
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize) -> _Placement {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        assertUnimplemented()
    }
    
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        assertUnimplemented()
    }
    
    func requiresTrueDepthLayout() -> Bool {
        assertUnimplemented()
    }
    
    var debugContentDescription: String? {
        assertUnimplemented()
    }
}
