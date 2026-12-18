// 96A6D9E0D6EA43C386EBC45EDA3A548B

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
        assertUnimplemented()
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
        
        static func == (lhs: Image.NamedImageProvider, rhs: Image.NamedImageProvider) -> Bool {
            assertUnimplemented()
        }
        
        func resolve(in context: ImageResolutionContext) -> Image.Resolved {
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

protocol ImageProvider : Equatable {
    func resolve(in context: ImageResolutionContext) -> Image.Resolved
    func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved?
}

enum AccessibilityImageLabel {
    case text(Text)
    case systemSymbol(String)
}

extension AccessibilityImageLabel {
    fileprivate final class SystemSymbolTextStorage {
        private var symbolName: String
        
        init() {
            assertUnimplemented()
        }
    }
}
