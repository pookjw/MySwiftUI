// A3C1DB6976F54697C11EFA754256BBD1
package import Spatial
package import CoreGraphics
internal import AttributeGraph

extension Image {
    package struct Resolved : UnaryView, PrimitiveView, ShapeStyledLeafView, LeafViewLayout, InterpolatableContent, ImageProvider {
        package static func == (lhs: Image.Resolved, rhs: Image.Resolved) -> Bool {
            assertUnimplemented()
        }
        
        private(set) var image: GraphicsImage { // 0x0
            didSet {
                assertUnimplemented()
            }
        }
        //        private var label: AccessibilityImageLabel? // 0x70
        //        private var _basePlatformItemImage: EquatableOptionalObject<AnyObject> // 0x90
        //        private var _layoutMetrics: IndirectOptional<Image.LayoutMetrics> // 0x98
        private var decorative: Bool // 0xa0
        //        private var backgroundShape: SymbolVariants.Shape? // 0xa1
        private var backgroundCornerRadius: Float? // 0xa4
        private var styleResolverMode: _ShapeStyle_ResolverMode // 0xb0
        
        package nonisolated static func _makeView(view: _GraphValue<Image.Resolved>, inputs: _ViewInputs) -> _ViewOutputs {
            assertUnimplemented()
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
