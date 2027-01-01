// 47E85C485E11398B3F3140DCB9554BB7
public import UIKit
public import MySwiftUICore
private import _UIKitPrivate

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
    fileprivate func _resolve(in: ImageResolutionContext) -> Image.Resolved {
        assertUnimplemented()
    }
}
