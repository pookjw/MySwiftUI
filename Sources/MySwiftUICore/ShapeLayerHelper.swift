// E19F490D25D5E0EC8A24903AF958E341
internal import QuartzCore
private import _QuartzCorePrivate
private import _MySwiftUICoreShims

struct ShapeLayerHelper {
    static func layerType(_ path: Path, _ paint: AnyResolvedPaint, mayClip: Bool) -> CALayer.Type {
        struct Visitor : ResolvedPaintVisitor {
            private(set) var shapeType: ShapeType
            private(set) var mayClip: Bool
            private(set) var requiredType: CALayer.Type?
            
            mutating func visitPaint<T>(_ paint: T) where T : ResolvedPaint {
                let paintType = PaintType(paint)
                self.requiredType = contentLayerType(self.shapeType, paintType, mayClip: self.mayClip)
            }
        }
        
        var visitor = Visitor(
            shapeType: ShapeType(path),
            mayClip: mayClip,
            requiredType: nil
        )
        
        paint.visit(&visitor)
        return visitor.requiredType!
    }
    
    var layer: CALayer // 0x0
    private(set) var layerType: CALayer.Type // 0x8
    private(set) var path: Path // 0x10
    var origin: CGPoint // 0x38
    private(set) var paint: AnyResolvedPaint // 0x48
    var paintBounds: CGRect // 0x50
    private(set) var style: FillStyle // 0x70
    private(set) var contentsScale: CGFloat // 0x78
    private(set) var mayClip: Bool // 0x80
}

extension ShapeLayerHelper : ResolvedPaintVisitor {
    mutating func visitPaint<T>(_ paint: T) where T : ResolvedPaint {
        /*
         self -> x20
         paint -> x0 -> x28
         x19 -> sp + 0x20
         x29 -> sp + 0x430
         */
        // <+128>
        // x19 + 0x2c8 (sp + 0x2e8) -> x21 + 0x40 (sp + 0x160)
        let shapeType = ShapeType(self.path)
        // x29 - 0xf0 (sp + 0x340) -> x21 + 0x140 (sp + 0x260)
        let paintType = PaintType(paint)
        let layerType = contentLayerType(shapeType, paintType, mayClip: self.mayClip)
        
        guard layerType == self.layerType else {
            self.layerType = layerType
            return
        }
        
        // <+392>
        self.layer.allowsEdgeAntialiasing = self.style.isAntialiased
        
        /*
         paintType -> x21 + 0x40 (sp + 0x160)
         shapeType -> x21 + 0x80 (sp + 0x1a0)
         */
        
        switch shapeType {
        case .rect(let rect, let radius, let style):
            // <+556>
            // paintType -> x19 + 0x100 (sp + 0x120)
            switch paintType {
            case .color(let resolved):
                // <+568>
                updateContent(layer: self.layer, color: resolved, radius: radius, style: style)
                // <+3324>
            case .linearGradient(let paint):
                // <+1652>
                // <+1672>
                // x19 + 0x240 (sp + 0x260)
                let copy_1 = self
                
                let gradientLayer = self.gradientLayer()
                gradientLayer.cornerRadius = radius
                gradientLayer.cornerCurve = (style == .continuous) ? .continuous : .circular
                
                if !self.mayClip {
                    gradientLayer.bounds = self.paintBounds
                }
                
                if isLinkedOnOrAfter(.v4) {
                    gradientLayer.premultiplied = true
                }
                
                // <+4632>
                let function = GradientLayer.Function.unknown0(paint.startPoint, paint.endPoint)
                // inlined
                gradientLayer.apply(
                    size: rect.size,
                    function: function,
                    bounds: copy_1.paintBounds
                )
                
                let clippedValues = GradientLayer.clippedValues(gradient: paint.gradient, function: function)
                gradientLayer.colors = clippedValues.1
                gradientLayer.locations = clippedValues.0
                gradientLayer.interpolations = clippedValues.2
                
                // <+6484>
                let colorSpace: CGColorSpace
                switch paint.gradient.colorSpace {
                case .device:
                    // <+6776>
                    colorSpace = Color.Resolved.srgbExtended
                case .linear:
                    // <+6744>
                    colorSpace = Color.Resolved.srgbExtendedLinear
                case .perceptual:
                    // <+6500>
                    colorSpace = unsafe _CGColorSpaceGetPerceptual().takeUnretainedValue()
                }
                
                gradientLayer.colorSpace = colorSpace
                // <+3324>
            case .linearGradientAbs(let paint):
                // <+2608>
                // <+2628>
                let copy_1 = self
                
                let gradientLayer = self.gradientLayer()
                gradientLayer.cornerRadius = radius
                gradientLayer.cornerCurve = (style == .continuous) ? .continuous : .circular
                
                if !self.mayClip {
                    gradientLayer.bounds = self.paintBounds
                }
                
                if isLinkedOnOrAfter(.v4) {
                    gradientLayer.premultiplied = true
                }
                
                let function = GradientLayer.Function.unknown1(paint.startPoint, paint.endPoint)
                // inlined
                gradientLayer.apply(
                    size: rect.size,
                    function: function,
                    bounds: copy_1.paintBounds
                )
                
                let clippedValues = GradientLayer.clippedValues(gradient: paint.gradient, function: function)
                gradientLayer.colors = clippedValues.1
                gradientLayer.locations = clippedValues.0
                gradientLayer.interpolations = clippedValues.2
                
                let colorSpace: CGColorSpace
                switch paint.gradient.colorSpace {
                case .device:
                    // <+6776>
                    colorSpace = Color.Resolved.srgbExtended
                case .linear:
                    // <+6744>
                    colorSpace = Color.Resolved.srgbExtendedLinear
                case .perceptual:
                    // <+6500>
                    colorSpace = unsafe _CGColorSpaceGetPerceptual().takeUnretainedValue()
                }
                
                gradientLayer.colorSpace = colorSpace
                // <+3324>
            case .radialGradient(let paint):
                // <+1268>
                // <+1288>
                let copy_1 = self
                
                let gradientLayer = self.gradientLayer()
                gradientLayer.cornerRadius = radius
                gradientLayer.cornerCurve = (style == .continuous) ? .continuous : .circular
                
                if !self.mayClip {
                    gradientLayer.bounds = self.paintBounds
                }
                
                if isLinkedOnOrAfter(.v4) {
                    gradientLayer.premultiplied = true
                }
                
                let function = GradientLayer.Function.unknown2(paint.center, paint.startRadius, paint.endRadius)
                // inlined
                gradientLayer.apply(
                    size: rect.size,
                    function: function,
                    bounds: copy_1.paintBounds
                )
                
                let clippedValues = GradientLayer.clippedValues(gradient: paint.gradient, function: function)
                gradientLayer.colors = clippedValues.1
                gradientLayer.locations = clippedValues.0
                gradientLayer.interpolations = clippedValues.2
                
                let colorSpace: CGColorSpace
                switch paint.gradient.colorSpace {
                case .device:
                    // <+6776>
                    colorSpace = Color.Resolved.srgbExtended
                case .linear:
                    // <+6744>
                    colorSpace = Color.Resolved.srgbExtendedLinear
                case .perceptual:
                    // <+6500>
                    colorSpace = unsafe _CGColorSpaceGetPerceptual().takeUnretainedValue()
                }
                
                gradientLayer.colorSpace = colorSpace
                // <+3324>
            case .ellipticalGradient(let paint):
                // <+2992>
                // <+3920>
                let copy_1 = self
                
                let gradientLayer = self.gradientLayer()
                gradientLayer.cornerRadius = radius
                gradientLayer.cornerCurve = (style == .continuous) ? .continuous : .circular
                
                if !self.mayClip {
                    gradientLayer.bounds = self.paintBounds
                }
                
                if isLinkedOnOrAfter(.v4) {
                    gradientLayer.premultiplied = true
                }
                
                let function = GradientLayer.Function.unknown3(paint.center, paint.startRadiusFraction, paint.endRadiusFraction)
                // inlined
                gradientLayer.apply(
                    size: rect.size,
                    function: function,
                    bounds: copy_1.paintBounds
                )
                
                let clippedValues = GradientLayer.clippedValues(gradient: paint.gradient, function: function)
                gradientLayer.colors = clippedValues.1
                gradientLayer.locations = clippedValues.0
                gradientLayer.interpolations = clippedValues.2
                
                let colorSpace: CGColorSpace
                switch paint.gradient.colorSpace {
                case .device:
                    // <+6776>
                    colorSpace = Color.Resolved.srgbExtended
                case .linear:
                    // <+6744>
                    colorSpace = Color.Resolved.srgbExtendedLinear
                case .perceptual:
                    // <+6500>
                    colorSpace = unsafe _CGColorSpaceGetPerceptual().takeUnretainedValue()
                }
                
                gradientLayer.colorSpace = colorSpace
                // <+3324>
            case .angularGradient(let paint):
                // <+2048>
                // <+2068>
                let conicGradient = ConicGradient(angular: paint, bounds: self.paintBounds)
                let copy_1 = self
                
                let gradientLayer = self.gradientLayer()
                gradientLayer.cornerRadius = radius
                gradientLayer.cornerCurve = (style == .continuous) ? .continuous : .circular
                
                if !self.mayClip {
                    gradientLayer.bounds = self.paintBounds
                }
                
                if isLinkedOnOrAfter(.v4) {
                    gradientLayer.premultiplied = true
                }
                
                let function = GradientLayer.Function.unknown4(paint.center, conicGradient.angle.radians)
                // inlined
                gradientLayer.apply(
                    size: rect.size,
                    function: function,
                    bounds: copy_1.paintBounds
                )
                
                let clippedValues = GradientLayer.clippedValues(gradient: conicGradient.gradient, function: function)
                gradientLayer.colors = clippedValues.1
                gradientLayer.locations = clippedValues.0
                gradientLayer.interpolations = clippedValues.2
                
                let colorSpace: CGColorSpace
                switch paint.gradient.colorSpace {
                case .device:
                    // <+6776>
                    colorSpace = Color.Resolved.srgbExtended
                case .linear:
                    // <+6744>
                    colorSpace = Color.Resolved.srgbExtendedLinear
                case .perceptual:
                    // <+6500>
                    colorSpace = unsafe _CGColorSpaceGetPerceptual().takeUnretainedValue()
                }
                
                gradientLayer.colorSpace = colorSpace
                // <+3324>
            case .other:
                // <+3012>
                let casted = self.layer as! PaintShapeLayer
                casted.path = self.path
                casted.origin = self.origin
                casted.paint = self.paint
                casted.paintBounds = self.paintBounds
                casted.fillStyle = self.style
                casted.contentsScale = self.contentsScale
                casted.setNeedsDisplay()
                // <+3324>
            }
            
            // <+3324>
        case .rectBorder(_, let radius, let style, let lineWidth):
            // <+856>
            switch paintType {
            case .color(let resolved):
                // <+868>
                let layer = self.layer
                layer.backgroundColor = nil
                layer.borderWidth = lineWidth
                layer.borderColor = resolved.cgColor
                layer.contents = nil
                layer.cornerRadius = radius
                layer.cornerCurve = (style == .continuous) ? .continuous : .circular
                // <+3308>
                // <+3324>
            case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
                // <+3012>
                let casted = self.layer as! PaintShapeLayer
                casted.path = self.path
                casted.origin = self.origin
                casted.paint = self.paint
                casted.paintBounds = self.paintBounds
                casted.fillStyle = self.style
                casted.contentsScale = self.contentsScale
                casted.setNeedsDisplay()
                // <+3324>
            }
            
            // <+3324>
        case .strokedPath(let path, let style):
            // <+656>
            switch paintType {
            case .color(let resolved):
                // <+668>
                let casted = self.layer as! ColorShapeLayer
                updateContent(shapeLayer: casted, color: resolved, strokedPath: path, origin: self.origin, style: style)
                // <+3308>
                // <+3324>
            case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
                // <+3012>
                let casted = self.layer as! PaintShapeLayer
                casted.path = self.path
                casted.origin = self.origin
                casted.paint = self.paint
                casted.paintBounds = self.paintBounds
                casted.fillStyle = self.style
                casted.contentsScale = self.contentsScale
                casted.setNeedsDisplay()
                // <+3324>
            }
            
            // <+3324>
        case .empty:
            // <+1124>
            let layer = self.layer
            layer.backgroundColor = nil
            layer.borderColor = nil
            layer.contents = nil
            // <+3552>
            return
        case .other:
            // <+1208>
            switch paintType {
            case .color(let resolved):
                // <+2468>
                let casted = self.layer as! ColorShapeLayer
                
                let path: Path
                if (self.origin.x != 0) || (self.origin.y != 0) {
                    // <+3720>
                    path = self.path.applying(CGAffineTransform(translationX: -self.origin.x, y: -self.origin.y))
                } else {
                    // <+2556>
                    path = self.path
                    // <+3772>
                }
                
                // inlined
                let cgPath = path.cgPath
                casted.path = cgPath
                casted.fillColor = resolved.cgColor
                casted.fillRule = self.style.isEOFilled ? .evenOdd : .nonZero
                casted.strokeColor = nil
                // <+3324>
            case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
                // <+3012>
                let casted = self.layer as! PaintShapeLayer
                casted.path = self.path
                casted.origin = self.origin
                casted.paint = self.paint
                casted.paintBounds = self.paintBounds
                casted.fillStyle = self.style
                casted.contentsScale = self.contentsScale
                casted.setNeedsDisplay()
                // <+3324>
            }
            
            // <+3324>
        }
        
        // <+3324>
        // inlined
        self.layer.updateEDR(allowedDynamicRange: paint.allowedDynamicRange, contentHeadroom: paint.contentHeadroom)
    }
    
    fileprivate func gradientLayer() -> GradientLayer {
        assertUnimplemented()
    }
}

fileprivate enum PaintType {
    case color(Color.ResolvedHDR)
    case linearGradient(LinearGradient._Paint)
    case linearGradientAbs(LinearGradient.AbsolutePaint)
    case radialGradient(RadialGradient._Paint)
    case ellipticalGradient(EllipticalGradient._Paint)
    case angularGradient(AngularGradient._Paint)
    case other
    
    var isOpaqueForShadow: Bool {
        assertUnimplemented()
    }
    
    init<T : ResolvedPaint>(_ paint: T) {
        if let casted = paint as? Color.Resolved {
            self = .color(Color.ResolvedHDR(casted))
        } else if let casted = paint as? ColorView {
            self = .color(casted.color)
        } else if let casted = paint as? LinearGradient._Paint {
            if let constantColor = casted.gradient.constantColor {
                self = .color(constantColor)
            } else {
                self = .linearGradient(casted)
            }
        } else if let casted = paint as? LinearGradient.AbsolutePaint {
            if let constantColor = casted.gradient.constantColor {
                self = .color(constantColor)
            } else {
                self = .linearGradientAbs(casted)
            }
        } else if let casted = paint as? RadialGradient._Paint {
            if let constantColor = casted.gradient.constantColor {
                self = .color(constantColor)
            } else {
                self = .radialGradient(casted)
            }
        } else if let casted = paint as? EllipticalGradient._Paint {
            if let constantColor = casted.gradient.constantColor {
                self = .color(constantColor)
            } else {
                self = .ellipticalGradient(casted)
            }
        } else if let casted = paint as? AngularGradient._Paint {
            if let constantColor = casted.gradient.constantColor {
                self = .color(constantColor)
            } else {
                self = .angularGradient(casted)
            }
        } else {
            self = .other
        }
    }
}

fileprivate func contentLayerType(_ shapeType: ShapeType, _ paintType: PaintType, mayClip: Bool) -> CALayer.Type {
    switch shapeType {
    case .rect(_, _, _):
        // <+148>
        switch paintType {
        case .color(_):
            // <+448>
            return CALayer.self
        case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient:
            // <+168>
            if mayClip {
                return GradientLayer.self
            } else {
                return UnclippedGradientLayer.self
            }
        case .other:
            // <+520>
            return PaintShapeLayer.self
        }
    case .rectBorder(_, _, _, _):
        // <+288>
        switch paintType {
        case .color:
            // <+448>
            return CALayer.self
        case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
            // <+520>
            return PaintShapeLayer.self
        }
    case .strokedPath(_, _):
        // <+244>
        switch paintType {
        case .color:
            // <+380>
            return ColorShapeLayer.self
        case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
            // <+256>
            return PaintShapeLayer.self
        }
    case .empty:
        return CALayer.self
    case .other:
        switch paintType {
        case .color:
            // <+380>
            return ColorShapeLayer.self
        case .linearGradient, .linearGradientAbs, .radialGradient, .ellipticalGradient, .angularGradient, .other:
            // <+520>
            return PaintShapeLayer.self
        }
    }
}

fileprivate func updateContent(layer: CALayer, color: Color.ResolvedHDR, radius: CGFloat, style: RoundedCornerStyle) {
    layer.backgroundColor = color.cgColor
    layer.borderColor = nil
    layer.contents = nil
    layer.cornerRadius = radius
    layer.cornerCurve = (style == .continuous) ? .continuous : .circular
}

fileprivate func updateContentAsync(
    layer: inout DisplayList.ViewUpdater.AsyncLayer,
    oldSize: CGSize,
    newSize: CGSize,
    oldPaintType: PaintType,
    newPaintType: PaintType,
    old: UnsafeMutablePointer<ShapeLayerHelper>,
    new: UnsafeMutablePointer<ShapeLayerHelper>
) -> Bool {
    assertUnimplemented()
}

fileprivate func updateShadow(
    platform: DisplayList.ViewUpdater.Platform,
    gradientLayer: UnclippedGradientLayer,
    shadow: ResolvedShadowStyle?,
    opaque: Bool
) {
    assertUnimplemented()
}

fileprivate func updateShadow(
    platform: DisplayList.ViewUpdater.Platform,
    layer: CALayer,
    shadow: ResolvedShadowStyle?
) {
    assertUnimplemented()
}

struct ShapeLayerShadowHelper {
    var roundness: Int // 0x0
    var layer: CALayer // 0x8
    var path: Path // 0x10
    var shadowSize: CGSize // 0x38
    var shadow: ResolvedShadowStyle // 0x48
    
    mutating func visitPaint<T>(_ paint: T) where T : ResolvedPaint {
        assertUnimplemented()
    }
}

extension ShapeLayerShadowHelper : ResolvedPaintVisitor {}

fileprivate struct ShapeLayerAsyncHelper {
    var layer: UnsafeMutablePointer<DisplayList.ViewUpdater.AsyncLayer> // 0x0
    var old: UnsafeMutablePointer<ShapeLayerHelper> // 0x8
    var new: UnsafeMutablePointer<ShapeLayerHelper> // 0x10
    var newPaint: PaintType // 0x18
    
    mutating func visitPaint<T>(_ paint: T) where T : ResolvedPaint {
        assertUnimplemented()
    }
}

extension ShapeLayerAsyncHelper : ResolvedPaintVisitor {}

fileprivate struct ShapeLayerAsyncShadowHelper {
    var layer: UnsafeMutablePointer<DisplayList.ViewUpdater.AsyncLayer> // 0x0
    var old: UnsafeMutablePointer<ShapeLayerHelper> // 0x8
    var new: UnsafeMutablePointer<ShapeLayerHelper> // 0x10
    var newPaint: PaintType // 0x18
    var result: UnsafeMutablePointer<Bool>
    
    mutating func visitPaint<T>(_ paint: T) where T : ResolvedPaint {
        assertUnimplemented()
    }
}

extension ShapeLayerAsyncShadowHelper : ResolvedPaintVisitor {}

fileprivate func updateContent(shapeLayer: ColorShapeLayer, color: Color.ResolvedHDR, strokedPath: Path, origin: CGPoint, style: StrokeStyle) {
    let cgPath: CGPath
    if (origin.x != 0) || (origin.y != 0) {
        // <+188>
        let transform = CGAffineTransform(translationX: -origin.x, y: -origin.y)
        
        cgPath = strokedPath
            .applying(transform)
            .cgPath
    } else {
        // <+68>
        cgPath = strokedPath.cgPath
    }
    
    // <+396>
    shapeLayer.path = cgPath
    shapeLayer.fillColor = Color
        .Resolved(linearRed: 0, linearGreen: 0, linearBlue: 0, opacity: 0)
        .cgColor
    shapeLayer.strokeColor = color.cgColor
    shapeLayer.lineWidth = style.lineWidth
    shapeLayer.miterLimit = style.miterLimit
    
    // <+552>
    let lineCap: CAShapeLayerLineCap
    switch style.lineCap {
    case .butt:
        lineCap = .butt
    case .round:
        lineCap = .round
    case .square:
        lineCap = .square
    @unknown default:
        lineCap = .butt
    }
    shapeLayer.lineCap = lineCap
    
    let lineJoin: CAShapeLayerLineJoin
    switch style.lineJoin {
    case .miter:
        lineJoin = .miter
    case .round:
        lineJoin = .round
    case .bevel:
        lineJoin = .bevel
    @unknown default:
        lineJoin = .miter
    }
    shapeLayer.lineJoin = lineJoin
    
    shapeLayer.lineDashPhase = style.dashPhase
    shapeLayer.lineDashPattern = style.dash as [NSNumber]
}

fileprivate final class UnclippedGradientLayer : CALayer {
    override init() {
        assertUnimplemented()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    override init(layer: Any) {
        assertUnimplemented()
    }
}

fileprivate final class PaintShapeLayer : CALayer {
    var path: Path
    var origin: CGPoint
    var paint: AnyResolvedPaint?
    var paintBounds: CGRect
    var fillStyle: FillStyle
    
    override func draw(in context: CGContext) {
        assertUnimplemented()
    }
    
    override init() {
        assertUnimplemented()
    }
    
    required init?(coder: NSCoder) {
        return nil
    }
    
    override init(layer: Any) {
        assertUnimplemented()
    }
}

fileprivate final class ColorShapeLayer : CAShapeLayer {
    override init() {
        super.init()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override init(layer: Any) {
        super.init(layer: layer)
    }
}

extension CALayer {
    @inline(always) // 원래 없음
    static var isPaintShapeLayer: Bool {
        return self == PaintShapeLayer.self
    }
    
    @inline(always) // 원래 없음
    static var isColorShapeLayer: Bool {
        return self == ColorShapeLayer.self
    }
}
