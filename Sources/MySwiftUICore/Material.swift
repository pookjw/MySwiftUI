// 4075E3A4E56336DD739D990E781CBB12
package import Foundation

public struct Material : Sendable {
    package var id: Material.ID
    var flags: Material.ResolvedMaterial.Flags
    
    init(_ id: Material.ID) {
        self.id = id
        self.flags = []
    }
}

extension Material {
    public static let regular: Material = Material(.regular)
    public static let thick: Material = Material(.thick)
    public static let thin: Material = Material(.thin)
    public static let ultraThin: Material = Material(.ultraThin)
    public static let ultraThick: Material = Material(.ultraThick)
}

@available(iOS 15.0, macOS 12.0, *)
@available(tvOS, unavailable)
@available(watchOS, unavailable)
extension Material {
    public static let bar: Material = Material(.systemBars)
}

extension Material {
    package init<T : MaterialProvider>(provider: T) {
        assertUnimplemented()
    }
    
    package func provider<T : MaterialProvider>(ofType type: T.Type) -> T? {
        if case .provider(let provider) = self.id {
            return provider.as(T.self)
        } else {
            return nil
        }
    }
}

extension Material {
    enum Substrate {
        case caLayer
        case graphicsContext
        case archive
    }
}

extension Material : ShapeStyle {
    public typealias Resolved = Never
    
    @available(*, deprecated, message: "obsolete")
    nonisolated public static func _makeView<S>(view: _GraphValue<_ShapeView<S, Material>>, inputs: _ViewInputs) -> _ViewOutputs where S : Shape {
        assertUnimplemented()
    }
    
    public func _apply(to shape: inout _ShapeStyle_Shape) {
        assertUnimplemented()
    }
    
    public static func _apply(to type: inout _ShapeStyle_ShapeType) {
        assertUnimplemented()
    }
}

@available(iOS 18.0, macOS 15.0, tvOS 18.0, watchOS 11.0, visionOS 2.0, *)
extension Material {
    public func materialActiveAppearance(_ appearance: MaterialActiveAppearance) -> Material {
        assertUnimplemented()
    }
}

extension Material {
    package enum ID : Hashable, @unchecked Sendable {
        case ultraThin // 0x0, 0x3
        case thin // 0x1, 0x3
        case regular // 0x2, 0x3
        case thick // 0x3, 0x3
        case ultraThick // 0x4, 0x3
        case systemBars // 0x5, 0x3
        case intelligenceLightSource_Unreactive // 0x6, 0x3
        case intelligenceLightSource_AudioReactive // 0x7, 0x3
        case pinched // 0x8, 0x3
        case selected // 0x9, 0x3
        case disabled // 0xa, 0x3
        case vibrantGlassContent // 0xb, 0x3
        case darkerGlass // 0xc, 0x3
        case lighterGlass // 0xd, 0x3
        case ultraDarkerGlass // 0xe, 0x3
        indirect case coreMaterial(light: String, dark: String, bundle: Bundle?) // values, 0x0
        case provider(MaterialProviderBoxBase) // values, 0x1
        case layers(Material.Layers) // values, 0x2
    }
}

extension Material {
    package struct Layers : Hashable {
        private var layers: [Material.Layer]
        
        package func hash(into hasher: inout Hasher) {
            // noop
        }
    }
    
    package struct Layer : Equatable {
        private var storage: Material.Layer.Storage
        private var _opacity: Float
        private var _blendMode: GraphicsBlendMode
    }
    
    package struct Context {
        private var environment: EnvironmentValues
        private var role: ShapeRole? = nil
        var substrate: Material.Substrate? = nil
        private var shapeDimensions: ClosedRange<CGFloat>? = nil
        private var shapeMetrics: Material.ShapeMetrics? = nil
        
        init(environment: EnvironmentValues) {
            self.environment = environment
        }
    }
    
    package struct ForegroundStyle {
        private var storage: Material.ForegroundStyle.Storage
    }
    
    struct ShapeMetrics {
        private var minimumDistance: CGFloat
        private var minimumDistanceOfLargestArea: CGFloat
        private var maximumDistance: CGFloat
    }
    
    struct StatefulContext {
        // TODO
    }
}

extension Material.ForegroundStyle {
    fileprivate enum Storage {
        case color(Color.Resolved)
        case colorBlend(Color.Resolved, GraphicsContext.BlendMode)
        case colorMatrix(GraphicsFilter.VibrantColorMatrix)
    }
}

extension Material.Layer {
    enum Storage : Equatable {
        case color(Color.ResolvedHDR)
        case backdropSwiftUI(BackdropEffect)
        case sdfLayer(Material.Layer.SDFLayer)
        case intelligenceLightSource(IntelligenceLightSourceLayer)
    }
    
    package struct SDFLayer : Equatable {
        package static func == (lhs: Material.Layer.SDFLayer, rhs: Material.Layer.SDFLayer) -> Bool {
            assertUnimplemented()
        }
        
        private(set) var style: SDFStyle
        private var options: Material.Layer.SDFLayer.Options
        private(set) var ovalizationAmount: Float
    }
}

extension Material.Layer.SDFLayer {
    struct Options : OptionSet {
        let rawValue: UInt32
    }
    
    enum Contents {
        // TODO
    }
}

extension Material.Layer.SDFLayer.Contents {
    struct GlassKeyFillHighlight {
        private var inset: CGFloat
        private var appliesDisplayAngle: Bool
        private var curvature: CGFloat
        private var keyColor: Color.ResolvedHDR
        private var keyAngle: Angle
        private var keyHeight: CGFloat
        private var keySpread: Angle
        private var keyAmount: CGFloat
        private var fillColor: Color.ResolvedHDR
        private var fillAngle: Angle
        private var fillHeight: CGFloat
        private var fillSpread: Angle
        private var fillAmount: CGFloat
    }
}

package protocol MaterialProvider {
    func resolveLayers(in context: Material.Context) -> [Material.Layer]
    func resolveForegroundStyle(level: Int, in context: Material.Context) -> Material.ForegroundStyle?
    func resolveAdaptiveColor(_ color: Color.ResolvedHDR, in context: Material.Context) -> Material.ForegroundStyle
    func foregroundEnvironment(_ environment: inout EnvironmentValues, for: Material)
    func resolveBackgroundStyle(level: Int, in context: Material.Context) -> Material.ForegroundStyle?
}

extension MaterialProvider {
    package func resolveForegroundStyle(level: Int, in context: Material.Context) -> Material.ForegroundStyle? {
        assertUnimplemented()
    }
    
    package func resolveAdaptiveColor(_ color: Color.ResolvedHDR, in context: Material.Context) -> Material.ForegroundStyle {
        assertUnimplemented()
    }
    
    package func foregroundEnvironment(_ environment: inout EnvironmentValues, for: Material) {
        assertUnimplemented()
    }
    
    package func resolveBackgroundStyle(level: Int, in context: Material.Context) -> Material.ForegroundStyle? {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    var systemMaterialDefinition: (any SystemMaterialDefinition.Type)? {
        get {
            return self[SystemMaterialDefinitionKey.self]?.type
        }
        set {
            if let newValue {
                self[SystemMaterialDefinitionKey.self] = SystemMaterialDefinitionKey.Wrapper(type: newValue)
            } else {
                self[SystemMaterialDefinitionKey.self] = nil
            }
        }
    }
    
    func materialProvider(for material: Material) -> MaterialProviderBoxBase? {
        if case .provider(let provider) = material.id {
            return provider
        }
        
        guard
            let systemMaterialDefinition,
            let provider = systemMaterialDefinition.provider(for: material)
        else {
            return nil
        }
        
        func project<T : MaterialProvider>(provider: T) -> MaterialProviderBoxBase {
            return MaterialProviderBox(provider)
        }
        
        return _openExistential(provider, do: project(provider:))
    }
}

protocol SystemMaterialDefinition : AnyObject {
    static func provider(for: Material) -> (any MaterialProvider)?
}

fileprivate struct SystemMaterialDefinitionKey : EnvironmentKey {
    static var defaultValue: SystemMaterialDefinitionKey.Wrapper? {
        return nil
    }
}

extension SystemMaterialDefinitionKey {
    struct Wrapper : Equatable {
        static func == (lhs: SystemMaterialDefinitionKey.Wrapper, rhs: SystemMaterialDefinitionKey.Wrapper) -> Bool {
            return lhs.type == rhs.type
        }
        
        private(set) var type: any SystemMaterialDefinition.Type
    }
}

package class MaterialProviderBoxBase : Hashable {
    package static func == (lhs: MaterialProviderBoxBase, rhs: MaterialProviderBoxBase) -> Bool {
        return lhs.isEqual(to: rhs)
    }
    
    func resolveLayers(in context: Material.Context) -> Material.Layers {
        fatalError() // abstract
    }
    
    func applyForegroundStyle(to shape: inout _ShapeStyle_Shape) {
        fatalError() // abstract
    }
    
    func applyBackgroundStyle(to shape: inout _ShapeStyle_Shape) -> Bool {
        fatalError() // abstract
    }
    
    func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        fatalError() // abstract
    }
    
    func foregroundEnvironment(_ environment: inout EnvironmentValues, for material: Material) {
        fatalError() // abstract
    }
    
    var hasState: Bool {
        return false
    }
    
    func updateState(_ state: AnyEquatable?, in context: inout Material.StatefulContext) -> AnyEquatable? {
        fatalError() // abstract
    }
    
    func applyingState(_ state: AnyEquatable?) -> Material {
        fatalError() // abstract
    }
    
    var animatableData: _AnyAnimatableData? {
        return nil
    }
    
    func setAnimatableData(_ newValue: _AnyAnimatableData) -> MaterialProviderBoxBase {
        return self
    }
    
    func `as`<T>(_ type: T.Type) -> T? {
        fatalError() // abstract
    }
    
    func isEqual(to other: MaterialProviderBoxBase) -> Bool {
        fatalError() // abstract
    }
    
    package func hash(into hasher: inout Hasher) {
        fatalError() // abstract
    }
    
    package var hashValue: Int {
        var hasher = Hasher()
        self.hash(into: &hasher)
        return hasher.finalize()
    }
    
    init() {
    }
}

fileprivate final class MaterialProviderBox<U : MaterialProvider> : MaterialProviderBoxBase {
    let provider: U
    
    init(_ provider: U) {
        self.provider = provider
    }
    
    override func resolveLayers(in context: Material.Context) -> Material.Layers {
        assertUnimplemented()
    }
    
    override func applyForegroundStyle(to shape: inout _ShapeStyle_Shape) {
        assertUnimplemented()
    }
    
    override func applyBackgroundStyle(to shape: inout _ShapeStyle_Shape) -> Bool {
        assertUnimplemented()
    }
    
    override func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        assertUnimplemented()
    }
    
    override func foregroundEnvironment(_ environment: inout EnvironmentValues, for material: Material) {
        assertUnimplemented()
    }
    
    override func isEqual(to other: MaterialProviderBoxBase) -> Bool {
        assertUnimplemented()
    }
    
    override func `as`<T>(_ type: T.Type) -> T? {
        assertUnimplemented()
    }
    
    override func hash(into hasher: inout Hasher) {
        assertUnimplemented()
    }
}

extension ShapeStyle where Self == Material {
    @_alwaysEmitIntoClient public static var regularMaterial: Material {
        return .regular
    }
    
    @_alwaysEmitIntoClient public static var thickMaterial: Material {
        return .thick
    }
    
    @_alwaysEmitIntoClient public static var thinMaterial: Material {
        return .thin
    }
    
    @_alwaysEmitIntoClient public static var ultraThinMaterial: Material {
        return .ultraThin
    }
    
    @_alwaysEmitIntoClient public static var ultraThickMaterial: Material {
        return .ultraThick
    }
    
    @_alwaysEmitIntoClient public static var bar: Material {
        return .bar
    }
}

extension Material {
    package static var experimentalGlassMaterial: Material {
        fatalError()
    }
    
    package static var vibrantGlassContent: Material {
        return Material(.vibrantGlassContent)
    }
    
    package static var darkerGlass: Material {
        return Material(.darkerGlass)
    }
    
    package static var lighterGlass: Material {
        return Material(.lighterGlass)
    }
    
    package static var ultraDarkerGlass: Material {
        return Material(.ultraDarkerGlass)
    }
    
    package static var modal: Material {
        fatalError("unsupported platform")
    }
    
    package static var toolbarButton: Material {
        fatalError("unsupported platform")
    }
    
    package static func _intelligenceLightSource(prefersAudioReactivity: Bool) -> Material {
        return Material(.intelligenceLightSource_Unreactive)
    }
}

extension _ViewInputs {
    var materialSubstrate: Material.Substrate? {
        if self[UsingGraphicsRenderer.self] {
            return .graphicsContext
        }
        
        let inputValue = self[ArchivedViewInput.self]
        
        if inputValue.isArchived {
            return .archive
        } else {
            return .caLayer
        }
    }
}

struct UsingGraphicsRenderer : ViewInput {
    static var defaultValue: Bool {
        return false
    }
}

struct ForegroundMaterialStyle : ShapeStyle, PrimitiveShapeStyle {
    var material: Material
    
    init(material: Material) {
        self.material = material
    }
    
    func _apply(to shape: inout _ShapeStyle_Shape) {
        /*
         self -> x20
         shape -> x0 -> x19
         */
        if case .provider(let provider) = self.material.id {
            // <+188>
            provider.applyForegroundStyle(to: &shape)
        } else {
            // <+64>
            if
                let definition = shape.environment.systemMaterialDefinition,
                let materialProvider = definition.provider(for: self.material)
            {
                func project<T : MaterialProvider>(provider: T) -> MaterialProviderBoxBase {
                    return MaterialProviderBox<T>(provider)
                }
                
                let provider = _openExistential(materialProvider, do: project(provider:))
                provider.applyForegroundStyle(to: &shape)
            } else {
                // <+252>
                switch shape.operation {
                case .prepareText(_):
                    // <+308>
                    shape.result = .preparedText(.foregroundKeyColor)
                case .resolveStyle(let name, let levels):
                    // <+276>
                    guard !levels.isEmpty else {
                        return
                    }
                    
                    let style = shape.resolveStyle(level: levels.lowerBound, material: self.material)
                    
                    var pack: _ShapeStyle_Pack
                    if case .pack(let _pack) = shape.result {
                        pack = _pack
                        shape.result = .none
                    } else {
                        pack = _ShapeStyle_Pack()
                    }
                    
                    pack[name, levels.lowerBound] = style
                    shape.result = .pack(pack)
                case .fallbackColor(_):
                    // <+332>
                    SystemColorsStyle()._apply(to: &shape)
                case .copyStyle(_):
                    break
                case .modifyBackground(_):
                    break
                case .multiLevel:
                    break
                case .primaryStyle:
                    break
                }
            }
        }
    }
    
    static func _apply(to type: inout _ShapeStyle_ShapeType) {
        // noop
    }
}
