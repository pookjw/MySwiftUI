package import CoreGraphics
package import CoreSVG
internal import CoreUI

package struct VectorImageLayer : Equatable {
    package static func == (lhs: VectorImageLayer, rhs: VectorImageLayer) -> Bool {
        assertUnimplemented()
    }
    
    private var contents: VectorImageContents
    private var location: Image.Location?
    private var name: String?
    
    package init(pdfPage: CGPDFPage, size: CGSize) {
        assertUnimplemented()
    }
    
    package init(svgDocument: CGSVGDocument, size: CGSize) {
        assertUnimplemented()
    }
    
    init?(image: CUINamedVectorImage, location: Image.Location, size: CGSize) {
        assertUnimplemented()
    }
}

class VectorImageContents {
    // TODO
}
