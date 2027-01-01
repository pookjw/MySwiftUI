// 6CBDCABF463BFE9CC4C20C83C3F5C7C1

extension Image {
    public func renderingMode(_ renderingMode: Image.TemplateRenderingMode?) -> Image {
        return Image(Image.RenderingModeProvider(base: self, renderingMode: renderingMode))
    }
    
    fileprivate struct RenderingModeProvider : ImageProvider {
        private(set) var base: Image
        private(set) var renderingMode: Image.TemplateRenderingMode?
        
        static func == (lhs: Image.RenderingModeProvider, rhs: Image.RenderingModeProvider) -> Bool {
            assertUnimplemented()
        }
        
        func resolve(in context: ImageResolutionContext) -> Image.Resolved {
            var context = context
            
            if !context.environment.imageIsTemplate(renderingMode: self.renderingMode) && (context.symbolRenderingMode == nil) {
                context.symbolRenderingMode = .multicolor
            }
            
            var resolved = self.base.provider.resolve(in: context)
            
            if case .vectorGlyph(_) = resolved.image.contents {
                return resolved
            }
            
            let isTemplate = context.environment.imageIsTemplate(renderingMode: self.renderingMode)
            
            if isTemplate {
                resolved.image.maskColor = .white
            } else {
                resolved.image.maskColor = nil
            }
            
            return resolved
        }
        
        func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
            assertUnimplemented()
        }
    }
}
