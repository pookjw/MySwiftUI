// 8E7DCD4CEB1ACDE07B249BFF4CBC75C0
package import Foundation
package import CoreUI
private import Synchronization
private import SFSymbols
private import _CoreTextPrivate
private import RenderBox
private import _CoreGraphicsPrivate

@usableFromInline
package class AnyImageProviderBox : @unchecked Sendable {
    func resolve(in context: ImageResolutionContext) -> Image.Resolved {
        fatalError("abstract")
    }
    
    func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
        fatalError("abstract")
    }
    
    func isEqual(to other: AnyImageProviderBox) -> Bool {
        fatalError("abstract")
    }
    
    init() {}
}

final class ImageProviderBox<T : ImageProvider> : AnyImageProviderBox, @unchecked Sendable {
    private let base: T
    
    override func resolve(in context: ImageResolutionContext) -> Image.Resolved {
        return self.base.resolve(in: context)
    }
    
    override func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
        assertUnimplemented()
    }
    
    override func isEqual(to other: AnyImageProviderBox) -> Bool {
        assertUnimplemented()
    }
    
    init(_ base: T) {
        self.base = base
        super.init()
    }
}

extension Image {
    struct NamedImageProvider : ImageProvider {
        static func == (lhs: Image.NamedImageProvider, rhs: Image.NamedImageProvider) -> Bool {
            assertUnimplemented()
        }
        
        var name: String // 0x0
        var value: Float? // 0x10
        var location: Image.Location // 0x18
        var backupLocation: Image.Location? // 0x20
        var label: AccessibilityImageLabel? // 0x28
        var decorative: Bool // 0x48
        
        init(name: String, value: Float?, location: Image.Location, label: AccessibilityImageLabel?, decorative: Bool, backupLocation: Image.Location?) {
            self.name = name
            self.value = value
            self.location = location
            self.backupLocation = backupLocation
            self.label = label
            self.decorative = decorative
        }
        
        func resolve(in context: ImageResolutionContext) -> Image.Resolved {
            /*
             self -> x20 -> x21
             context -> x0 -> x19 + 0x38
             */
            // <+108>
            let catalog: CUICatalog
            
            switch self.location {
            case .bundle(let bundle):
                // <+256>
                if let _catalog = NamedImage.sharedCache[bundle] {
                    // <+324>
                    catalog = _catalog.0
                } else {
                    // <+732>
                    return self.resolveError(in: context.environment)
                }
            case .system:
                // <+216>
                catalog = Image.Location.systemAssetManager.catalog
            case .privateSystem:
                // <+184>
                catalog = Image.Location.privateSystemAssetManager.catalog
            }
            
            if let vectorInfo = self.vectorInfo(in: context, from: catalog, at: self.location) {
                // <+460>
                return self.resolveVector(
                    info: vectorInfo,
                    value: self.value,
                    in: context,
                    at: self.location,
                    catalog: catalog
                )
            }
            
            // <+592>
            switch self.backupLocation {
            case .bundle(let bundle):
                // <+676>
                if let catalog = NamedImage.sharedCache[bundle] {
                    // <+720>
                    if let vectorInfo = self.vectorInfo(in: context, from: catalog.0, at: .bundle(bundle)) {
                        // <+1024>
                        return self.resolveVector(
                            info: vectorInfo,
                            value: self.value,
                            in: context,
                            at: .bundle(bundle),
                            catalog: catalog.0
                        )
                    } else {
                        // <+1164>
                        // <+1236>
                    }
                } else {
                    // <+1256>
                }
            case .system:
                // <+876>
                let catalog = Image.Location.systemAssetManager.catalog
                
                if let vectorInfo = self.vectorInfo(in: context, from: catalog, at: .system) {
                    // <+1024>
                    return self.resolveVector(
                        info: vectorInfo,
                        value: self.value,
                        in: context,
                        at: .system,
                        catalog: catalog
                    )
                } else {
                    // <+1164>
                    // <+1236>
                }
            case .privateSystem:
                // <+836>
                let catalog = Image.Location.privateSystemAssetManager.catalog
                
                if let vectorInfo = self.vectorInfo(in: context, from: catalog, at: .privateSystem) {
                    // <+1024>
                    return self.resolveVector(
                        info: vectorInfo,
                        value: self.value,
                        in: context,
                        at: .privateSystem,
                        catalog: catalog
                    )
                } else {
                    // <+1164>
                    // <+1236>
                }
            case nil:
                // <+1236>
                break
            }
            
            // <+1256>
            guard case .bundle(_) = self.location else {
                return self.resolveError(in: context.environment)
            }
            
            // <+1276>
            let key = NamedImage.BitmapKey(
                name: self.name,
                location: self.location,
                in: context.environment
            )
            
            guard let info = NamedImage.sharedCache[key, key.location] else {
                return self.resolveError(in: context.environment)
            }
            
            return self.resolveBitmap(key: key, info: info, in: context)
        }
        
        func resolveError(in environment: EnvironmentValues) -> Image.Resolved {
            assertUnimplemented()
        }
        
        func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
            assertUnimplemented()
        }
    }
    
    struct ResizableProvider : ImageProvider {
        var base: Image
        var capInsets: EdgeInsets
        var resizingMode: Image.ResizingMode
        
        static func == (lhs: Image.ResizableProvider, rhs: Image.ResizableProvider) -> Bool {
            assertUnimplemented()
        }
        
        func resolve(in context: ImageResolutionContext) -> Image.Resolved {
            var resolved = self.base.provider.resolve(in: context)
            
            resolved.image.resizingInfo = Image.ResizingInfo(
                capInsets: self.capInsets,
                mode: self.resizingMode
            )
            
            return resolved
        }
        
        func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
            assertUnimplemented()
        }
    }
}

extension Image.NamedImageProvider {
    fileprivate func vectorInfo(
        in context: ImageResolutionContext,
        from catalog: CUICatalog,
        at location: Image.Location
    ) -> NamedImage.VectorInfo? {
        /*
         self -> x20
         context -> x0 -> x23
         catalog -> x1 -> x19 + 0x88
         location -> x2 -> x21
         */
        // <+540>
        var symbolVariants = context.environment.symbolVariants
        
        if symbolVariants.contains(.background) {
            symbolVariants.subtract(.background)
            symbolVariants.formUnion(.fill)
        }
        
        let name = self.name
        var vectorInfo: NamedImage.VectorInfo?
        
        if symbolVariants.contains(.slash) {
            // <+664>
            let slashName = "\(name).slash"
            
            if let variantName = symbolVariants.shapeVariantName(name: slashName) {
                var aliasedName = location.aliasedName(variantName)
                
                if let fillVariant = location.fillVariant(symbolVariants, name: aliasedName) {
                    aliasedName = fillVariant
                }
                
                let viewGraphIdiom = context.environment.viewGraphIdiom
                let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass
                
                let vectoryKey = NamedImage.VectorKey(
                    name: aliasedName,
                    location: location,
                    in: context.environment,
                    textStyle: context.textStyle,
                    idiom: cuiDeviceClass.rawValue
                )
                
                vectorInfo = NamedImage.sharedCache[vectoryKey, catalog]
            }
            
            // <+1280>
            if vectorInfo == nil {
                let name = location.aliasedName(slashName)
                
                if let fillVariant = location.fillVariant(symbolVariants, name: name) {
                    let viewGraphIdiom = context.environment.viewGraphIdiom
                    let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass

                    let vectorKey = NamedImage.VectorKey(
                        name: fillVariant,
                        location: location,
                        in: context.environment,
                        textStyle: context.textStyle,
                        idiom: cuiDeviceClass.rawValue
                    )

                    vectorInfo = NamedImage.sharedCache[vectorKey, catalog]
                    // <+2052>
                } else {
                    // <+2088>
                }
            }
            
            if vectorInfo == nil {
                let aliasedName = location.aliasedName(slashName)
                let viewGraphIdiom = context.environment.viewGraphIdiom
                let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass
                
                let vectoryKey = NamedImage.VectorKey(
                    name: aliasedName,
                    location: location,
                    in: context.environment,
                    textStyle: context.textStyle,
                    idiom: cuiDeviceClass.rawValue
                )
                
                vectorInfo = NamedImage.sharedCache[vectoryKey, catalog]
            }
        }
        
        // <+1752>
        if vectorInfo == nil, let variantName = symbolVariants.shapeVariantName(name: name) {
            // <+1784>
            var aliasedName = location.aliasedName(variantName)
            
            if let fillVariant = location.fillVariant(symbolVariants, name: aliasedName) {
                // <+1864>
                aliasedName = fillVariant
            }
            
            // <+1888>
            let viewGraphIdiom = context.environment.viewGraphIdiom
            // <+2296>
            let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass
            
            let vectoryKey = NamedImage.VectorKey(
                name: aliasedName,
                location: location,
                in: context.environment,
                textStyle: context.textStyle,
                idiom: cuiDeviceClass.rawValue
            )
            
            vectorInfo = NamedImage.sharedCache[vectoryKey, catalog]
        }
        
        // <+2528>
        if vectorInfo == nil {
            let aliasedName = location.aliasedName(name)
            
            if let fillVariant = location.fillVariant(symbolVariants, name: aliasedName) {
                let viewGraphIdiom = context.environment.viewGraphIdiom
                let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass
                
                let vectoryKey = NamedImage.VectorKey(
                    name: fillVariant,
                    location: location,
                    in: context.environment,
                    textStyle: context.textStyle,
                    idiom: cuiDeviceClass.rawValue
                )
                
                vectorInfo = NamedImage.sharedCache[vectoryKey, catalog]
            } else {
                // <+2984>
            }
        }
        
        // <+2984>
        if vectorInfo == nil {
            let aliasedName = location.aliasedName(name)
            let viewGraphIdiom = context.environment.viewGraphIdiom
            let cuiDeviceClass = viewGraphIdiom.cuiDeviceClass
            
            let vectoryKey = NamedImage.VectorKey(
                name: aliasedName,
                location: location,
                in: context.environment,
                textStyle: context.textStyle,
                idiom: cuiDeviceClass.rawValue
            )
            
            vectorInfo = NamedImage.sharedCache[vectoryKey, catalog]
        }
        
        guard let vectorInfo else {
            return nil
        }
        
        // <+3512>
        guard context.environment.shouldRedactSymbolImages else {
            return vectorInfo
        }
        
        return self.placeholderVectorInfo(in: context)
    }
    
    fileprivate func resolveVector(
        info: NamedImage.VectorInfo,
        value: Float?,
        in context: ImageResolutionContext,
        at location: Image.Location,
        catalog: CUICatalog
    ) -> Image.Resolved {
        /*
         info -> x0 -> x23
         value -> x1 -> x27
         context -> x2 -> x25
         location -> x3 -> x22
         catalog -> x4 -> x19 + 0x58
         */
        // <+132>
        // inlined
        let resolvedVectorGlyph = ResolvedVectorGlyph(
            glyph: info.glyph,
            value: value,
            flipsRightToLeft: info.flipsRightToLeft,
            in: context,
            at: location,
            catalog: catalog
        )
        
        // <+556>
        var unrotatedPixelSize = resolvedVectorGlyph.animator.alignmentRect.size
        var info = info
        let symbolVariants = context.environment.symbolVariants
        let backgroundShape: SymbolVariants.Shape?
        let backgroundCornerRadius: CGFloat?
        
        if symbolVariants.contains(.background) {
            // <+704>
            backgroundShape = symbolVariants.shape ?? .square
            let symbolsGrowToFitBackground = context.environment.symbolsGrowToFitBackground
            
            // <+892>
            let options = CUIVectorGlyphGraphicVariantOptions()
            options.shape = symbolVariants.cuiShape
            options.imageScaling = symbolsGrowToFitBackground ? .unknown1 : .unknown3
            
            if let variant = info.glyph.graphicVariant(with: options) {
                // <+976>
                let interiorAlignmentRect = variant.interiorAlignmentRect
                unrotatedPixelSize = interiorAlignmentRect.size
                info.layoutMetrics.baselineOffset = variant.baselineOffset
                info.layoutMetrics.capHeight = variant.capHeight
                info.layoutMetrics.contentSize = variant.contentBounds.size
                info.layoutMetrics.alignmentOrigin = interiorAlignmentRect.origin
                info.layoutMetrics.backgroundSize = variant.alignmentRect.size
                backgroundCornerRadius = context.environment.symbolBackgroundCornerRadius
                
                if symbolVariants == .none {
                    // <+1148>
                    if let metrics = context.environment._visionOSGlyphOnlyButtonNudgingMetrics {
                        // <+1188>
                        info.layoutMetrics.adjustForImageAlignmentRoundingIfNeeded(
                            glyph: info.glyph,
                            nudging: metrics
                        )
                        
                        // <+1216>
                    } else {
                        // <+1212>
                    }
                } else {
                    // <+1216>
                }
            } else {
                // <+2000>
                backgroundCornerRadius = context.environment.symbolBackgroundCornerRadius
                
                if
                    symbolVariants == .none,
                    let metrics = context.environment._visionOSGlyphOnlyButtonNudgingMetrics
                {
                    info.layoutMetrics.adjustForImageAlignmentRoundingIfNeeded(
                        glyph: info.glyph,
                        nudging: metrics
                    )
                }
                
                // <+1216>
            }
        } else if symbolVariants == .none {
            backgroundShape = nil
            backgroundCornerRadius = nil
            // <+808>
            if let metrics = context.environment._visionOSGlyphOnlyButtonNudgingMetrics {
                info.layoutMetrics.adjustForImageAlignmentRoundingIfNeeded(
                    glyph: info.glyph,
                    nudging: metrics
                )
            }
            
            // <+1216>
        } else {
            backgroundShape = nil
            backgroundCornerRadius = nil
            // <+856>
            // <+1216>
        }
        
        // <+1216>
        let scale = info.glyph.scale()
        
        // inlined
        var image = GraphicsImage(
            contents: .vectorGlyph(resolvedVectorGlyph),
            scale: scale,
            unrotatedPixelSize: CGSize(
                width: unrotatedPixelSize.width * scale,
                height: unrotatedPixelSize.height * scale
            ),
            orientation: .up,
            isTemplate: true,
            resizingInfo: nil,
            antialiased: true,
            interpolation: .low
        )
        
        if context.environment.shouldRedactSymbolImages {
            var resolved = Color.foreground.provider.resolveHDR(in: context.environment)
            resolved.opacity *= 0.16
            image.contents = .color(resolved)
        }
        
        // <+1676>
        var resolved = Image.Resolved(
            image: image,
            decorative: self.decorative,
            label: self.label,
            basePlatformItemImage: nil,
            backgroundShape: backgroundShape,
            backgroundCornerRadius: backgroundCornerRadius
        )
        
        // <+1904>
        resolved.layoutMetrics = info.layoutMetrics
        
        return resolved
    }
    
    fileprivate func resolveBitmap(
        key: NamedImage.BitmapKey,
        info: NamedImage._BitmapInfo<GraphicsImage.Contents>,
        in context: ImageResolutionContext
    ) -> Image.Resolved {
        assertUnimplemented()
    }
    
    fileprivate func placeholderVectorInfo(in: ImageResolutionContext) -> NamedImage.VectorInfo? {
        assertUnimplemented()
    }
}

package protocol ImageProvider : Equatable {
    func resolve(in context: ImageResolutionContext) -> Image.Resolved
    func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved?
}

package enum NamedImage {
    @safe nonisolated(unsafe) static let sharedCache = NamedImage.Cache(archiveDelegate: nil)
    
    struct VectorKey : Hashable {
        var catalogKey: CatalogKey // 0x0
        var name: String // 0x8
        var scale: CGFloat // 0x18
        var layoutDirection: LayoutDirection // 0x20
        var locale: Locale // 0x20 (offset field)
        var weight: Font.Weight // 0x24 (offset field)
        var imageScale: Image.HashableScale // 0x28 (offset field)
        var pointSize: CGFloat // 0x2c (offset field)
        var location: Image.Location // 0x30 (offset field)
        var idiom: Int // 0x34 (offset field)
        
        init(
            name: String,
            location: Image.Location,
            in environment: EnvironmentValues,
            textStyle: Text.Style?,
            idiom: Int
        ) {
            // <+188>
            self.catalogKey = CatalogKey(environment)
            self.name = name
            self.scale = environment.displayScale
            self.layoutDirection = environment.layoutDirection
            self.locale = environment.locale
            
            let traits: Font.ResolvedTraits
            if let textStyle {
                // <+780>
                traits = textStyle.fontTraits(in: environment)
            } else {
                // <+720>
                traits = environment.effectiveSymbolFont.resolveTraits(in: environment)
            }
            
            let d9 = traits.pointSize
            var d8 = traits.weight
            
            let legibilityWeight = environment.legibilityWeight
            switch legibilityWeight {
            case .regular:
                // <+1028>
                break
            case .bold:
                // <+1016>
                d8 = CTFontGetAccessibilityBoldWeightOfWeight(d8)
            case nil:
                // <+1028>
                break
            }
            
            self.weight = Font.Weight(value: d8)
            self.imageScale = Image.HashableScale(environment.imageScale)
            self.pointSize = d9
            self.location = location
            self.idiom = idiom
        }
        
        fileprivate func loadVectorInfo(from catalog: CUICatalog, idiom: Int) -> NamedImage.VectorInfo? {
            let values: [(ColorScheme?, ColorSchemeContrast)]
            if self.catalogKey.contrast == .standard {
                // <+156>
                values = [
                    (self.catalogKey.colorScheme, .standard),
                    (nil, .standard)
                ]
            } else {
                // <+88>
                values = [
                    (self.catalogKey.colorScheme, self.catalogKey.contrast),
                    (self.catalogKey.colorScheme, .standard),
                    (nil, self.catalogKey.contrast),
                    (nil, .standard)
                ]
            }
            
            var glyph: CUINamedVectorGlyph? = nil
            
            let block: ((String) -> CUINamedVectorGlyph?) = { key in
                // $s7SwiftUI10NamedImageO9VectorKeyV04loadE4Info33_8E7DCD4CEB1ACDE07B249BFF4CBC75C0LL4from5idiomAC0eH0AGLLVSgSo10CUICatalogC_SitFSo08CUINamedE5GlyphCSgSSXEfU_
                /*
                 key -> x0/x1 -> x26/x23
                 catalog -> x2 -> x24
                 self -> x3 -> x22
                 idiom -> x4 -> x27
                 */
                let glyphSize: CUIGlyphSize
                switch self.imageScale {
                case .small:
                    glyphSize = .unknown1
                case .medium:
                    glyphSize = .unknown2
                case .large:
                    glyphSize = .unknown3
                case .ccSmall:
                    glyphSize = .unknown1
                case .ccMedium:
                    glyphSize = .unknown2
                case .ccLarge:
                    glyphSize = .unknown3
                case .wtMedium:
                    glyphSize = .unknown2
                }
                
                let glyph_1 = catalog.namedVectorGlyph(
                    withName: self.name,
                    scaleFactor: self.scale,
                    deviceIdiom: idiom,
                    layoutDirection: (self.layoutDirection == .leftToRight) ? .unknown5 : .unknown4,
                    glyphSize: glyphSize,
                    glyphWeight: self.weight.glyphWeight,
                    glyphPointSize: self.pointSize,
                    appearanceName: key,
                    locale: self.locale
                )
                
                guard let glyph_1 else {
                    return nil
                }
                
                let scale = self.symbolSizeScale(for: glyph_1)
                
                guard !(scale == 1) else {
                    return glyph_1
                }
                
                let value: CGFloat
                switch self.imageScale {
                case .small:
                    value = 1
                case .medium:
                    value = 1.276
                case .large:
                    value = 1.647
                case .ccSmall:
                    value = 1
                case .ccMedium:
                    value = 1.276
                case .ccLarge:
                    value = 1.647
                case .wtMedium:
                    value = 1.276
                }
                
                let glyph_2 = catalog.namedVectorGlyph(
                    withName: self.name,
                    scaleFactor: self.scale,
                    deviceIdiom: idiom,
                    layoutDirection: (self.layoutDirection == .leftToRight) ? .unknown5 : .unknown4,
                    glyphContinuousSize: scale * value,
                    glyphContinuousWeight: self.weight.glyphContinuousWeight,
                    glyphPointSize: self.pointSize,
                    appearanceName: key,
                    locale: self.locale
                )
                
                return glyph_2 ?? glyph_1
            }
            
            for (scheme, contrast) in values {
                guard glyph == nil else {
                    continue
                }
                
                let key: String
                switch scheme {
                case .light:
                    switch contrast {
                    case .standard:
                        key = "UIAppearanceLight"
                    case .increased:
                        key = "UIAppearanceHighContrastLight"
                    }
                case .dark:
                    switch contrast {
                    case .standard:
                        key = "UIAppearanceDark"
                    case .increased:
                        key = "UIAppearanceHighContrastDark"
                    }
                case nil:
                    switch contrast {
                    case .standard:
                        key = "UIAppearanceAny"
                    case .increased:
                        key = "UIAppearanceHighContrastAny"
                    }
                }
                
                glyph = block(key)
            }
            
            guard let glyph else {
                return nil
            }
            
            let layoutDirection = glyph.layoutDirection
            let isFlippable = glyph.isFlippable
            
            let flipsRightToLeft: Bool
            if !isFlippable || (layoutDirection == .unknown0) {
                // <+652>
                flipsRightToLeft = false
            } else {
                // <+624>
                let x8: CUIUserInterfaceLayoutDirection = (self.layoutDirection == .leftToRight) ? .unknown5 : .unknown4
                flipsRightToLeft = (x8 != layoutDirection)
            }
            
            // <+652>
            let metrics = Image.LayoutMetrics(glyph: glyph, flipsRightToLeft: flipsRightToLeft)
            
            return NamedImage.VectorInfo(
                glyph: glyph,
                flipsRightToLeft: flipsRightToLeft,
                layoutMetrics: metrics,
                catalog: catalog
            )
        }
        
        fileprivate func symbolSizeScale(for glyph: CUINamedVectorGlyph) -> CGFloat {
            let allowedScaleRange = self.imageScale.allowedScaleRange
            
            guard allowedScaleRange.lowerBound < allowedScaleRange.upperBound else {
                return allowedScaleRange.lowerBound
            }
            
            let d9 = allowedScaleRange.lowerBound
            let d8 = allowedScaleRange.upperBound
            
            guard let monochromeLayers = glyph.monochromeLayers() else {
                return 1
            }
            
            let metricCenter = glyph.metricCenter
            let scale = glyph.scale()
            
            var accumulator = RadiusAccumulator(
                value0: Float(metricCenter.x),
                value1: Float(metricCenter.y),
                value2: Float(1.0 / scale),
                value3: 0
            )
            
            for layer in monochromeLayers {
                guard layer.opacity > 0 else {
                    continue
                }
                
                if let tags = layer.tags {
                    var hasSlash = false
                    
                    for tag in tags {
                        if tag == "_slash" {
                            hasSlash = true
                            break
                        }
                    }
                    
                    if hasSlash {
                        continue
                    }
                }
                
                if let tags = layer.tags {
                    var hasBadge = false
                    
                    for tag in tags {
                        if tag == "_badge" {
                            hasBadge = true
                            break
                        }
                    }
                    
                    if hasBadge {
                        continue
                    }
                }
                
                // <+664>
                guard let shape = unsafe layer.shape() else {
                    continue
                }
                
                // inlined
                unsafe accumulator.addPath(shape.takeUnretainedValue())
            }
            
            // <+728>
            var d0 = self.imageScale.circleDotFillSize(pointSize: self.pointSize, weight: self.weight)
            d0 = self.imageScale.maxRadius(diameter: d0)
            let d1 = d0
            let s2 = accumulator.value3
            d0 = 1
            
            guard s2 > 0 else {
                return d0
            }
            
            d0 = CGFloat(sqrtf(s2))
            d0 = d1 / d0
            d0 = (d9 <= d0) ? d0 : d9
            d0 = (d8 < d0) ? d8 : d0
            
            return d0
        }
    }
    
    package struct BitmapKey : Hashable, ProtobufEncodableMessage, ProtobufDecodableMessage {
        package static func == (lhs: Self, rhs: Self) -> Bool {
            assertUnimplemented()
        }
        
        private var catalogKey: CatalogKey // 0x0
        private var name: String // 0x8
        private var scale: CGFloat // 0x18
        fileprivate private(set) var location: Image.Location // 0x20
        private var layoutDirection: LayoutDirection // 0x28
        private var locale: Locale // 0x24 (offset field)
        private var gamut: DisplayGamut // 0x28 (offset field)
        fileprivate private(set) var idiom: Int // 0x2c (offset field)
        fileprivate private(set) var subtype: Int // 0x30 (offset field)
        private var horizontalSizeClass: Int8 // 0x34 (offset field)
        private var verticalSizeClass: Int8 // 0x38 (offset field)
        
        init(name: String, location: Image.Location, in environment: EnvironmentValues) {
            self.catalogKey = CatalogKey(environment)
            self.name = name
            self.scale = environment.displayScale
            self.location = location
            self.layoutDirection = environment.layoutDirection
            self.locale = environment.locale
            self.gamut = environment.displayGamut
            self.idiom = environment.viewGraphIdiom.cuiDeviceClass.rawValue
            self.subtype = environment.cuiAssetSubtype
            
            if let horizontalSizeClass = environment.horizontalSizeClass {
                switch horizontalSizeClass {
                case .compact:
                    self.horizontalSizeClass = 1
                case .regular:
                    self.horizontalSizeClass = 2
                }
            } else {
                self.horizontalSizeClass = 0
            }
            
            if let verticalSizeClass = environment.verticalSizeClass {
                switch verticalSizeClass {
                case .compact:
                    self.verticalSizeClass = 1
                case .regular:
                    self.verticalSizeClass = 2
                }
            } else {
                self.verticalSizeClass = 0
            }
        }
        
        package init(from decoder: inout ProtobufDecoder) throws {
            assertUnimplemented()
        }
        
        package func encode(to encoder: inout ProtobufEncoder) throws {
            assertUnimplemented()
        }
        
        package func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
        
        func loadBitmapInfo(location: Image.Location, idiom: Int, subtype: Int) -> NamedImage._BitmapInfo<GraphicsImage.Contents>? {
            let catalog: CUICatalog
            switch location {
            case .bundle(let bundle):
                // <+132>
                guard let existing = NamedImage.sharedCache[bundle] else {
                    return nil
                }
                
                catalog = existing.0
            case .system:
                // <+100>
                catalog = Image.Location.systemAssetManager.catalog
            case .privateSystem:
                // <+72>
                catalog = Image.Location.privateSystemAssetManager.catalog
            }
            
            let layoutDirection: CUIUserInterfaceLayoutDirection = (self.layoutDirection == .leftToRight) ? .unknown5 : .unknown4
            
            // <+168>
            let types: [CatalogAssetMatchType]
            if idiom == 8 {
                types = [
                    .cuiIdiom(8),
                    .appearance
                ]
            } else {
                types = [.appearance]
            }
            
            // <+292>
            let namedImage: CUINamedImage? = catalog.findAsset(key: self.catalogKey, matchTypes: types) { key in
                // $s7SwiftUI10NamedImageO9BitmapKeyV04loadE4Info8location5idiom7subtypeAC01_eH0Vy_AA08GraphicsD0V8ContentsOGSgAA0D0V8LocationO_S2itFSo08CUINamedD0CSgSSXEfU_TA
                /*
                 key -> x0/x1
                 catalog -> x2
                 self -> x3
                 idiom -> x4
                 subtype -> x5
                 layoutDirection -> x6
                 */
                return unsafe catalog.image(
                    withName: self.name,
                    scaleFactor: self.scale,
                    deviceIdiom: idiom,
                    deviceSubtype: UInt(bitPattern: subtype),
                    displayGamut: CUIDisplayGamut(rawValue: self.gamut.rawValue).unsafelyUnwrapped,
                    layoutDirection: layoutDirection,
                    sizeClassHorizontal: CUIUserInterfaceSizeClass(rawValue: Int(self.horizontalSizeClass)).unsafelyUnwrapped,
                    sizeClassVertical: CUIUserInterfaceSizeClass(rawValue: Int(self.verticalSizeClass)).unsafelyUnwrapped,
                    appearanceName: key,
                    locale: self.locale
                )
            }
            
            guard let namedImage else {
                return nil
            }
            
            let imageLayer: VectorImageLayer?
            if isLinkedOnOrAfter(.v3) && namedImage.preservedVectorRepresentation {
                // <+496>
                let namedVectorImage = catalog.namedVectorImage(
                    withName: self.name,
                    scaleFactor: self.scale,
                    displayGamut: self.gamut.rawValue,
                    layoutDirection: layoutDirection,
                    appearanceName: namedImage.appearance,
                    locale: self.locale
                )
                
                if let namedVectorImage {
                    let appearance_1 = namedVectorImage.appearance
                    let appearance_2 = namedImage.appearance
                    
                    if appearance_1 == appearance_2 {
                        // <+920>
                        imageLayer = VectorImageLayer(image: namedVectorImage, location: location, size: namedImage.size)
                    } else {
                        // <+1128>
                        imageLayer = nil
                    }
                } else {
                    // <+1128>
                    imageLayer = nil
                }
            } else {
                // <+1128>
                imageLayer = nil
            }
            
            let contents: GraphicsImage.Contents
            let unrotatedPixelSize: CGSize // d11, d9
            if let imageLayer {
                contents = .vectorLayer(imageLayer)
                let size = namedImage.size
                let scale = namedImage.scale
                unrotatedPixelSize = CGSize(width: size.width * scale, height: size.height * scale)
                // <+1316>
            } else {
                // <+1128>
                guard let image = namedImage.image else {
                    return nil
                }
                
                if
                    case .bundle(let bundle) = location,
                    let cached = NamedImage.sharedCache[bundle],
                    cached.retain
                {
                    // <+1200>
                    withExtendedLifetime(cached.0) {
                        unsafe CGImageSetProperty(
                            image,
                            "com.apple.SwiftUI.ObjectToRetain" as CFString,
                            Unmanaged.passUnretained(cached.0).toOpaque()
                        )
                    }
                    
                    // <+1272>
                }
                
                // <+1272>
                unrotatedPixelSize = CGSize(width: image.width, height: image.height)
                contents = .cgImage(image)
                // <+1316>
            }
            
            // <+1316>
            let renderingMode: Image.TemplateRenderingMode?
            switch namedImage.templateRenderingMode {
            case .unknown0:
                renderingMode = .original
            case .unknown1:
                renderingMode = .template
            default:
                renderingMode = nil
            }
            
            var orientation = Image.Orientation(exifValue: Int(namedImage.exifOrientation & 0xf)) ?? .up
            
            let layoutDirection_2 = namedImage.layoutDirection
            if namedImage.isFlippable && (layoutDirection_2 != .unknown0) && (layoutDirection != layoutDirection_2) {
                switch orientation {
                case .up:
                    orientation = .upMirrored
                case .upMirrored:
                    orientation = .up
                case .down:
                    orientation = .downMirrored
                case .downMirrored:
                    orientation = .down
                case .left:
                    orientation = .leftMirrored
                case .leftMirrored:
                    orientation = .left
                case .right:
                    orientation = .rightMirrored
                case .rightMirrored:
                    orientation = .right
                }
            }
            
            // <+1432>
            let scale = namedImage.scale
            
            let resizingInfo: Image.ResizingInfo?
            if namedImage.hasSliceInformation {
                // <+1456>
                let cuiEdgeInsets = namedImage.edgeInsets
                let resizingMode = namedImage.resizingMode
                
                resizingInfo = Image.ResizingInfo(
                    capInsets: EdgeInsets(
                        top: cuiEdgeInsets.top,
                        leading: cuiEdgeInsets.leading,
                        bottom: cuiEdgeInsets.bottom,
                        trailing: cuiEdgeInsets.trailing
                    ),
                    mode: (resizingMode != .unknown0) ? .stretch : .tile
                )
            } else {
                // <+1568>
                resizingInfo = nil
            }
            
            return NamedImage._BitmapInfo(
                contents: contents,
                scale: scale,
                orientation: orientation,
                unrotatedPixelSize: unrotatedPixelSize,
                renderingMode: renderingMode,
                resizingInfo: resizingInfo
            )
        }
    }
    
    enum WeakOrStrongImageContents : Sendable {
        case strong(GraphicsImage.Contents)
        case weak(GraphicsImage.WeakContents)
    }
    
    struct _BitmapInfo<T : Sendable> : Sendable {
        var contents: T
        var scale: CGFloat
        var orientation: Image.Orientation
        var unrotatedPixelSize: CGSize
        var renderingMode: Image.TemplateRenderingMode?
        var resizingInfo: Image.ResizingInfo?
        
        init(
            contents: T,
            scale: CGFloat,
            orientation: Image.Orientation,
            unrotatedPixelSize: CGSize,
            renderingMode: Image.TemplateRenderingMode?,
            resizingInfo: Image.ResizingInfo?
        ) {
            assertUnimplemented()
        }
        
        init<U : Sendable>(_: NamedImage._BitmapInfo<U>, contents: T) {
            assertUnimplemented()
        }
    }
    
    struct DecodedInfo {
        // TODO
    }
    
    package enum Key : Equatable {
        case bitmap(NamedImage.BitmapKey)
        case uuid(UUID)
    }
    
    enum Errors {
        // TOOD
    }
    
    final class Cache {
        let archiveDelegate: AnyArchivedViewDelegate?
        private let data: Synchronization::Mutex<NamedImage.Cache.Data>
        
        init(archiveDelegate: AnyArchivedViewDelegate?) {
            self.archiveDelegate = archiveDelegate
            self.data = Synchronization::Mutex.init(
                NamedImage.Cache.Data(
                    vectors: [:],
                    bitmaps: [:],
                    uuids: [:],
                    catalogs: [:]
                )
            )
            
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(releaseImages),
                name: Notification.Name(rawValue: "UIApplicationDidReceiveMemoryWarningNotification"),
                object: nil
            )
            
            NotificationCenter.default.addObserver(
                self,
                selector: #selector(releaseImages),
                name: Notification.Name(rawValue: "UIApplicationDidEnterBackgroundNotification"),
                object: nil
            )
        }
        
        func decode(_ key: NamedImage.Key) throws -> NamedImage.DecodedInfo {
            assertUnimplemented()
        }
        
        fileprivate subscript(_ key: NamedImage.VectorKey, _ catalog: CUICatalog) -> NamedImage.VectorInfo? {
            let vectorInfo = self.data.withLock { data in
                return data.vectors[key]
            }
            
            if
                let vectorInfo,
                let other = vectorInfo.catalog,
                other == catalog
            {
                return vectorInfo
            }
            
            // <+412>
            guard let info = key.loadVectorInfo(from: catalog, idiom: key.idiom) else {
                return nil
            }
            
            self.data.withLock { data in
                data.vectors[key] = info
            }
            
            return info
        }
        
        fileprivate subscript(_ key: NamedImage.BitmapKey, _ location: Image.Location) -> NamedImage._BitmapInfo<GraphicsImage.Contents>? {
            let info = self.data.withLock { data -> NamedImage._BitmapInfo<GraphicsImage.Contents>?? in
                // $s7SwiftUI10NamedImageO5CacheCyAC11_BitmapInfoVy_AA08GraphicsD0V8ContentsOGSgAC0F3KeyV_AA0D0V8LocationOtcigAMSgAE4Data33_8E7DCD4CEB1ACDE07B249BFF4CBC75C0LLVzYuYTXEfU_
                guard let index = data.bitmaps.index(forKey: key) else {
                    return nil
                }
                
                var existing = data.bitmaps.values[index]
                switch existing.contents {
                case .strong(let contents):
                    return NamedImage._BitmapInfo(existing, contents: contents)
                case .weak(let contents):
                    guard let strongContents = GraphicsImage.Contents(contents) else {
                        data.bitmaps.remove(at: index)
                        return nil
                    }
                    
                    existing.contents = .strong(strongContents)
                    data.bitmaps.values[index] = existing
                    return NamedImage._BitmapInfo(existing, contents: strongContents)
                }
            }
            
            if let info {
                return info
            }
            
            guard let newInfo = key.loadBitmapInfo(location: location, idiom: key.idiom, subtype: key.subtype) else {
                return nil
            }
            
            self.data.withLock { data in
                data.bitmaps[key] = NamedImage._BitmapInfo(newInfo, contents: .strong(newInfo.contents))
            }
            
            return newInfo
        }
        
        fileprivate subscript(_ bundle: Bundle) -> (CUICatalog, retain: Bool)? {
            // <+176>
            if let catalog = CUICatalog.defaultUICatalog(for: bundle) {
                return (catalog, false)
            }
            
            // <+208>
            guard let url = bundle.url(forResource: "Assets", withExtension: "car") else {
                return nil
            }
            
            // <+292>
            let catalog: CUICatalog? = self.data.withLock { data in
                // $s7SwiftUI10NamedImageO5CacheCySo10CUICatalogC_Sb6retaintSgSo8NSBundleCcigAGSgAE4Data33_8E7DCD4CEB1ACDE07B249BFF4CBC75C0LLVzYuYTXEfU_
                guard let box = data.catalogs[url] else {
                    return nil
                }
                
                return box.base
            }
            
            if let catalog {
                return (catalog, true)
            }
            
            // <+404>
            self.data.withLock { data in
                data.catalogs = data.catalogs.filter { value in
                    return value.value.base != nil
                }
            }
            
            guard let catalog = try? CUICatalog(url: url) else {
                return nil
            }
            
            self.data.withLock { data in
                data.catalogs[url] = WeakBox(catalog)
            }
            
            return (catalog, true)
        }
        
        @objc func releaseImages() {
            assertUnimplemented()
        }
    }
    
    fileprivate struct VectorInfo : @unchecked Sendable {
        private(set) var glyph: CUINamedVectorGlyph // 0x0
        private(set) var flipsRightToLeft: Bool // 0x8
        var layoutMetrics: Image.LayoutMetrics // 0x10
        private(set) weak var catalog: CUICatalog? // 0x50
    }
}

extension NamedImage.Cache {
    fileprivate struct Data {
        var vectors: [NamedImage.VectorKey: NamedImage.VectorInfo]
        fileprivate(set) var bitmaps: [NamedImage.BitmapKey: NamedImage._BitmapInfo<NamedImage.WeakOrStrongImageContents>]
        private(set) var uuids: [UUID: NamedImage.DecodedInfo]
        fileprivate(set) var catalogs: [URL: WeakBox<CUICatalog>]
    }
}

class AnyArchivedViewDelegate {
}

struct CatalogKey : Hashable, ProtobufDecodableMessage, ProtobufEncodableMessage {
    var colorScheme: ColorScheme
    var contrast: ColorSchemeContrast
    
    init(_ environment: EnvironmentValues) {
        self.colorScheme = environment.colorScheme
        self.contrast = environment.colorSchemeContrast
    }
    
    init(colorScheme: ColorScheme, contrast: ColorSchemeContrast) {
        self.colorScheme = colorScheme
        self.contrast = contrast
    }
    
    init(from decoder: inout ProtobufDecoder) throws {
        assertUnimplemented()
    }
    
    func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
}

extension Image {
    package enum Location : Hashable {
        case bundle(Bundle)
        case system // 0x0
        case privateSystem // 0x1
        
        package static func == (lhs: Image.Location, rhs: Image.Location) -> Bool {
            switch (lhs, rhs) {
            case (.bundle(let lhsBundle), .bundle(let rhsBundle)):
                if lhsBundle === rhsBundle {
                    return true
                }
                
                return lhsBundle.bundlePath == rhsBundle.bundlePath
            case (.system, .system):
                return true
            case (.privateSystem, .privateSystem):
                return true
            default:
                return false
            }
        }
        
        @safe nonisolated(unsafe) static let systemAssetManager: Image.Location.SystemAssetManager = {
            let bundle = SFSCoreGlyphsBundle.public()!
            let fillMapping = SFSymbols::nofill_to_fill
            let nameAliases = SFSymbols::name_aliases
            let symbols = SFSymbols::symbol_order
            
            return Image.Location.SystemAssetManager(
                catalog: try! CUICatalog(name: "Assets", from: bundle, error: ()),
                fillMapping: fillMapping,
                nameAliases: nameAliases,
                symbols: symbols
            )
        }()
        
        @safe nonisolated(unsafe) static let privateSystemAssetManager: Image.Location.SystemAssetManager = {
            let bundle = SFSCoreGlyphsBundle.private()!
            let fillMapping = SFSymbols::private_nofill_to_fill
            let nameAliases = SFSymbols::private_name_aliases
            let symbols = SFSymbols::private_symbol_order
            
            return Image.Location.SystemAssetManager(
                catalog: try! CUICatalog(name: "Assets", from: bundle, error: ()),
                fillMapping: fillMapping,
                nameAliases: nameAliases,
                symbols: symbols
            )
        }()
        
        package var catalog: CUICatalog? {
            switch self {
            case .bundle(let bundle):
                // <+88>
                return NamedImage.sharedCache[bundle]?.0
            case .system:
                // <+56>
                return Image.Location.systemAssetManager.catalog
            case .privateSystem:
                // <+28>
                return Image.Location.privateSystemAssetManager.catalog
            }
        }
        
        func fillVariant(_ variants: SymbolVariants, name: String) -> String? {
            guard variants.contains(.fill) else {
                return nil
            }
            
            switch self {
            case .bundle(_):
                // <+212>
                return "\(name).fill"
            case .system:
                // <+108>
                return Image.Location.systemAssetManager.fillMapping[name]
            case .privateSystem:
                // <+72>
                return Image.Location.privateSystemAssetManager.fillMapping[name]
            }
        }
        
        package func hash(into hasher: inout Hasher) {
            switch self {
            case .bundle(let bundle):
                hasher.combine(0)
                bundle.bundleURL.hash(into: &hasher)
            case .system:
                hasher.combine(1)
            case .privateSystem:
                hasher.combine(2)
            }
        }
        
        fileprivate func aliasedName(_ name: String) -> String {
            switch self {
            case .bundle(_):
                // <+144>
                return name
            case .system:
                // <+32>
                return Image.Location.systemAssetManager.nameAliases[name] ?? name
            case .privateSystem:
                // <+68>
                return Image.Location.privateSystemAssetManager.nameAliases[name] ?? name
            }
        }
    }
    
    enum HashableScale : Hashable {
        case small
        case medium
        case large
        case ccSmall
        case ccMedium
        case ccLarge
        case wtMedium
        
        init(_ scale: Image.Scale) {
            switch scale {
            case .small:
                self = .small
            case .medium:
                self = .medium
            case .large:
                self = .large
            }
        }
        
        fileprivate func circleDotFillSize(pointSize: CGFloat, weight: Font.Weight) -> CGFloat {
            assertUnimplemented()
        }
        
        fileprivate var allowedScaleRange: ClosedRange<CGFloat> {
            switch self {
            case .small, .medium, .large:
                // <+172>
                return 1.0...1.0
            case .ccSmall, .ccMedium, .ccLarge:
                // <+48>
                let d8: CGFloat
                if 
                    let value = UserDefaults.standard.value(forKey: "CCImageScale_MinimumScale"),
                    let casted = value as? CGFloat
                {
                    d8 = casted
                } else {
                    d8 = 0
                }
                
                let d1: CGFloat
                if 
                    let value = UserDefaults.standard.value(forKey: "CCImageScale_MaximumScale"),
                    let casted = value as? CGFloat
                {
                    d1 = casted
                } else {
                    d1 = .greatestFiniteMagnitude
                }
                
                return d8...d1
            case .wtMedium:
                // <+508>
                return 0.75...1.0
            }
        }
        
        fileprivate func maxRadius(diameter: CGFloat) -> CGFloat {
            assertUnimplemented()
        }
    }
}

extension Image.Location {
    struct SystemAssetManager {
        fileprivate let catalog: CUICatalog
        fileprivate let fillMapping: [String: String]
        fileprivate let nameAliases: [String: String]
        fileprivate let symbols: [String]
    }
}

extension EnvironmentValues {
    var shouldRedactSymbolImages: Bool {
        return self[ShouldRedactSymbolImagesKey.self]
    }
}

struct ShouldRedactSymbolImagesKey : DerivedEnvironmentKey {
    static func value(in environment: EnvironmentValues) -> Bool {
        guard environment.shouldRedactContent else {
            return false
        }
        
        return !environment.unredactSymbolImage
    }
}

extension Font.Weight {
    fileprivate var glyphWeight: _CUIThemeVectorGlyphWeight {
        var d0 = self.value
        var d1: CGFloat = -0.8
        d1 = abs(d1 - d0)
        var d2: CGFloat = 0.001
        
        guard !(d1 < d2) else {
            return .unknown1
        }
        
        // <+56>
        d1 = -0.6
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown2
        }
        
        // <+108>
        d1 = -0.4
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown3
        }
        
        d1 = 0
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown4
        }
        
        d1 = 0.23
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown5
        }
        
        d1 = 0.3
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown6
        }
        
        d1 = 0.4
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown7
        }
        
        d1 = 0.56
        d1 = abs(d1 - d0)
        d2 = 0.001
        
        guard !(d1 < d2) else {
            return .unknown8
        }
        
        d1 = 0.62
        d0 = abs(d1 - d0)
        d1 = 0.001
        
        return (d0 < d1) ? .unknown9 : .unknown4
    }
    
    fileprivate var glyphContinuousWeight: _CUIVectorGlyphContinuousWeight {
        assertUnimplemented()
    }
    
    fileprivate var allowedScaleRange: ClosedRange<CGFloat> {
        assertUnimplemented()
    }
}

fileprivate struct RadiusAccumulator {
    let value0: Float
    let value1: Float
    let value2: Float
    var value3: Float
    
    mutating func addPath(_ path: CGPath) {
        unsafe _withUnprotectedUnsafePointer(to: RBPathCallbacks.cgPath) { callbacks in
            let path = unsafe RBPath(
                unknown0: Unmanaged.passUnretained(path).toOpaque(),
                callbacks: callbacks
            )
            
            withUnsafeMutablePointer(to: &self) { pointer in
                unsafe path.applyLines(
                    UnsafeMutableRawPointer(pointer),
                    1
                ) { pointer, element, values in
                    // $s7SwiftUI17RadiusAccumulator33_8E7DCD4CEB1ACDE07B249BFF4CBC75C0LLV7addPathyySo9CGPathRefaFySpyADGXEfU_SbSv_So06RBLineN7ElementVSPy12CoreGraphics7CGFloatVGtcfU_To
                    guard (element == .unknown0) || (element == .unknown1) else {
                        return true
                    }
                    
                    let selfPtr = unsafe pointer
                        .assumingMemoryBound(to: RadiusAccumulator.self)
                    var v0_0 = unsafe selfPtr.pointee.value0
                    var v0_1 = unsafe selfPtr.pointee.value1
                    var v1_0 = unsafe Float(values.pointee)
                    var v1_1 = unsafe Float(values.advanced(by: 1).pointee)
                    let v2_0 = unsafe selfPtr.pointee.value2
                    let v3_0 = unsafe selfPtr.pointee.value3
                    
                    v1_0 = v1_0 * v2_0
                    v1_1 = v1_1 * v2_0
                    v0_0 = v1_0 - v0_0
                    v0_1 = v1_1 - v0_1
                    v0_0 = v0_0 * v0_0
                    v0_1 = v0_1 * v0_1
                    v0_0 = v0_0 + v0_1
                    
                    if v3_0 < v0_0 {
                        unsafe selfPtr.pointee.value3 = v0_0
                    }
                    
                    return true
                }
            }
        }
    }
}

extension EnvironmentValues {
    var unredactSymbolImage: Bool {
        get {
            return self[UnredactSymbolImage.self]
        }
        set {
            self[UnredactSymbolImage.self] = newValue
        }
    }
}

struct UnredactSymbolImage : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}

extension Image.LayoutMetrics {
    mutating func adjustForImageAlignmentRoundingIfNeeded(glyph: CUINamedVectorGlyph, nudging: [String: CGSize]) {
        assertUnimplemented()
    }
}

enum CatalogAssetMatchType {
    case cuiIdiom(Int)
    case always
    case appearance
}

extension CUICatalog {
    func findAsset<T : CUINamedLookup, U : Collection>(
        key: CatalogKey,
        matchTypes: U,
        assetLookup: (String) -> T?
    ) -> T? where U.Element == CatalogAssetMatchType {
        assertUnimplemented()
    }
}
