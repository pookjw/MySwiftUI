package import CoreGraphics

package struct GraphicsImage : Equatable, ProtobufEncodableMessage, ProtobufDecodableMessage {
    var contents: GraphicsImage.Contents? // 0x0
    private(set) var scale: CGFloat // 0x10
    private(set) var unrotatedPixelSize: CGSize // 0x18
    private(set) var orientation: Image.Orientation // 0x28
    var maskColor: Color.ResolvedHDR? // 0x2c
    var resizingInfo: Image.ResizingInfo? // 0x48
    private var isAntialiased: Bool // 0x69
    private var interpolation: Image.Interpolation // 0x6a
    package var allowedDynamicRange: Image.DynamicRange = .standard // 0x6b
    
    var isTemplate: Bool {
        assertUnimplemented()
    }
    
    var bitmapOrientation: Image.Orientation {
        assertUnimplemented()
    }
    
    var headroom: Float {
        assertUnimplemented()
    }
    
    var pixelSize: CGSize {
        assertUnimplemented()
    }
    
    var size: CGSize {
        assertUnimplemented()
    }
    
    var styleResolverMode: _ShapeStyle_ResolverMode {
        if let contents {
            if case .vectorGlyph(let glyph) = contents {
                // <+52>
                return _ShapeStyle_ResolverMode(
                    rbSymbolStyleMask: glyph.animator.styleMask,
                    location: glyph.location
                )
            } else {
                // <+148>
                return _ShapeStyle_ResolverMode(
                    foregroundLevels: (self.maskColor == nil) ? 0 : 1,
                    options: []
                )
            }
        } else {
            // <+40>
            return _ShapeStyle_ResolverMode(foregroundLevels: 0, options: [])
        }
    }
    
    package init(
        contents: GraphicsImage.Contents?,
        scale: CGFloat,
        unrotatedPixelSize: CGSize,
        orientation: Image.Orientation,
        isTemplate: Bool,
        resizingInfo: Image.ResizingInfo?,
        antialiased: Bool = true,
        interpolation: Image.Interpolation = .low
    ) {
        self.contents = contents
        self.scale = scale
        self.unrotatedPixelSize = unrotatedPixelSize
        self.orientation = orientation
        self.maskColor = isTemplate ? .white : nil
        self.resizingInfo = resizingInfo
        self.isAntialiased = antialiased
        self.interpolation = interpolation
    }
    
    package static func == (a: GraphicsImage, b: GraphicsImage) -> Bool {
        assertUnimplemented()
    }
    
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
    
    package init(from decoder: inout ProtobufDecoder) throws {
        assertUnimplemented()
    }
    
    package func redact(in environment: EnvironmentValues) {
        assertUnimplemented()
    }
    
    package func render(at size: CGSize, prefersMask: Bool = false) -> CGImage? {
        assertUnimplemented()
    }
    
    func slicesAndTiles(at size: CGSize?) -> Image.ResizingInfo? {
        assertUnimplemented()
    }
    
    package func withRBImage(image: (AnyObject) -> Void, color: (Color.ResolvedHDR) -> Void) {
        assertUnimplemented()
    }
}

extension GraphicsImage {
    package enum Contents : Equatable, @unchecked Sendable {
        case cgImage(CGImage)
        case ioSurface(IOSurfaceRef)
        indirect case vectorGlyph(ResolvedVectorGlyph)
        indirect case vectorLayer(VectorImageLayer)
        indirect case color(Color.ResolvedHDR)
        indirect case named(NamedImage.Key)
        
        package static func == (lhs: GraphicsImage.Contents, rhs: GraphicsImage.Contents) -> Bool {
            assertUnimplemented()
        }
        
        init?(_: GraphicsImage.WeakContents) {
            assertUnimplemented()
        }
    }
    
    enum WeakContents {
        case cgImage(WeakBox<CGImage>)
        case ioSurface(WeakBox<IOSurfaceRef>)
        case vectorLayer(WeakBox<VectorImageContents>)
    }
}
