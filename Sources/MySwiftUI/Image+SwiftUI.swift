// 47E85C485E11398B3F3140DCB9554BB7
public import UIKit
public import MySwiftUICore
private import _UIKitPrivate
private import CoreUI
private import SFSymbols
private import CoreSVG

@available(iOS 13.0, tvOS 13.0, watchOS 6.0, *)
@available(macOS, unavailable)
extension Image {
    public init(uiImage: UIImage) {
        self.init(uiImage)
    }
}

extension UIImage : ImageProvider {
    package func resolve(in context: ImageResolutionContext) -> Image.Resolved {
        let hasImageAsset = self._hasImageAsset
        let isSymbolImage = self.isSymbolImage
        let image: UIImage?
        
        if isSymbolImage {
            // <+372>
            image = nil
        } else if !hasImageAsset {
            // <+372>
            image = nil
        } else if let imageAsset {
            // <+148>
            let resolved = self.traitCollection.resolvedTraitCollection(
                environment: context.environment,
                wrapper: nil,
                forImageAssetsOnly: true,
                options: .forImageAssetsOnly
            )
            
            image = imageAsset.image(with: resolved)
        } else {
            // <+372>
            image = nil
        }
        
        if let image {
            return image._resolve(in: context)
        } else {
            return self._resolve(in: context)
        }
    }
    
    package func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
        return nil
    }
}

extension UIImage {
    fileprivate func _resolve(in context: ImageResolutionContext) -> Image.Resolved {
        // <+1436>
        let uiImageOrientation = self.imageOrientation
        // x29 - 0xac
        var imageOrientation: Image.Orientation
        switch uiImageOrientation {
        case .up:
            imageOrientation = .up
        case .down:
            imageOrientation = .down
        case .left:
            imageOrientation = .left
        case .right:
            imageOrientation = .right
        case .upMirrored:
            imageOrientation = .upMirrored
        case .downMirrored:
            imageOrientation = .downMirrored
        case .leftMirrored:
            imageOrientation = .leftMirrored
        case .rightMirrored:
            imageOrientation = .rightMirrored
        @unknown default:
            imageOrientation = .up
        }
        
        // x29 - 0xe8
        var renderingMode = self.renderingMode
        let contents: GraphicsImage.Contents?
        
        if
            self.isSymbolImage,
            let vectorGlyph = self.content().vectorGlyph
        {
            // <+1576>
            let info = SFSSymbolAssetInfo(
                forName: vectorGlyph.name!,
                allowsPrivate: true,
                locale: nil
            )
            
            let bundleIdentifier: String?
            if let info {
                bundleIdentifier = info.bundle.bundleIdentifier
            } else {
                bundleIdentifier = nil
            }
            
            // <+2316>
            let publicBundleIdentifier: String?
            if let bundle = SFSCoreGlyphsBundle.public() {
                publicBundleIdentifier = bundle.bundleIdentifier
            } else {
                publicBundleIdentifier = nil
            }
            
            // <+2560>
            let location: Image.Location
            if bundleIdentifier == publicBundleIdentifier {
                // <+3008>
                // <+3100>
                location = .system
            } else {
                // <+2648>
                let bundleIdentifier: String?
                if let info {
                    bundleIdentifier = info.bundle.bundleIdentifier
                } else {
                    bundleIdentifier = nil
                }
                
                let privateBundleIdentifier: String?
                if let bundle = SFSCoreGlyphsBundle.private() {
                    privateBundleIdentifier = bundle.bundleIdentifier
                } else {
                    privateBundleIdentifier = nil
                }
                
                if bundleIdentifier == privateBundleIdentifier {
                    // <+3352>
                    // <+3100>
                    location = .privateSystem
                } else {
                    // <+3044>
                    let bundle = self._bundle() ?? Bundle.main
                    location = .bundle(bundle)
                }
            }
            
            // <+3100>
            if renderingMode == .automatic {
                renderingMode = .alwaysTemplate
            }

            var copy = context
            
            if let symbolConfiguration {
                let renderingMode: SymbolRenderingMode
                if symbolConfiguration._prefersMulticolor() {
                    // <+3216>
                    renderingMode = .multicolor
                    // <+3368>
                } else {
                    // <+3236>
                    if symbolConfiguration._hasSpecifiedHierarchicalColors() {
                        renderingMode = .hierarchical
                    } else if symbolConfiguration._hasSpecifiedPaletteColors() {
                        // <+3284>
                        renderingMode = .palette
                    } else {
                        // <+3364>
                        renderingMode = .monochrome
                    }
                    
                    // <+3368>
                }
                
                // <+3368>
                copy.symbolRenderingMode = renderingMode
                // <+3420>
            } else {
                // <+3420>
            }
            
            // <+3420>
            if uiImageOrientation == .upMirrored {
                imageOrientation = .up
            }
            
            if let catalog = location.catalog {
                // <+3448>
                let vectorGlyph = ResolvedVectorGlyph(
                    glyph: vectorGlyph,
                    value: Float(self.content().variableValue),
                    flipsRightToLeft: uiImageOrientation == .upMirrored,
                    in: copy,
                    at: location,
                    catalog: catalog
                )
                
                contents = .vectorGlyph(vectorGlyph)
                // <+3928>
            } else {
                // <+3804>
                contents = nil
                // <+3928>
            }
            
            // <+3928>
        } else {
            // <+1724>
            if
                self.content().isCGPDFPage(),
                let pdfPage = unsafe self.content().cgpdfPage()
            {
                let vectorLayer = unsafe VectorImageLayer(
                    pdfPage: pdfPage.takeUnretainedValue(),
                    size: self.content().size
                )
                
                contents = .vectorLayer(vectorLayer)
                // <+2296>
                // <+3928>
            } else if
                self.content().isCGSVGDocument(),
                let svgDocument = unsafe self.content().cgsvgDocument()
            {
                // <+2084>
                let vectorLayer = unsafe VectorImageLayer(
                    svgDocument: svgDocument.takeUnretainedValue(),
                    size: self.content().size
                )
                
                contents = .vectorLayer(vectorLayer)
                // <+2296>
                // <+3928>
            } else if let cgImage {
                contents = .cgImage(cgImage)
                // <+2296>
                // <+3928>
            } else if let ioSurface = unsafe self.ioSurface() {
                contents = unsafe .ioSurface(ioSurface.takeUnretainedValue())
                // <+2920>
                // <+3928>
            } else {
                contents = nil
                // <+3928>
            }
            
            // <+3928>
        }
        
        // <+3928>
        let d8 = self.scale
        let size = self.size
        var d10 = size.width
        var d9 = size.height
        
        var layoutMetrics: Image.LayoutMetrics? = nil
        
        if self.isSymbolImage {
            let contentInsets = self.contentInsets()
            let d11 = contentInsets.top
            let d12 = contentInsets.left
            let d13 = contentInsets.bottom
            let d14 = contentInsets.right
            let baselineOffsetFromBottom = self.baselineOffsetFromBottom
            var d1: CGFloat = 0
            var d0 = baselineOffsetFromBottom ?? d1
            d1 = d11 + d0
            d1 = d9 - d1
            
            layoutMetrics = Image.LayoutMetrics(
                baselineOffset: d0,
                capHeight: d1,
                contentSize: size,
                alignmentOrigin: CGPoint(x: contentInsets.left, y: contentInsets.top)
            )
            
            d0 = d12 + d14
            d10 = d10 - d0
            d0 = d11 + d13
            d9 = d9 - d0
            // <+4168>
        }
        
        // <+4168>
        let unapplied = CGSize(width: d10, height: d9)
            .unapply(imageOrientation)
        d9 = unapplied.width
        d10 = unapplied.height
        
        // <+4192>
        let templateRenderingMode: Image.TemplateRenderingMode?
        switch renderingMode {
        case .alwaysOriginal:
            // <+4256>
            templateRenderingMode = .original
        case .alwaysTemplate:
            // <+4244>
            templateRenderingMode = .template
        default:
            // <+4348>
            templateRenderingMode = nil
        }
        
        let isTemplate = context.environment.imageIsTemplate(renderingMode: templateRenderingMode)
        d9 = d8 * d9
        d10 = d8 * d10
        
        var graphicsImage = GraphicsImage(
            contents: contents,
            scale: d8,
            unrotatedPixelSize: CGSize(width: d9, height: d10),
            orientation: imageOrientation,
            isTemplate: isTemplate,
            resizingInfo: self.resizingInfo
        )
        
        // <+4588>
        graphicsImage.allowedDynamicRange = context.effectiveAllowedDynamicRange(for: graphicsImage)
        
        if context.environment.shouldRedactContent {
            graphicsImage.redact(in: context.environment)
        }
        
        // <+4708>
        let label: AccessibilityImageLabel?
        if let accessibilityLabel {
            label = .text(Text(verbatim: accessibilityLabel))
        } else {
            label = nil
        }
        
        // <+5000>
        var resolved = Image.Resolved(
            image: graphicsImage,
            decorative: false,
            label: label,
            basePlatformItemImage: self,
            backgroundShape: nil,
            backgroundCornerRadius: nil
        )
        
        if let layoutMetrics {
            resolved.layoutMetrics = layoutMetrics
        }
        
        return resolved
    }
    
    fileprivate var resizingInfo: Image.ResizingInfo? {
        if self.capInsets == .zero {
            return nil
        }
        
        return Image.ResizingInfo(
            capInsets: EdgeInsets(
                top: self.capInsets.top,
                leading: self.capInsets.left,
                bottom: self.capInsets.bottom,
                trailing: self.capInsets.right
            ),
            mode: (self.resizingMode == .tile) ? .tile : .stretch
        )
    }
}
