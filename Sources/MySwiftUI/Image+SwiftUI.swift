public import UIKit
public import MySwiftUICore

@available(iOS 13.0, tvOS 13.0, watchOS 6.0, *)
@available(macOS, unavailable)
extension Image {
    public init(uiImage: UIImage) {
        self.init(uiImage)
    }
}

extension UIImage : ImageProvider {
    package func resolve(in context: ImageResolutionContext) -> Image.Resolved {
        assertUnimplemented()
    }
    
    package func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
        assertUnimplemented()
    }
}
