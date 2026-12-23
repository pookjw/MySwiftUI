// 8E7DCD4CEB1ACDE07B249BFF4CBC75C0
package import Foundation
internal import CoreUI
private import Synchronization
private import SFSymbols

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
            assertUnimplemented()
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
        
        if symbolVariants.contains(symbolVariants.slash) {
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
        assertUnimplemented()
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

enum NamedImage {
    @safe nonisolated(unsafe) static let sharedCache = NamedImage.Cache(archiveDelegate: nil)
    
    struct VectorKey {
        // TODO
        
        init(name: String, location: Image.Location, in: EnvironmentValues, textStyle: Text.Style?, idiom: Int) {
            assertUnimplemented()
        }
    }
    
    struct BitmapKey : Equatable {
        private var catalogKey: CatalogKey // 0x0
        private var name: String // 0x8
        private var scale: CGFloat // 0x18
        fileprivate private(set) var location: Image.Location // 0x20
        private var layoutDirection: LayoutDirection // 0x28
        private var locale: Locale // 0x30
        private var gamut: DisplayGamut // 0x40
        private var idiom: Int // 0x48
        private var subtype: Int // 0x50
        private var horizontalSizeClass: Int8 // 0x58
        private var verticalSizeClass: Int8 // 0x59
        
        init(name: String, location: Image.Location, in environment: EnvironmentValues) {
            assertUnimplemented()
        }
        
        static func == (lhs: Self, rhs: Self) -> Bool {
            assertUnimplemented()
        }
    }
    
    enum WeakOrStrongImageContents {
        // TODO
    }
    
    struct _BitmapInfo<T> {
        private var contents: T
        private var scale: CGFloat
        private var orientation: Image.Orientation
        private var unrotatedPixelSize: CGSize
        private var renderingMode: Image.TemplateRenderingMode?
        private var resizingInfo: Image.ResizingInfo?
    }
    
    struct DecodedInfo {
        // TODO
    }
    
    enum Key : Equatable {
        case bitmap(NamedImage.BitmapKey)
        case uuid(UUID)
    }
    
    enum Errors {
        // TOOD
    }
    
    final class Cache {
        let archiveDelegate: AnyArchivedViewDelegate?
        private let data: Mutex<NamedImage.Cache.Data>
        
        init(archiveDelegate: AnyArchivedViewDelegate?) {
            assertUnimplemented()
        }
        
        func decode(_ key: NamedImage.Key) throws -> NamedImage.DecodedInfo {
            assertUnimplemented()
        }
        
        fileprivate subscript(_ key: NamedImage.VectorKey, _ catalog: CUICatalog) -> NamedImage.VectorInfo? {
            assertUnimplemented()
        }
        
        fileprivate subscript(_ key: NamedImage.BitmapKey, _ location: Image.Location) -> NamedImage._BitmapInfo<GraphicsImage.Contents>? {
            assertUnimplemented()
        }
        
        fileprivate subscript(_ bundle: Bundle) -> (CUICatalog, retain: Bool)? {
            assertUnimplemented()
        }
        
        @objc func releaseImages() {
            assertUnimplemented()
        }
    }
    
    fileprivate struct VectorInfo {
        private var glyph: CUINamedVectorGlyph // 0x0
        private var flipsRightToLeft: Bool // 0x8
        private var layoutMetrics: Image.LayoutMetrics // 0x10
        private weak var catalog: CUICatalog? // 0x50
    }
}

extension NamedImage.Cache {
    fileprivate struct Data {
        // TODO
    }
}

class AnyArchivedViewDelegate {
}

struct CatalogKey {
    // TODO
}

extension Image {
    package enum Location : Equatable {
        case bundle(Bundle)
        case system // 0x0
        case privateSystem // 0x1
        
        package static func == (lhs: Image.Location, rhs: Image.Location) -> Bool {
            assertUnimplemented()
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
        
        func fillVariant(_: SymbolVariants, name: String) -> String? {
            assertUnimplemented()
        }
        
        fileprivate func aliasedName(_: String) -> String {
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
        assertUnimplemented()
    }
}
