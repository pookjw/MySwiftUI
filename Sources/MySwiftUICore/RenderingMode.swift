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
            assertUnimplemented()
        }
        
        func resolveNamedImage(in context: ImageResolutionContext) -> Image.NamedResolved? {
            assertUnimplemented()
        }
    }
}
