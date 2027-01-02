// BE2D783904D422377BBEBAC3C942583C
public import CoreGraphics
public import Foundation
public import DeveloperToolsSupport
public import CoreTransferable
internal import RenderBox
internal import AttributeGraph
internal import CoreUI

@frozen public struct Image : Equatable, Sendable {
    package var provider: AnyImageProviderBox
    
    public static func == (lhs: Image, rhs: Image) -> Bool {
        assertUnimplemented()
    }
    
    package init<T : ImageProvider>(_ provider: T) {
        self.provider = ImageProviderBox(provider)
    } 
}

extension Image : View {
    nonisolated public static func _makeView(view: _GraphValue<Image>, inputs: _ViewInputs) -> _ViewOutputs {
        if inputs[ShouldAttachScrollEdgeEffectTag.self] && !inputs[UsingGraphicsRenderer.self] {
            // <+148>
            let outputs = PlatformScrollEdgeEffectTagDefinition.apply(inputs: inputs) { graph, inputs in
                // $s7SwiftUI5ImageV9_makeView4view6inputsAA01_E7OutputsVAA11_GraphValueVyACG_AA01_E6InputsVtFZAhA01_I0V_AMtcfU_TA
                return Image.makeImageAttributes(view: view, inputs: inputs)
            }
            
            if let outputs {
                return outputs
            } else {
                return Image.makeImageAttributes(view: view, inputs: inputs)
            }
        } else {
            // <+68>
            return Image.makeImageAttributes(view: view, inputs: inputs)
        }
    }
    
    nonisolated public static func _makeViewList(view: _GraphValue<Image>, inputs: _ViewListInputs) -> _ViewListOutputs {
        if inputs[RequestedLeafContentType.self] {
            // <+68>
            var inputs = inputs
            
            if var traitKeys = inputs.traitKeys {
                traitKeys.insert(LeafContentType.TraitKey.self)
                inputs.traitKeys = traitKeys
            }
            
            let traits = Image.WriteIconTrait(traits: OptionalAttribute(inputs.$traits))
            inputs.$traits = Attribute(traits)
            
            return .unaryViewList(view: view, inputs: inputs)
        } else {
            // <+300>
            return .unaryViewList(view: view, inputs: inputs)
        }
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        return 1
    }
    
    @available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
    public typealias Body = Never
}

extension Image : PrimitiveView {}

extension Image {
    fileprivate static func makeImageAttributes(view: _GraphValue<Image>, inputs: _ViewInputs) -> _ViewOutputs {
        var styleInputs = inputs
        
        if let last = styleInputs.base.popLast(Image.Style.self) {
            return last._makeImageView(view: view, inputs: styleInputs)
        }
        
        // <+240>
        let archivedViewInput = inputs[ArchivedViewInput.self]
        var options: ImageResolutionContext.Options
        if archivedViewInput.flags.contains(.isArchived) {
            // <+344>
            options = [.isArchived, .preservesVectors]
            
            if archivedViewInput.flags.contains(.assetCatalogRefences) {
                // <+376>
                options = [.isArchived, .useCatalogReferences, .preservesVectors]
                
                if inputs.base.options.contains(.animationsDisabled) {
                    // <+388>
                    options = [.isArchived, .useCatalogReferences, .animationsDisabled, .preservesVectors]
                    
                    if inputs[UsingGraphicsRenderer.self] {
                        options.formUnion([.preservesVectors])
                    }
                } else {
                    if inputs[UsingGraphicsRenderer.self] {
                        options = [.isArchived, .useCatalogReferences, .preservesVectors]
                    }
                }
            } else {
                // <+356>
                if inputs.base.options.contains(.animationsDisabled) {
                    // <+396>
                    options = [.isArchived, .animationsDisabled, .preservesVectors]
                    
                    if inputs[UsingGraphicsRenderer.self] {
                        options.formUnion([.preservesVectors])
                    }
                } else {
                    options = [.isArchived, .preservesVectors]
                    
                    if inputs[UsingGraphicsRenderer.self] {
                        options = [.isArchived, .preservesVectors]
                    }
                }
            }
        } else {
            // <+300>
            if inputs.base.options.contains(.animationsDisabled) {
                // <+368>
                options = [.animationsDisabled]
                
                if inputs[UsingGraphicsRenderer.self] {
                    options.formUnion([.preservesVectors])
                }
            } else {
                options = []
                
                if inputs[UsingGraphicsRenderer.self] {
                    options.formUnion([.preservesVectors])
                }
            }
        }
        
        var outputs = _ViewOutputs()
        
        Image.makeImageViewChild(
            inputs.base.imageAccessibilityProvider,
            image: view.value,
            options: options,
            inputs: inputs,
            outputs: &outputs
        )
        
        guard
            let rep = inputs.base.requestedNamedImageRepresentation,
            rep.shouldMakeRepresentation(inputs: inputs)
        else {
            return outputs
        }
        
        let context = Attribute(Image.MakeRepresentableContext(image: view.value, environment: inputs.environment))
        
        rep.makeRepresentation(
            inputs: inputs,
            context: context,
            outputs: &outputs
        )
        
        return outputs
    }
    
    fileprivate static func makeImageViewChild<T : ImageAccessibilityProvider>(
        _: T.Type,
        image: Attribute<Image>,
        options: ImageResolutionContext.Options,
        inputs: _ViewInputs,
        outputs: inout _ViewOutputs
    ) {
        let child = Image.ImageViewChild<T>(
            view: image,
            environment: inputs.environment,
            transaction: inputs.transaction,
            position: inputs.position,
            size: inputs.size,
            transform: inputs.transform,
            options: options,
            parentID: inputs.scrapeableParentID,
            symbolAnimator: nil,
            symbolEffects: _SymbolEffect.Phase()
        )
        
        let body = Attribute(child)
        
        if inputs.base.options.contains(.viewNeedsGeometry) && inputs.preferences.contains(DisplayList.Key.self) {
            body.flags = inputs.base.options.contains([.doNotScrape]) ? [.unknown0] : [.unknown0, .unknown3]
        } else {
            body.flags = [.unknown0]
        }
        
        // <+620>
        var inputs = inputs
        inputs.base.options.formUnion(.doNotScrape)
        
        outputs = T.Body.makeDebuggableView(view: _GraphValue(body), inputs: inputs)
    }
}

extension Image {
    @frozen public enum Orientation : UInt8, CaseIterable, Hashable {
        case up = 0
        case upMirrored = 2
        case down = 6
        case downMirrored = 4
        case left = 1
        case leftMirrored = 3
        case right = 7
        case rightMirrored = 5
        
        init?(exifValue: Int) {
            assertUnimplemented()
        }
    }
}

extension Image {
    package struct ResizingInfo {
        private(set) var capInsets: EdgeInsets
        private var mode: Image.ResizingMode
        
        package init(capInsets: EdgeInsets, mode: Image.ResizingMode) {
            self.capInsets = capInsets
            self.mode = mode
        }
    }
    
    public enum ResizingMode : Sendable {
        case tile
        case stretch
    }
    
    public func resizable(capInsets: EdgeInsets = EdgeInsets(), resizingMode: Image.ResizingMode = .stretch) -> Image {
        return Image(
            ResizableProvider(
                base: self,
                capInsets: capInsets,
                resizingMode: resizingMode
            )
        )
    }
}

extension Image {
    public enum Interpolation : Sendable {
        case none
        case low
        case medium
        case high
        
        public static func == (a: Image.Interpolation, b: Image.Interpolation) -> Bool {
            assertUnimplemented()
        }
        
        public func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
    }
}

extension Image {
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
    @available(watchOS, unavailable)
    public struct DynamicRange : Hashable, Sendable {
        public static let standard: Image.DynamicRange = Image.DynamicRange(storage: .standard)
        public static let constrainedHigh: Image.DynamicRange = Image.DynamicRange(storage: .constrainedHigh)
        public static let high: Image.DynamicRange = Image.DynamicRange(storage: .high)
        
        package private(set) var storage: Image.DynamicRange.Storage
        
        init(storage: Image.DynamicRange.Storage) {
            self.storage = storage
        }
        
        var maxHeadroom: Float {
            switch self.storage {
            case .standard:
                return 1
            case .constrainedHigh:
                return 2
            case .high:
                return .infinity
            }
        }
    }
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
    @available(watchOS, unavailable)
    public func allowedDynamicRange(_ range: Image.DynamicRange?) -> Image {
        assertUnimplemented()
    }
}

extension Image.ResizingMode : Hashable {}
extension Image.Interpolation : Hashable {}
extension Image.Orientation : Sendable {}
extension Image.Orientation : BitwiseCopyable {}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension Image.DynamicRange {
    package enum Storage : UInt8, Comparable {
        case standard
        case constrainedHigh
        case high
        
        package static func < (lhs: Image.DynamicRange.Storage, rhs: Image.DynamicRange.Storage) -> Bool {
            return lhs.rawValue < rhs.rawValue
        }
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
@available(watchOS, unavailable)
extension Image.DynamicRange : ProtobufEnum {
    package var protobufValue: UInt {
        assertUnimplemented()
    }
    
    package init?(protobufValue: UInt) {
        assertUnimplemented()
    }
}

extension Image {
    public enum TemplateRenderingMode : Sendable {
        case template
        case original
    }
    
    @available(macOS 11.0, *)
    public enum Scale : Hashable, Sendable {
        case small
        case medium
        case large
    }
}

extension Image {
    public static let _mainNamedBundle: Bundle? = { assertUnimplemented() }()
}

extension Image {
    public init(_ name: String, bundle: Bundle? = nil) {
        self.init(
            name,
            bundle: bundle,
            label: Text(
                LocalizedStringKey(name),
                tableName: nil,
                bundle: bundle,
                comment: nil
            )
        )
    }
    
    public init(_ name: String, bundle: Bundle? = nil, label: Text) {
        self.init(
            Image.NamedImageProvider(
                name: name,
                value: nil,
                location: .bundle(bundle ?? .main),
                label: .text(label),
                decorative: false,
                backupLocation: nil
            )
        )
    }
    
    public init(decorative name: String, bundle: Bundle? = nil) {
        assertUnimplemented()
    }
    
    @available(macOS 11.0, *)
    public init(systemName: String) {
        self.init(
            Image.NamedImageProvider(
                name: systemName,
                value: nil,
                location: .system,
                label: .systemSymbol(systemName),
                decorative: false,
                backupLocation: nil
            )
        )
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public init(_internalSystemName systemName: String) {
        assertUnimplemented()
    }
}

@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
extension Image {
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(systemName: String, variableValue: Double?) {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(_internalSystemName systemName: String, variableValue: Double?) {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(_ name: String, variableValue: Double?, bundle: Bundle? = nil) {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(_ name: String, variableValue: Double?, bundle: Bundle? = nil, label: Text) {
        assertUnimplemented()
    }
    
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(decorative name: String, variableValue: Double?, bundle: Bundle? = nil) {
        assertUnimplemented()
    }
}

extension Image {
    @available(*, deprecated, message: "Use .renderingMode(.original)")
    public init(_systemName systemName: String, colorPalette: [Color]? = nil) {
        assertUnimplemented()
    }
    
    @available(*, deprecated, message: "Use .renderingMode(.original)")
    public init(_internalSystemName systemName: String, colorPalette: [Color]? = nil) {
        assertUnimplemented()
    }
}

extension Image {
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    public init(_ resource: ImageResource) {
        assertUnimplemented()
    }
}

extension Image {
    public init(_ cgImage: CGImage, scale: CGFloat, orientation: Image.Orientation = .up, label: Text) {
        assertUnimplemented()
    }
    
    public init(decorative cgImage: CGImage, scale: CGFloat, orientation: Image.Orientation = .up) {
        assertUnimplemented()
    }
}

extension Image {
    @available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
    public init(size: CGSize, label: Text? = nil, opaque: Bool = false, colorMode: ColorRenderingMode = .nonLinear, renderer: @escaping (inout GraphicsContext) -> Void) {
        assertUnimplemented()
    }
}

extension Image {
    public func interpolation(_ interpolation: Image.Interpolation) -> Image {
        assertUnimplemented()
    }
    
    public func antialiased(_ isAntialiased: Bool) -> Image {
        assertUnimplemented()
    }
}

extension Image {
    @available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
    public func symbolRenderingMode(_ mode: SymbolRenderingMode?) -> Image {
        assertUnimplemented()
    }
}

extension Image {
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public func symbolVariableValueMode(_ mode: SymbolVariableValueMode?) -> Image {
        assertUnimplemented()
    }
}

extension Image {
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public func symbolColorRenderingMode(_ mode: SymbolColorRenderingMode?) -> Image {
        assertUnimplemented()
    }
}

extension Image.TemplateRenderingMode : Hashable {}

extension EnvironmentValues {
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
    @available(watchOS, unavailable)
    public var allowedDynamicRange: Image.DynamicRange? {
        get { assertUnimplemented() }
        set { assertUnimplemented() }
    }
    
    @available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
    public var symbolRenderingMode: SymbolRenderingMode? {
        get { assertUnimplemented() }
        set { assertUnimplemented() }
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public var symbolVariableValueMode: SymbolVariableValueMode? {
        get { assertUnimplemented() }
        set { assertUnimplemented() }
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public var symbolColorRenderingMode: SymbolColorRenderingMode? {
        get { assertUnimplemented() }
        set { assertUnimplemented() }
    }
}

extension View {
    @available(macOS 11.0, *)
    @inlinable nonisolated public func imageScale(_ scale: Image.Scale) -> some View {
        environment(\.imageScale, scale)
    }
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, *)
    @available(watchOS, unavailable)
    @_alwaysEmitIntoClient nonisolated public func allowedDynamicRange(_ range: Image.DynamicRange?) -> some View {
        environment(\.allowedDynamicRange, range)
    }
    
    @available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
    @inlinable nonisolated public func symbolRenderingMode(_ mode: SymbolRenderingMode?) -> some View {
        environment(\.symbolRenderingMode, mode)
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    @_alwaysEmitIntoClient nonisolated public func symbolVariableValueMode(_ mode: SymbolVariableValueMode?) -> some View {
        environment(\.symbolVariableValueMode, mode)
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    @_alwaysEmitIntoClient nonisolated public func symbolColorRenderingMode(_ mode: SymbolColorRenderingMode?) -> some View {
        environment(\.symbolColorRenderingMode, mode)
    }
}

package struct ImageResolutionContext {
    package private(set) var environment: EnvironmentValues // 0x0
    fileprivate(set) var symbolAnimator: RBSymbolAnimator? = nil // 0x10
    private(set) var textStyle: Text.Style? // 0x18 (offset field)
    private var transaction: OptionalAttribute<Transaction> // 0x1c (offset field)
    private var symbolRenderingOptions = SymbolRenderingOptions(renderingMode: nil, variableValueMode: nil, colorMode: nil) // 0x20 (offset field)
    private var allowedDynamicRange: Image.DynamicRange? // 0x24 (offset field)
    var options: ImageResolutionContext.Options = [.inferSymbolRenderingMode] // 0x28 (offset field)
    
    package var symbolRenderingMode: SymbolRenderingMode? {
        get {
            return self.symbolRenderingOptions.renderingMode
        }
        set {
            self.symbolRenderingOptions.renderingMode = newValue
        }
    }
    
    init(
        environment: EnvironmentValues,
        textStyle: Text.Style?,
        transaction: OptionalAttribute<Transaction> = OptionalAttribute()
    ) {
        self.environment = environment
        self.textStyle = textStyle
        self.transaction = transaction
    }
    
    func willUpdateVectorGlyph(to glyph: CUINamedVectorGlyph, variableValue: CGFloat) -> Bool {
        assertUnimplemented()
    }
    
    func updateSymbolAnimator(_ animator: RBSymbolAnimator) {
        var optionsCache: SymbolRenderingOptions? = nil
        
        var envOptions: SymbolRenderingOptions {
            if let optionsCache {
                return optionsCache
            }
            
            let options = self.environment.symbolRenderingOptions
            optionsCache = options
            return options
        }
        
        let renderingMode: RBSymbolRenderingMode
        if let mode = self.symbolRenderingOptions.renderingMode ?? envOptions.renderingMode {
            // <+176>
            switch mode.storage {
            case .monochrome:
                renderingMode = .unknown1
            case .multicolor:
                renderingMode = .unknown2
            case .hierarchical:
                renderingMode = .unknown3
            case .palette:
                renderingMode = .unknown4
            case .preferred:
                renderingMode = .unknown0
            case .hierarchicalUnlessSlashed:
                renderingMode = .unknown128
            case .hierarchicalSlashBadge:
                renderingMode = .unknown129
            case .paletteSlashBadge:
                renderingMode = .unknown130
            }
        } else {
            // <+96>
            if ForegroundStyle().isMultiLevel(in: self.environment) {
                // <+108>
                renderingMode = .unknown4
                // <+188>
            } else {
                // <+116>
                if self.options.contains(.inferSymbolRenderingMode) {
                    // <+136>
                    if let mode = SymbolRenderingMode.preferredIfEnabled {
                        // <+176>
                        switch mode.storage {
                        case .monochrome:
                            renderingMode = .unknown1
                        case .multicolor:
                            renderingMode = .unknown2
                        case .hierarchical:
                            renderingMode = .unknown3
                        case .palette:
                            renderingMode = .unknown4
                        case .preferred:
                            renderingMode = .unknown0
                        case .hierarchicalUnlessSlashed:
                            renderingMode = .unknown128
                        case .hierarchicalSlashBadge:
                            renderingMode = .unknown129
                        case .paletteSlashBadge:
                            renderingMode = .unknown130
                        }
                    } else {
                        renderingMode = .unknown1
                    }
                } else {
                    renderingMode = .unknown255
                }
            }
        }
        
        animator.renderingMode = renderingMode
        
        var renderingOptions: RBSymbolRenderingOptions
        if let colorMode = self.symbolRenderingOptions.colorMode ?? envOptions.colorMode {
            // <+244>
            renderingOptions = (colorMode == .flat) ? [.unknown1] : [.unknown0]
        } else {
            // <+236>
            renderingOptions = []
        }
        
        // <+256>
        if let variableValueMode = self.symbolRenderingOptions.variableValueMode ?? envOptions.variableValueMode {
            if variableValueMode == .draw {
                renderingOptions.formUnion([.unknown5])
            } else {
                renderingOptions.formUnion([.unknown4])
            }
        } else {
            // <+316>
        }
        
        animator.renderingOptions = renderingOptions
    }
    
    package func effectiveAllowedDynamicRange(for graphicsImage: GraphicsImage) -> Image.DynamicRange {
        guard
            let contents = graphicsImage.contents,
            case .cgImage(let cgImage) = contents,
            let colorSpace = cgImage.colorSpace,
            CGColorSpaceUsesITUR_2100TF(colorSpace)
        else {
            return .standard
        }
        
        return self.environment.effectiveAllowedDynamicRange(explicitRange: self.allowedDynamicRange)
    }
}

extension ImageResolutionContext {
    struct Options : OptionSet {
        static var inferSymbolRenderingMode: ImageResolutionContext.Options {
            return ImageResolutionContext.Options(rawValue: 1 << 0)
        }
        
        static var isArchived: ImageResolutionContext.Options {
            return ImageResolutionContext.Options(rawValue: 1 << 1)
        }
        
        static var useCatalogReferences: ImageResolutionContext.Options {
            return ImageResolutionContext.Options(rawValue: 1 << 2)
        }
        
        static var animationsDisabled: ImageResolutionContext.Options {
            return ImageResolutionContext.Options(rawValue: 1 << 3)
        }
        
        static var preservesVectors: ImageResolutionContext.Options {
            return ImageResolutionContext.Options(rawValue: 1 << 4)
        }
        
        let rawValue: UInt8
    }
}

@available(iOS 16.0, macOS 13.0, tvOS 16.0, watchOS 9.0, *)
extension Image : Transferable {
    public static var transferRepresentation: some TransferRepresentation {
        ProxyRepresentation(exporting: { (_: Image) -> Data in
            assertUnimplemented()
        })
    }
}

extension Image {
    package static let redacted: Image = {
        assertUnimplemented()
    }()
    
    struct WriteIconTrait : Rule {
        @OptionalAttribute var traits: ViewTraitCollection?
        
        var value: ViewTraitCollection {
            assertUnimplemented()
        }
    }
    
    struct Style : ViewInput {
        static var defaultValue: Stack<any ImageStyleProtocol.Type> {
            return Stack()
        }
    }
    
    fileprivate struct MakeRepresentableContext : AsyncAttribute, Rule {
        @Attribute var image: Image
        @Attribute var environment: EnvironmentValues
        
        var value: PlatformNamedImageRepresentableContext {
            assertUnimplemented()
        }
    }
    
    fileprivate struct ImageViewChild<T : ImageAccessibilityProvider> : ScrapeableAttribute, AsyncAttribute, StatefulRule {
        @Attribute private var view: Image // 0x0
        @Attribute private var environment: EnvironmentValues // 0x4
        @Attribute private var transaction: Transaction // 0x8
        @Attribute private var position: CGPoint // 0xc
        @Attribute private var size: ViewSize // 0x10
        @Attribute private var transform: ViewTransform // 0x14
        private let options: ImageResolutionContext.Options // 0x18
        private let parentID: ScrapeableID // 0x1c
        private let tracker: PropertyList.Tracker // 0x20
        private var symbolAnimator: RBSymbolAnimator? // 0x28
        private var symbolEffects: _SymbolEffect.Phase // 0x30
        
        static func scrapeContent(from attribute: AnyAttribute) -> ScrapeableContent.Item? {
            assertUnimplemented()
        }
        
        init(
            view: Attribute<Image>,
            environment: Attribute<EnvironmentValues>,
            transaction: Attribute<Transaction>,
            position: Attribute<CGPoint>,
            size: Attribute<ViewSize>,
            transform: Attribute<ViewTransform>,
            options: ImageResolutionContext.Options,
            parentID: ScrapeableID,
            symbolAnimator: RBSymbolAnimator?,
            symbolEffects: _SymbolEffect.Phase
        ) {
            self._view = view
            self._environment = environment
            self._transaction = transaction
            self._position = position
            self._size = size
            self._transform = transform
            self.options = options
            self.parentID = parentID
            self.tracker = PropertyList.Tracker()
            self.symbolAnimator = symbolAnimator
            self.symbolEffects = symbolEffects
        }
        
        typealias Value = T.Body
        
        mutating func updateValue() {
            // <+260>
            // x19 + 0x60, w25
            let (view, viewChanged) = self.$view.changedValue(options: [])
            let (enviromment, envirommentChanged) = self.$environment.changedValue(options: [])
            
            if viewChanged {
                // <+352>
                // <+508>
            } else if envirommentChanged {
                // <+372>
                if self.tracker.hasDifferentUsedValues(enviromment.plist) {
                    // <+508>
                } else if self.hasValue {
                    // <+432>
                    return
                } else {
                    // <+508>
                }
            } else {
                // <+332>
                // <+420>
                if self.hasValue {
                    // <+432>
                    return
                } else {
                    // <+508>
                }
            }
            
            
            // <+508>
            self.tracker.reset()
            
            // <+624>
            let environment = EnvironmentValues(enviromment.plist, tracker: self.tracker)
            
            var context = ImageResolutionContext(
                environment: environment,
                textStyle: nil,
                transaction: OptionalAttribute(self.$transaction)
            )
            
            context.options.formUnion(self.options)
            context.symbolAnimator = self.symbolAnimator
            
            // x19 + 0xb0
            var resolved = view.provider.resolve(in: context)
            if
                let contents = resolved.image.contents,
                case .vectorGlyph(var glyph) = contents
            {
                // <+864>
                glyph.updateSymbolEffects(
                    &self.symbolEffects,
                    effects: environment.symbolEffects,
                    transaction: self.$transaction,
                    animationsDisabled: self.options.contains(.animationsDisabled)
                )
                
                resolved.image.contents = .vectorGlyph(glyph)
                self.symbolAnimator = glyph.animator
            } else {
                // <+1260>
                let image = resolved.image
                resolved.image = image
                self.symbolAnimator = nil
            }
            
            let configuration = AccessibilityImageConfiguration(
                image: view,
                label: resolved.label,
                isDecorative: resolved.decorative,
                isHidden: self.symbolEffects.hidden.isHidden
            )
            
            let body = T.makeView(resolved: resolved, configuration: configuration)
            self.value = body
        }
    }
    
    package struct LayoutMetrics {
        var baselineOffset: CGFloat // 0x0
        var capHeight: CGFloat // 0x8
        var contentSize: CGSize // 0x10
        var alignmentOrigin: CGPoint // 0x20
        var backgroundSize: CGSize // 0x30
        
        init(glyph: CUINamedVectorGlyph, flipsRightToLeft: Bool) {
            self.backgroundSize = .zero
            
            var d9 = glyph.baselineOffset
            self.baselineOffset = d9
            
            var d8 = glyph.capHeight
            self.capHeight = d8
            
            if isLinkedOnOrAfter(.v2_1) {
                // <+284>
                let alignmentRect = glyph.alignmentRect
                let d11 = alignmentRect.origin.x
                let d12 = alignmentRect.origin.y
                d9 = alignmentRect.size.width
                let d10 = alignmentRect.size.height
                
                self.alignmentOrigin = alignmentRect.origin
                
                let contentBounds = glyph.contentBounds
                self.contentSize = contentBounds.size
                
                guard flipsRightToLeft else {
                    return
                }
                
                d8 = contentBounds.size.width
                d9 = CGRect(x: d11, y: d12, width: d9, height: d10).maxX
                self.alignmentOrigin.x = d8 - d9
            } else if isLinkedOnOrAfter(.v2) {
                // <+388>
                self.alignmentOrigin = .zero
                self.contentSize = glyph.alignmentRect.size
            } else {
                // <+232>
                self.alignmentOrigin = CGPoint(x: 0, y: -d9)
                
                let alignmentRect = glyph.alignmentRect
                d9 = alignmentRect.size.width
                self.contentSize = CGSize(width: d9, height: d8)
            }
        }
        
        package init(baselineOffset: CGFloat, capHeight: CGFloat, contentSize: CGSize, alignmentOrigin: CGPoint) {
            self.backgroundSize = .zero
            self.baselineOffset = baselineOffset
            self.capHeight = capHeight
            self.contentSize = contentSize
            self.alignmentOrigin = alignmentOrigin
        }
    }
}

protocol ImageStyleProtocol {
    static func _makeImageView(view: _GraphValue<Image>, inputs: _ViewInputs) -> _ViewOutputs
}
