package import CoreGraphics
package import CoreSVG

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
}

class VectorImageContents {
    // TODO
}
