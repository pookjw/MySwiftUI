package import Foundation
public import CoreGraphics
private import _MySwiftUICoreShims
public import Spatial

@frozen public struct Color : Hashable, CustomStringConvertible, Sendable {
    public static func == (lhs: Color, rhs: Color) -> Bool {
        if ObjectIdentifier(lhs.provider) == ObjectIdentifier(rhs.provider) {
            return true
        }
        return lhs.provider.isEqual(to: rhs.provider)
    }
    
    @safe package var provider: AnyColorBox
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    public init<T>(_ color: T) where T : Swift.Hashable, T : ShapeStyle, T.Resolved == Color.Resolved {
        assertUnimplemented()
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public init<T>(_ color: T) where T : Hashable, T : ShapeStyle, T.Resolved == Color.ResolvedHDR {
        assertUnimplemented()
    }
    
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    public func resolve(in environment: EnvironmentValues) -> Color.Resolved {
        return self.provider.resolve(in: environment)
    }
    
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
        return self.provider.resolveHDR(in: environment)
    }
    
    @available(iOS, introduced: 14.0, deprecated: 100000.0, renamed: "resolve(in:)")
    @available(macOS, introduced: 11.0, deprecated: 100000.0, renamed: "resolve(in:)")
    @available(tvOS, introduced: 14.0, deprecated: 100000.0, renamed: "resolve(in:)")
    @available(watchOS, introduced: 7.0, deprecated: 100000.0, renamed: "resolve(in:)")
    @available(visionOS, introduced: 1.0, deprecated: 100000.0, renamed: "resolve(in:)")
    public var cgColor: CGColor? {
        return self.provider.staticColor
    }
    
    nonisolated package init(_platformColor: NSObject & NSSecureCoding, definition: PlatformColorDefinition.Type) {
        self.provider = ColorBox(UIKitPlatformColorProvider(platformColor: _platformColor))
    }
    
    nonisolated package init(box: AnyColorBox) {
        self.provider = box
    }
    
    package init(_ resolved: Color.ResolvedHDR) {
        self.provider = ColorBox(ResolvedColorProvider(color: resolved))
    }
    
    package init(_ resolved: Color.Resolved) {
        assertUnimplemented()
    }
    
    public var description: String {
        assertUnimplemented()
    }
    
    public func hash(into hasher: inout Hasher) {
        provider.hash(into: &hasher)
    }
    
    func applyBackgroundMaterial(shape: inout _ShapeStyle_Shape) -> Bool {
        assertUnimplemented()
    }
}

extension Color : View {
    public typealias Body = Never
}

extension Color : ShapeStyle {
    @available(*, deprecated, message: "obsolete")
    @_alwaysEmitIntoClient nonisolated public static func _makeView<S>(view: _GraphValue<_ShapeView<S, Color>>, inputs: _ViewInputs) -> _ViewOutputs where S : Shape {
        _ShapeView<S, Self>._makeView(view: view, inputs: inputs)
    }
    
    public func _apply(to shape: inout _ShapeStyle_Shape) {
        switch shape.operation {
        case .fallbackColor(let level):
            // <+48>
            if !(level < 1) {
                let opacity = self.provider.opacity(at: level, environment: shape.environment)
                shape.result = .color(self.opacity(Double(opacity)))
            } else {
                shape.result = .color(self)
            }
        default:
            // <+200>
            if
                (shape.environment.materialColorRenderingMode != .adaptiveAllColors) ||
                    !self.applyBackgroundMaterial(shape: &shape)
            {
                self.provider.apply(color: self, to: &shape)
            }
        }
    }
    
    public static func _apply(to type: inout _ShapeStyle_ShapeType) {
        // noop
    }
}

extension Color : EnvironmentalView {
    func body(environment: EnvironmentValues) -> ColorView {
        let resolvedHDR = provider.resolveHDR(in: environment)
        let dynamicRange: Image.DynamicRange
        if let headroom = resolvedHDR.headroom, headroom > 1 {
            dynamicRange = environment.effectiveAllowedDynamicRange(explicitRange: nil)
        } else {
            dynamicRange = Image.DynamicRange(storage: .standard)
        }
        
        return ColorView(resolvedHDR, allowedDynamicRange: dynamicRange)
    }
}

extension Color : Paint {
    typealias ResolvedPaintType = Color.Resolved
    
    func resolvePaint(in environment: EnvironmentValues) -> ResolvedPaintType {
        assertUnimplemented()
    }
    
    func fallbackColor(in environment: EnvironmentValues) -> Color? {
        assertUnimplemented()
    }
}

extension Color : Serializable {
    package func serialize(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package static func deserialize(from decoder: Decoder) throws -> Color {
        assertUnimplemented()
    }
}

@usableFromInline
package class AnyColorBox : AnyShapeStyleBox, @unchecked Sendable {
    var tag: Color.ProviderTag {
        fatalError() // abstract
    }
    
    override func apply(to shape: inout _ShapeStyle_Shape) {
        switch shape.operation {
        case .fallbackColor(let level):
            // <+44>
            if level < 1 {
                shape.result = .color(Color(box: self))
            } else {
                let opacity = self.opacity(at: level, environment: shape.environment)
                shape.result = .color(Color(box: self).opacity(Double(opacity)))
            }
        default:
            // <+160>
            self.apply(color: Color(box: self), to: &shape)
        }
    }
    
    func resolve(in environment: EnvironmentValues) -> Color.Resolved {
        fatalError("abstract")
    }
    
    func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
        fatalError("abstract")
    }
    
    func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        fatalError("abstract")
    }
    
    var staticColor: CGColor? {
        fatalError("abstract")
    }
    
    package var kitColor: AnyObject? {
        fatalError("abstract")
    }
    
    func hash(into hasher: inout Hasher) {
        fatalError("abstract")
    }
    
    var description: String {
        fatalError("abstract")
    }
    
    func opacity(at index: Int, environment: EnvironmentValues) -> Float {
        fatalError("abstract")
    }
}

extension AnyColorBox {
    package func `as`<T : ColorProvider>(_: T.Type) -> T? {
        guard let casted = self as? ColorBox<T> else {
            return nil
        }
        
        return casted.base
    }
}

final class ColorBox<T : ColorProvider>: AnyColorBox, @unchecked Sendable {
    fileprivate let base: T
    
    init(_ base: T) {
        self.base = base
    }
    
    override var tag: Color.ProviderTag {
        return self.base.tag
    }
    
    override func resolve(in environment: EnvironmentValues) -> Color.Resolved {
        return self.base.resolve(in: environment)
    }
    
    override func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
        return self.base.resolveHDR(in: environment)
    }
    
    override func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        self.base.apply(color: color, to: &shape)
    }
    
    override var staticColor: CGColor? {
        return self.base.staticColor
    }
    
    override var kitColor: AnyObject? {
        return self.base.kitColor
    }
    
    override func isEqual(to other: AnyShapeStyleBox) -> Bool {
        guard let casted = other as? Self else {
            return false
        }
        
        return self.base == casted.base
    }
    
    override func hash(into hasher: inout Hasher) {
        hasher.combine(self.base)
    }
    
    override var description: String {
        assertUnimplemented()
    }
    
    override func opacity(at index: Int, environment: EnvironmentValues) -> Float {
        return self.base.opacity(at: index, environment: environment)
    }
}

struct ResolvedColorProvider : Hashable, ColorProvider {
    private var color: Color.ResolvedHDR
    
    init(color: Color.ResolvedHDR) {
        self.color = color
    }
    
    var tag: Color.ProviderTag {
        return .constant
    }
    
    func resolve(in: EnvironmentValues) -> Color.Resolved {
        return color.base
    }
    
    func resolveHDR(in: EnvironmentValues) -> Color.ResolvedHDR {
        return color
    }
    
    var staticColor: CGColor? {
        assertUnimplemented()
    }
    
    var kitColor: AnyObject? {
        assertUnimplemented()
    }
    
    var colorDescription: String {
        assertUnimplemented()
    }
    
    func serialize(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    static func deserialize(from decoder: Decoder) throws -> ResolvedColorProvider {
        assertUnimplemented()
    }
}

extension Color {
    struct DisplayP3 : Hashable, ColorProvider {
        let red: CGFloat
        let green: CGFloat
        let blue: CGFloat
        let opacity: Float
        
        var tag: Color.ProviderTag {
            assertUnimplemented()
        }
        
        func resolve(in environment: EnvironmentValues) -> Color.Resolved {
            assertUnimplemented()
        }
        
        func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
            assertUnimplemented()
        }
        
        func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
            assertUnimplemented()
        }
        
        var staticColor: CGColor? {
            assertUnimplemented()
        }
        
        var kitColor: AnyObject? {
            assertUnimplemented()
        }
        
        var colorDescription: String {
            assertUnimplemented()
        }
        
        func opacity(at: Int, environment: EnvironmentValues) -> Float {
            assertUnimplemented()
        }
        
        func serialize(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
        
        static func deserialize(from decoder: any Decoder) throws -> Color.DisplayP3 {
            assertUnimplemented()
        }
    }
    
    struct AccentColorProvider : Hashable, ColorProvider, EmptySerializable {
        var tag: Color.ProviderTag {
            assertUnimplemented()
        }
        
        func resolve(in environment: EnvironmentValues) -> Color.Resolved {
            assertUnimplemented()
        }
        
        func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
            assertUnimplemented()
        }
        
        func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
            assertUnimplemented()
        }
        
        var staticColor: CGColor? {
            assertUnimplemented()
        }
        
        var kitColor: AnyObject? {
            assertUnimplemented()
        }
        
        var colorDescription: String {
            assertUnimplemented()
        }
        
        func opacity(at: Int, environment: EnvironmentValues) -> Float {
            assertUnimplemented()
        }
        
        func serialize(to encoder: any Encoder) throws {
            assertUnimplemented()
        }
        
        static func deserialize(from decoder: any Decoder) throws -> Color.AccentColorProvider {
            assertUnimplemented()
        }
    }
}

package protocol ColorProvider : Hashable, Serializable {
    var tag: Color.ProviderTag { get }
    func resolve(in environment: EnvironmentValues) -> Color.Resolved
    func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR
    func apply(color: Color, to shape: inout _ShapeStyle_Shape)
    var staticColor: CGColor? { get }
    var kitColor: AnyObject? { get }
    var colorDescription: String { get }
    func opacity(at index: Int, environment: EnvironmentValues) -> Float
}

extension ColorProvider {
    package func apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        self._apply(color: color, to: &shape)
    }
    
    package func opacity(at index: Int, environment: EnvironmentValues) -> Float {
        return environment.systemColorDefinition.opacity(at: index, environment: environment)
    }
    
    func _apply(color: Color, to shape: inout _ShapeStyle_Shape) {
        switch shape.operation {
        case .prepareText(let level):
            // <+292>
            if !(level < 1) {
                // <+304>
                let opacity = color
                    .provider
                    .opacity(
                        at: level,
                        environment: shape.environment
                    )
                
                shape.result = .preparedText(
                    .foregroundColor(
                        color.opacity(Double(opacity))
                    )
                )
            } else {
                // <+428>
                shape.result = .preparedText(.foregroundColor(color))
            }
        case .resolveStyle(let name, let levels):
            // <+64>
            guard !levels.isEmpty else {
                break
            }
            
            // s8, s9, s10
            var resolved = self.resolveHDR(in: shape.environment)
            // s0
            let opacity = color.provider
                .opacity(
                    at: levels.lowerBound,
                    environment: shape.environment
                )
            
            resolved.opacity *= opacity
            let style = _ShapeStyle_Pack.Style(.color(resolved))
            
            var pack: _ShapeStyle_Pack
            if case .pack(let _pack) = shape.result {
                shape.result = .none
                pack = _pack
            } else {
                pack = _ShapeStyle_Pack()
            }
            
            // <+240>
            pack[name, levels.lowerBound] = style
            shape.result = .pack(pack)
        case .fallbackColor(let level):
            // <+464>
            if !(level < 1) {
                // <+476>
                let opacity = color
                    .provider
                    .opacity(
                        at: level,
                        environment: shape.environment
                    )
                
                shape.result = .color(color.opacity(Double(opacity)))
            } else {
                // <+600>
                shape.result = .color(color)
            }
        case .copyStyle, .modifyBackground, .multiLevel,. primaryStyle:
            break
        }
    }
}

package protocol PlatformColorProvider : ColorProvider {}

extension PlatformColorProvider where Self == UIKitPlatformColorProvider {
    package func resolve(in environment: EnvironmentValues) -> Color.Resolved {
        let safeDefinition = Self.safeDefinition!
        let system = safeDefinition.system
        let depends = CoreColorDependsOnEnvironment(self.platformColor, system.base)
        
        if depends {
            // <+100>
            return autoreleasepool {
                return safeDefinition.resolvedColor(self.platformColor, environment: environment) ?? Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0)
            }
        } else {
            // <+192>
            if
                let cgColor = CGColorForCoreColor(safeDefinition.system.base, self.platformColor),
                let resolved = Color.Resolved(failableCGColor: cgColor)
            {
                return resolved
            } else {
                return Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0)
            }
        }
    }
    
    package func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
        let safeDefinition = Self.safeDefinition!
        let system = safeDefinition.system
        let depends = CoreColorDependsOnEnvironment(self.platformColor, system.base)
        
        if depends {
            // <+100>
            return autoreleasepool {
                return safeDefinition.resolvedHDRColor(self.platformColor, environment: environment) ?? Color.ResolvedHDR(Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0), headroom: nil)
            }
        } else {
            // <+172>
            if
                let cgColor = CGColorForCoreColor(safeDefinition.system.base, self.platformColor),
                let resolved = Color.Resolved(failableCGColor: cgColor)
            {
                var headroom: Float? = cgColor.contentHeadroom
                if headroom == 0 {
                    headroom = nil
                }
                
                return Color.ResolvedHDR(resolved, headroom: headroom)
            } else {
                return Color.ResolvedHDR(Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0), headroom: nil)
            }
        }
    }
}

extension Color {
    package enum ProviderTag {
        case custom
        case customHDR
        case foreground
        case _background
        case accent
        case constant
        case p3
        case _contentStyle
        case system
        case _keyColor
        case _customKeyColor
        case _tintAdjustment
        case _desaturation
        case gradient
        case named
        case opacity
        case _settingOpacity
        case _hierarchicalOpacity
        case _destinationOver
        case mix
        case coreGraphics
        case uiKitColor
        case appKitColor
        case _destructive
        case headroom
        case linearScale
        case platform(Color.ProviderTag.PlatformTag)
        
        // TODO: CodingKeys
    }
}

extension Color.ProviderTag {
    package struct PlatformTag {
        var tag: Color.ProviderTag.AnyPlatformTag
    }
    
    class AnyPlatformTag {}
}

extension Color {
    @frozen public struct Resolved : Hashable, ShapeStyle, CustomStringConvertible, Animatable, Codable {
        @safe nonisolated(unsafe) static var legacyInterpolation = !isLinkedOnOrAfter(.v6)
        
        public var linearRed: Float
        public var linearGreen: Float
        public var linearBlue: Float
        public var opacity: Float
        
        public init(_ resolved: Color.Resolved) {
            assertUnimplemented()
        }
        
        public func _apply(to shape: inout _ShapeStyle_Shape) {
            assertUnimplemented()
        }
        
        init(linearRed: Float, linearGreen: Float, linearBlue: Float, opacity: Float) {
            self.linearRed = linearRed
            self.linearGreen = linearGreen
            self.linearBlue = linearBlue
            self.opacity = opacity
        }
        
        public var description: String {
            assertUnimplemented()
        }
        
        public var animatableData: AnimatablePair<Float, AnimatablePair<Float, AnimatablePair<Float, Float>>> {
            get {
                var r: Float
                var g: Float
                var b: Float
                var a: Float
                if Color.Resolved.legacyInterpolation {
                    r = linearRed
                    g = linearGreen
                    b = linearBlue
                    a = opacity
                } else {
                    let color = ResolvedGradient.ColorSpace.perceptual.convertIn(self)
                    r = color.r
                    g = color.g
                    b = color.b
                    a = color.a
                }
                
                r.applyUnitScale()
                g.applyUnitScale()
                b.applyUnitScale()
                a.applyUnitScale()
                
                return AnimatablePair(r, AnimatablePair(g, AnimatablePair(b, a)))
            }
            set {
                var r = newValue.first
                var g = newValue.second.first
                var b = newValue.second.second.first
                var a = newValue.second.second.second
                
                r.unapplyUnitScale()
                g.unapplyUnitScale()
                b.unapplyUnitScale()
                a.unapplyUnitScale()
                
                if Color.Resolved.legacyInterpolation {
                    self.linearRed = r
                    self.linearGreen = g
                    self.linearBlue = b
                    self.opacity = a
                } else {
                    let color = ResolvedGradient.ColorSpace.InterpolatableColor(r: r, g: g, b: b, a: a)
                    self = ResolvedGradient.ColorSpace.perceptual.convertOut(color)
                }
            }
        }
        
        public init(colorSpace: Color.RGBColorSpace = .sRGB, red: Float, green: Float, blue: Float, opacity: Float = 1) {
            assertUnimplemented()
        }
        
        public init(_ colorSpace: Color.RGBColorSpace = .sRGB, white: Double, opacity: Double = 1) {
            assertUnimplemented()
        }
        
        public init(hue: Double, saturation: Double, brightness: Double, opacity: Double = 1) {
            assertUnimplemented()
        }
        
        public var red: Float {
            get {
                var s0 = linearRed
                var s1 = -s0
                var s2 = (s0 > 0) ? s0 : s1
                s1 = Float(bitPattern: 0x3b4d2e1c)
                
                if s2 <= s1 {
                    //<+132>
                    s1 = Float(bitPattern: 0x414eb852)
                    s1 = s2 * s1
                    // <+148>
                } else {
                    // <+32>
                    s1 = 1.0
                    if s2 == s1 {
                        // <+148>
                    } else {
                        // <+44>
                        s1 = Float(bitPattern: 0x3ed55555)
                        let s8 = s0
                        s0 = s2
                        s0 = powf(s0, s1)
                        s1 = s0
                        s0 = s8
                        s2 = Float(bitPattern: 0x3f870a3d)
                        s1 = s1 * s2
                        s2 = Float(bitPattern: 0xbd6147ae)
                        s1 = s1 + s2
                        // <+148>
                    }
                }
                
                // <+148>
                s2 = -s1
                s0 = (s0 > 0) ? s1 : s2
                return s0
            }
            set {
                assertUnimplemented()
            }
        }
        
        public var green: Float {
            get {
                var s1 = linearGreen
                var s0 = -s1
                s0 = (s1 > 0) ? s1 : s0
                var s2 = Float(bitPattern: 0x3b4d2e1c)
                
                if s0 <= s2 {
                    // <+128>
                    s2 = Float(bitPattern: 0x414eb852)
                    s2 = s0 * s2
                    // <+144>
                } else {
                    // <+32>
                    s2 = 1.0
                    if s0 == s2 {
                        // <+144>
                    } else {
                        // <+44>
                        s2 = Float(bitPattern: 0x3ed55555)
                        let s8 = s1
                        s1 = s2
                        s0 = powf(s0, s1)
                        s1 = s8
                        s2 = Float(bitPattern: 0x3f870a3d)
                        s0 = s0 * s2
                        s2 = Float(bitPattern: 0xbd6147ae)
                        s2 = s0 + s2
                        // <+144>
                    }
                }
                
                // <+144>
                s0 = -s2
                s0 = (s1 > 0) ? s2 : s0
                return s0
            }
            set {
                assertUnimplemented()
            }
        }
        
        public var blue: Float {
            get {
                var s2 = linearBlue
                var s0 = -s2
                s0 = (s2 > 0) ? s2 : s0
                var s1 = Float(bitPattern: 0x3b4d2e1c)
                
                if s0 <= s1 {
                    // <+124>
                    s1 = Float(bitPattern: 0x414eb852)
                    s1 = s0 * s1
                    // <+140>
                } else {
                    // <+32>
                    s1 = 1.0
                    if s0 == s1 {
                        // <+140>
                    } else {
                        // <+44>
                        s1 = Float(bitPattern: 0x3ed55555)
                        let s8 = s2
                        s0 = powf(s0, s1)
                        s2 = s8
                        s1 = Float(bitPattern: 0x3f870a3d)
                        s0 = s0 * s1
                        s1 = Float(bitPattern: 0xbd6147ae)
                        s1 = s0 + s1
                        // <+140>
                    }
                }
                
                // <+140>
                s0 = -s1
                s0 = (s2 > 0) ? s1 : s0
                return s0
            }
            set {
                assertUnimplemented()
            }
        }
    }
}

extension Color.Resolved : BitwiseCopyable {}

extension Color.Resolved : ResolvedPaint {
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
    
    package func draw(path: Path, style: PathDrawingStyle, in context: GraphicsContext, bounds: CGRect?) {
        assertUnimplemented()
    }
    
    package var isClear: Bool {
        assertUnimplemented()
    }
    
    package var isOpaque: Bool {
        assertUnimplemented()
    }
    
    package var resolvedGradient: ResolvedGradient? {
        assertUnimplemented()
    }
    
    package var isCALayerCompatible: Bool {
        assertUnimplemented()
    }
    
    package var allowedDynamicRange: Image.DynamicRange {
        assertUnimplemented()
    }
    
    package var contentHeadroom: Float {
        assertUnimplemented()
    }
    
    package func encodePaint(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
}

extension Color {
    @frozen public struct ResolvedHDR : Hashable, Sendable {
        @usableFromInline package var base: Color.Resolved
        @usableFromInline var _headroom: Float
        
        @_alwaysEmitIntoClient public init(_ color: Color.Resolved, headroom: Float? = nil) {
            base = color
            _headroom = headroom ?? .nan
        }
        
        public static func == (lhs: Color.ResolvedHDR, rhs: Color.ResolvedHDR) -> Bool {
            if lhs.base == rhs.base {
                let w8 = rhs._headroom.isNaN
                let result = lhs._headroom == rhs._headroom
                let w9 = lhs._headroom.isNaN
                
                if w9 {
                    return w8
                } else {
                    return result
                }
            } else {
                return false
            }
        }
        
        public func hash(into hasher: inout Hasher) {
            hasher.combine(self.base)
            
            if !self._headroom.isNaN {
                hasher.combine(self._headroom)
            }
        }
        
        static var clear: Color.ResolvedHDR {
            return Color.ResolvedHDR(
                Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0),
                headroom: .nan
            )
        }
        
        static var black: Color.ResolvedHDR {
            return Color.ResolvedHDR(
                Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 1),
                headroom: .nan
            )
        }
        
        static var white: Color.ResolvedHDR {
            return Color.ResolvedHDR(
                Color.Resolved(linearRed: 1, linearGreen: 1, linearBlue: 1, opacity: 1),
                headroom: .nan
            )
        }
        
        @_alwaysEmitIntoClient public var linearRed: Float {
            get {
                return base.linearRed
            }
            set {
                base.linearRed = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var linearGreen: Float {
            get {
                return base.linearGreen
            }
            set {
                base.linearGreen = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var linearBlue: Float {
            get {
                return base.linearBlue
            }
            set {
                base.linearBlue = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var red: Float {
            get {
                return base.red
            }
            set {
                base.red = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var green: Float {
            get {
                return base.green
            }
            set {
                base.green = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var blue: Float {
            get {
                return base.blue
            }
            set {
                base.blue = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var opacity: Float {
            get {
                return base.opacity
            }
            set {
                base.opacity = newValue
            }
        }
        
        @_alwaysEmitIntoClient public var headroom: Float? {
            get {
                return _headroom == _headroom ? _headroom : nil
            }
            set {
                _headroom = newValue ?? .nan
            }
        }
    }
}

extension Color.ResolvedHDR : BitwiseCopyable, ShapeStyle {
    public static func _apply(to type: inout _ShapeStyle_ShapeType) {
        assertUnimplemented()
    }
    
    public func _apply(to shape: inout _ShapeStyle_Shape) {
        assertUnimplemented()
    }
}

extension Color {
    public static let red = Color(box: ColorBox(SystemColorType.red))
    public static let orange = Color(box: ColorBox(SystemColorType.orange))
    public static let yellow = Color(box: ColorBox(SystemColorType.yellow))
    public static let green = Color(box: ColorBox(SystemColorType.green))
    public static let mint = Color(box: ColorBox(SystemColorType.mint))
    public static let teal = Color(box: ColorBox(SystemColorType.teal))
    public static let cyan = Color(box: ColorBox(SystemColorType.cyan))
    public static let blue = Color(box: ColorBox(SystemColorType.blue))
    public static let indigo = Color(box: ColorBox(SystemColorType.indigo))
    public static let purple = Color(box: ColorBox(SystemColorType.purple))
    public static let pink = Color(box: ColorBox(SystemColorType.pink))
    public static let brown = Color(box: ColorBox(SystemColorType.brown))
    public static let white = Color(.white)
    public static let gray = Color(box: ColorBox(SystemColorType.gray))
    public static let black = Color(.black)
    public static let clear = Color(.clear)
    public static let primary = Color(box: ColorBox(SystemColorType.primary))
    public static let secondary = Color(box: ColorBox(SystemColorType.secondary))
    
    public static var accentColor: Color {
        assertUnimplemented()
    }
    
    nonisolated package static var _background: Color {
        Color(box: ColorBox(BackgroundColorProvider()))
    }
}

package struct UIKitPlatformColorProvider : PlatformColorProvider, Hashable, Serializable {
    static let safeDefinition: PlatformColorDefinition.Type? = {
        // $s7SwiftUI26UIKitPlatformColorProviderV14safeDefinition_WZ
        if let uiKitInternal = PlatformColorDefinition.uiKitInternal {
            return uiKitInternal
        } else if let uiKit = PlatformColorDefinition.uiKit {
            return uiKit
        } else if
            let colorClass = CoreColorGetKitColorClass(.uiKit) as? (NSObject.Type),
            let type = colorClass._mySwiftUI_platformColorDefinition()
        {
            let definition = type as! PlatformColorDefinition.Type
            PlatformColorDefinition.uiKit = definition
            return definition
        } else {
            return nil
        }
    }()
    
    package var platformColor: (NSObject & NSSecureCoding)
    
    init(platformColor: NSObject & NSSecureCoding) {
        self.platformColor = platformColor
    }
    
    package func hash(into hasher: inout Hasher) {
        hasher.combine(platformColor)
    }
    
    package static func == (lhs: UIKitPlatformColorProvider, rhs: UIKitPlatformColorProvider) -> Bool {
        return lhs.platformColor.isEqual(rhs.platformColor)
    }
    
    package var tag: Color.ProviderTag {
        assertUnimplemented()
    }
    
    package var staticColor: CGColor? {
        assertUnimplemented()
    }
    
    package var kitColor: AnyObject? {
        return nil
    }
    
    package var colorDescription: String {
        assertUnimplemented()
    }
    
    package func opacity(at index: Int, environment: EnvironmentValues) -> Float {
        return environment.systemColorDefinition.opacity(at: index, environment: environment)
    }
    
    package func serialize(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package static func deserialize(from decoder: Decoder) throws -> UIKitPlatformColorProvider {
        assertUnimplemented()
    }
}

extension ShapeStyle where Self == Color {
    @_alwaysEmitIntoClient public static var red: Color {
        return .red
    }
    
    @_alwaysEmitIntoClient public static var orange: Color {
        return .orange
    }
    
    @_alwaysEmitIntoClient public static var yellow: Color {
        return .yellow
    }
    
    @_alwaysEmitIntoClient public static var green: Color {
        return .green
    }
    
    @_alwaysEmitIntoClient public static var mint: Color {
        return .mint
    }
    
    @_alwaysEmitIntoClient public static var teal: Color {
        return .teal
    }
    
    @_alwaysEmitIntoClient public static var cyan: Color {
        return .cyan
    }
    
    @_alwaysEmitIntoClient public static var blue: Color {
        return .blue
    }
    
    @_alwaysEmitIntoClient public static var indigo: Color {
        return .indigo
    }
    
    @_alwaysEmitIntoClient public static var purple: Color {
        return .purple
    }
    
    @_alwaysEmitIntoClient public static var pink: Color {
        return .pink
    }
    
    @_alwaysEmitIntoClient public static var brown: Color {
        return .brown
    }
    
    @_alwaysEmitIntoClient public static var white: Color {
        return .white
    }
    
    @_alwaysEmitIntoClient public static var gray: Color {
        return .gray
    }
    
    @_alwaysEmitIntoClient public static var black: Color {
        return .black
    }
    
    @_alwaysEmitIntoClient public static var clear: Color {
        return .clear
    }
}

package struct ColorView :  @preconcurrency RendererLeafView {
    private(set) var color: Color.ResolvedHDR
    private(set) var isAntialiased: Bool
    @safe nonisolated(unsafe) private(set) package var allowedDynamicRange: Image.DynamicRange
    
    package nonisolated static func == (lhs: ColorView, rhs: ColorView) -> Bool {
        assertUnimplemented()
    }
    
    package nonisolated static func _makeView(view: _GraphValue<Self>, inputs: _ViewInputs) -> _ViewOutputs {
        /*
         $s7SwiftUI9ColorViewV05_makeD04view6inputsAA01_D7OutputsVAA11_GraphValueVyACG_AA01_D6InputsVtFZ
         inlined
         */
        let view = makeAnimatable(value: view, inputs: inputs.base)
        return makeLeafView(view: _GraphValue(view), inputs: inputs)
    }
    
    nonisolated init(_ color: Color.ResolvedHDR, isAntialiased: Bool = true, allowedDynamicRange: Image.DynamicRange = Image.DynamicRange(storage: .standard)) {
        self.color = color
        self.isAntialiased = isAntialiased
        self.allowedDynamicRange = allowedDynamicRange
    }
    
    package nonisolated var animatableData: Color.ResolvedHDR._Animatable {
        get {
            let animatableData = color.base.animatableData
            return Color.ResolvedHDR._Animatable(color: animatableData, headroom: color.headroom ?? 0)
        }
        set {
            color.base.animatableData = newValue.color
            color._headroom = newValue.headroom > 0 ? newValue.headroom : .nan
        }
    }
    
    nonisolated static var requiresMainThread: Bool {
        return false
    }
    
    func content() -> DisplayList.Content.Value {
        return .color(ColorView(color, isAntialiased: true, allowedDynamicRange: allowedDynamicRange))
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
}

extension ColorView : @preconcurrency ResolvedPaint {
    package func draw(path: Path, style: PathDrawingStyle, in context: GraphicsContext, bounds: CGRect?) {
        context.draw(path, with: .color(self.color), style: style)
    }
    
    package nonisolated var isClear: Bool {
        assertUnimplemented()
    }
    
    package nonisolated var isOpaque: Bool {
        assertUnimplemented()
    }
    
    package nonisolated var contentHeadroom: Float {
        assertUnimplemented()
    }
    
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
    
    package nonisolated var isCALayerCompatible: Bool {
        return true
    }
}

extension Color {
    public enum RGBColorSpace : Sendable, Hashable {
        case sRGB
        case sRGBLinear
        case displayP3
    }
    
    public init(_ colorSpace: Color.RGBColorSpace = .sRGB, red: Double, green: Double, blue: Double, opacity: Double = 1) {
        switch colorSpace {
        case .sRGB:
            // <+56>
            var s10 = Float(red)
            var s0 = -s10
            var s1 = (s10 > 0) ? s10 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+232>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+248>
            } else {
                // <+92>
                s0 = 1
                
                if s1 == s0 {
                    // <+248>
                } else {
                    // <+104>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+248>
                }
            }
            
            // <+248>
            s1 = -s0
            s10 = (s10 > 0) ? s0 : s1
            var s9 = Float(green)
            s0 = -s9
            s1 = (s9 > 0) ? s9 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+368>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
            } else {
                // <+296>
                s0 = 1
                
                if s1 == s0 {
                    // <+384>
                } else {
                    // <+308>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+384>
                }
            }
            
            // <+384>
            s1 = -s0
            s9 = (s9 > 0) ? s0 : s1
            var s8 = Float(blue)
            s0 = -s8
            s1 = (s8 > 0) ? s8 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+504>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+520>
            } else {
                // <+432>
                s0 = 1
                
                if s1 == s0 {
                    // <+520>
                } else {
                    // <+444>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+520>
                }
            }
            
            // <+520>
            s1 = -s0
            s8 = (s8 > 0) ? s0 : s1
            
            // <+532>
            let s11 = Float(opacity)
            let resolved = Color.ResolvedHDR(
                Color.Resolved(linearRed: s10, linearGreen: s9, linearBlue: s8, opacity: s11),
                headroom: nil
            )
            
            let box = ColorBox(ResolvedColorProvider(color: resolved))
            self.init(box: box)
        case .sRGBLinear:
            // <+40>
            let s10 = Float(red)
            let s9 = Float(green)
            let s8 = Float(blue)
            
            // <+532>
            let s11 = Float(opacity)
            let resolved = Color.ResolvedHDR(
                Color.Resolved(linearRed: s10, linearGreen: s9, linearBlue: s8, opacity: s11),
                headroom: nil
            )
            
            let box = ColorBox(ResolvedColorProvider(color: resolved))
            self.init(box: box)
        case .displayP3:
            // <+164>
            let displayP3 = Color.DisplayP3(
                red: red,
                green: green,
                blue: blue,
                opacity: Float(opacity)
            )
            
            self.init(box: ColorBox(displayP3))
        }
    }
    
    public init(_ colorSpace: Color.RGBColorSpace = .sRGB, white: Double, opacity: Double = 1) {
        assertUnimplemented()
    }
}

extension Color.Resolved {
    init?(platformColor: AnyObject) {
        /*
         platformColor -> x0 -> x19
         */
        // sp + 0x20
        var red: CGFloat = 0
        // sp + 0x18
        var green: CGFloat = 0
        // sp + 0x10
        var blue: CGFloat = 0
        // sp + 0x8
        var alpha: CGFloat = 0
        guard unsafe CoreColorPlatformColorGetComponents(.uiKit, platformColor, &red, &green, &blue, &alpha) else {
            return nil
        }
        
        let d0 = green
        let d1 = red
        var s9 = Float(d1)
        var s10 = Float(d0)
        let d11 = alpha
        let d8 = blue
        var s0 = -s9
        var s1 = (s9 > 0) ? s9 : s0
        s0 = 0.04045
        
        if s1 <= s0 {
            // <+224>
            s0 = 1.0 / 12.92
            s0 = s1 * s0
            // <+240>
        } else {
            // <+136>
            s0 = 1.0
            if s1 == s0 {
                // <+240>
            } else {
                // <+148>
                s0 = Float(bitPattern: 0x3f72a76f)
                s0 = s1 * s0
                s1 = Float(bitPattern: 0x3d55891a)
                s0 = s0 + s1
                s1 = 2.4
                s0 = powf(s0, s1)
                // <+240>
            }
        }
        
        
        // <+240>
        let s8 = Float(d8)
        s1 = -s0
        s9 = (s9 > 0) ? s0 : s1
        s0 = -s10
        s1 = (s10 > 0) ? s10 : s0
        s0 = Float(bitPattern: 0x3d25aee6)
        
        // <+280>
        if s1 <= s0 {
            // <+352>
            s0 = Float(bitPattern: 0x3d9e8391)
            s0 = s1 * s0
            // <+368>
        } else {
            // <+288>
            s0 = 1.0
            
            if s1 == s0 {
                // <+368>
            } else {
                // <+300>
                s0 = Float(bitPattern: 0x3f72a76f)
                s0 = s1 * s0
                s1 = Float(bitPattern: 0x3d55891a)
                s0 = s0 + s1
                s1 = Float(bitPattern: 0x4019999a)
                s0 = powf(s0, s1)
                // <+368>
            }
        }
        
        // <+368>
        let s11 = Float(d11)
        s1 = -s0
        s10 = (s10 > 0) ? s0 : s1
        s0 = -s8
        let s12 = (s8 > 0) ? s8 : s0
        s0 = Float(bitPattern: 0x3d25aee6)
        
        if s12 <= s0 {
            // <+488>
            s0 = Float(bitPattern: 0x3d9e8391)
            s0 = s12 * s0
            // <+508>
        } else {
            s0 = 1.0
            
            if s12 == s0 {
                // <+508>
            } else {
                // <+436>
                s0 = Float(bitPattern: 0x3f72a76f)
                s0 = s12 * s0
                s1 = Float(bitPattern: 0x3d55891a )
                s0 = s0 + s1
                s1 = Float(bitPattern: 0x4019999a)
                s0 = powf(s0, s1)
                // <+508>
            }
        }
        
        // <+508>
        s1 = -s0
        s0 = (s8 > 0) ? s0 : s1
        
        self.linearRed = s9
        self.linearGreen = s10
        self.linearBlue = s0
        self.opacity = s11
    }
}

extension Color.ResolvedHDR {
    package init?(platformColor: AnyObject) {
        guard let base = Color.Resolved(platformColor: platformColor) else {
            return nil
        }
        
        self.base = base
        self._headroom = .nan
    }
    
    package struct _Animatable : VectorArithmetic, Equatable {
        package static func += (lhs: inout Color.ResolvedHDR._Animatable, rhs: Color.ResolvedHDR._Animatable) {
            lhs.color += rhs.color
            lhs.headroom = (lhs.headroom <= rhs.headroom) ? rhs.headroom : lhs.headroom
        }
        
        package static func + (lhs: Color.ResolvedHDR._Animatable, rhs: Color.ResolvedHDR._Animatable) -> Color.ResolvedHDR._Animatable {
            assertUnimplemented()
        }
        
        package static func -= (lhs: inout Color.ResolvedHDR._Animatable, rhs: Color.ResolvedHDR._Animatable) {
            lhs.color -= rhs.color
            lhs.headroom = (lhs.headroom <= rhs.headroom) ? rhs.headroom : lhs.headroom
        }
        
        package static func - (lhs: Color.ResolvedHDR._Animatable, rhs: Color.ResolvedHDR._Animatable) -> Color.ResolvedHDR._Animatable {
            assertUnimplemented()
        }
        
        package static var zero: Color.ResolvedHDR._Animatable {
            guard !Color.Resolved.legacyInterpolation else {
                // <+124>
                return Color.ResolvedHDR._Animatable(color: .zero, headroom: 0)
            }
            
            // <+76>
            let converted = ResolvedGradient.ColorSpace.perceptual.convertIn(
                Color.Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0)
            )
            
            return Color.ResolvedHDR._Animatable(
                color: AnimatablePair(
                    converted.r * 128,
                    AnimatablePair(
                        converted.g * 128,
                        AnimatablePair(
                            converted.b * 128,
                            converted.a * 128
                        )
                    )
                ),
                headroom: 0
            )
        }
        
        private(set) var color: AnimatablePair<Float, AnimatablePair<Float, AnimatablePair<Float, Float>>>
        private(set) var headroom: Float
        
        package mutating func scale(by rhs: Double) {
            self.color.first *= Float(rhs)
            self.color.second.first *= Float(rhs)
            self.color.second.second.first *= Float(rhs)
            self.color.second.second.second *= Float(rhs)
        }
        
        package var magnitudeSquared: Double {
            return Double(self.color.second.second.first * self.color.second.second.first) +
            Double(self.color.second.second.second * self.color.second.second.second) +
            Double(self.color.second.first * self.color.second.first) +
            Double(self.color.first * self.color.first)
        }
    }
}

extension Color.Resolved {
    init?(failableCGColor cgColor: CGColor) {
        // x21
        var componentColor = cgColor
        // x19
        let colorSpace = cgColor.colorSpace
        let w22: UInt32
        if let colorSpace, colorSpace === Color.Resolved.srgb {
            // <+352>
            w22 = 0
            // <+372>
        } else if let colorSpace, colorSpace === Color.Resolved.srgbExtended {
            // <+352>
            w22 = 0
            // <+372>
        } else if let colorSpace, colorSpace === Color.Resolved.displayP3 {
            // <+368>
            w22 = 2
            // <+372>
        } else if let colorSpace, colorSpace === Color.Resolved.srgbLinear {
            // <+360>
            w22 = 1
            // <+372>
        } else if let colorSpace, colorSpace === Color.Resolved.srgbExtendedLinear {
            // <+360>
            w22 = 1
            // <+372>
        } else {
            // <+292>
            if let converted = cgColor.converted(
                to: Color.Resolved.srgbExtended,
                intent: .defaultIntent,
                options: nil
            ) {
                w22 = 0
                componentColor = converted
                // <+372>
            } else {
                // <+664>
                return nil
            }
        }
        
        // <+372>
        guard let components = componentColor.components else {
            return nil
        }
        
        // <+384>
        var d0 = components[0]
        let d1 = components[1]
        var s11 = Float(d0)
        var s10 = Float(d1)
        let d8 = components[2]
        var s9 = Float(d8)
        d0 = cgColor.alpha
        let s8 = Float(d0)
        
        if w22 == 0 {
            // <+472>
            var s0 = -s11
            var s1 = (s11 > 0) ? s11 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+688>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+704>
            } else {
                s0 = 1
                if s1 == s0 {
                    // <+704>
                } else {
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+704>
                }
            }
            
            // <+704>
            s1 = -s0
            s11 = (s11 > 0) ? s0 : s1
            s0 = -s10
            s1 = (s10 > 0) ? s10 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+812>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+828>
            } else {
                // <+748>
                s0 = 1
                
                if s1 == s0 {
                    // <+828>
                } else {
                    // <+760>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+828>
                }
            }
            
            // <+828>
            s1 = -s0
            s10 = (s10 > 0) ? s0 : s1
            s0 = -s9
            let s12 = (s9 > 0) ? s9 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s12 <= s0 {
                // <+948>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s12 * s0
                // <+976>
            } else {
                // <+872>
                s0 = 1
                if s12 == s0 {
                    // <+976>
                } else {
                    // <+896>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s12 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+976>
                }
            }
            
            // <+976>
            s1 = -s0
            s9 = (s9 > 0) ? s0 : s1
            // <+1420>
        } else if w22 == 1 {
            // <+456>
            // <+1420>
        } else {
            // <+568>
            var s0 = -s11
            var s1 = (s11 > 0) ? s11 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+992>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+1008>
            } else {
                // <+600>
                s0 = 1
                if s1 == s0 {
                    // <+1008>
                } else {
                    // <+612>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+1008>
                }
            }
            
            // <+1008>
            s1 = -s0
            let s12 = (s11 > 0) ? s0 : s1
            s0 = -s10
            s1 = (s10 > 0) ? s10 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s1 <= s0 {
                // <+1116>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s1 * s0
                // <+1132>
            } else {
                // <+1052>
                s0 = 1
                
                if s1 == s0 {
                    // <+1132>
                } else {
                    // <+1064>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s1 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+1132>
                }
            }
            
            // <+1132>
            s1 = -s0
            let s13 = (s10 > 0) ? s0 : s1
            s0 = -s9
            s10 = (s9 > 0) ? s9 : s0
            s0 = Float(bitPattern: 0x3d25aee6)
            
            if s10 <= s0 {
                // <+1252>
                s0 = Float(bitPattern: 0x3d9e8391)
                s0 = s10 * s0
                // <+1280>
            } else {
                s0 = 1
                
                if s10 == s0 {
                    // <+1280>
                } else {
                    // <+1200>
                    s0 = Float(bitPattern: 0x3f72a76f)
                    s0 = s10 * s0
                    s1 = Float(bitPattern: 0x3d55891a)
                    s0 = s0 + s1
                    s1 = Float(bitPattern: 0x4019999a)
                    s0 = powf(s0, s1)
                    // <+1280>
                }
            }
            
            // <+1280>
            s1 = -s0
            s0 = (s9 > 0) ? s0 : s1
            s1 = Float(bitPattern: 0x3f9cc986)
            s1 = s12 * s1
            var s2 = Float(bitPattern: 0xbe6617c2)
            s2 = s13 * s2
            s11 = s1 + s2
            s1 = Float(bitPattern: 0xbd2c0831)
            s1 = s12 * s1
            s2 = Float(bitPattern: 0x3f855cfb)
            s2 = s13 * s2
            s10 = s2 + s1
            s1 = Float(bitPattern: 0xbca161e5)
            s1 = s12 * s1
            s2 = Float(bitPattern: 0xbda0f909)
            s2 = s13 * s2
            s1 = s1 + s2
            s2 = Float(bitPattern: 0x3f8c87fd)
            s0 = s0 * s2
            s9 = s1 + s0
            // <+1420>
        }
        
        // <+1420>
        self.linearRed = s11
        self.linearGreen = s10
        self.linearBlue = s9
        self.opacity = s8
    }
}

extension Color {
    struct BackgroundColorProvider : ColorProvider, EmptySerializable, Hashable {
        init() {}
        
        var tag: Color.ProviderTag {
            return ._background
        }
        
        func resolve(in environment: EnvironmentValues) -> Color.Resolved {
            assertUnimplemented()
        }
        
        func resolveHDR(in environment: EnvironmentValues) -> Color.ResolvedHDR {
            assertUnimplemented()
        }
        
        func apply(color: Color, to: inout _ShapeStyle_Shape) {
            assertUnimplemented()
        }
        
        var staticColor: CGColor? {
            return nil
        }
        
        var kitColor: AnyObject? {
            return nil
        }
        
        var colorDescription: String {
            assertUnimplemented()
        }
        
        func opacity(at: Int, environment: EnvironmentValues) -> Float {
            assertUnimplemented()
        }
    }
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension Color {
    public init(cgColor: CGColor) {
        self.provider = ColorBox(cgColor)
    }
}

extension Color {
    struct ResolvedDuotone : Equatable, Animatable {
        static func == (lhs: Color.ResolvedDuotone, rhs: Color.ResolvedDuotone) -> Bool {
            assertUnimplemented()
        }
        
        private var shadow: (Float, Float, Float)
        private var highlight: (Float, Float, Float)
        
        var colorMatrix: _ColorMatrix {
            assertUnimplemented()
        }
        
        var animatableData: AnimatablePair<AnimatablePair<Float, AnimatablePair<Float, Float>>, AnimatablePair<Float, AnimatablePair<Float, Float>>> {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
    }
}
