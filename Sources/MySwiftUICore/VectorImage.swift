struct VectorImageLayer : Equatable {
    static func == (lhs: VectorImageLayer, rhs: VectorImageLayer) -> Bool {
        assertUnimplemented()
    }
    
    private var contents: VectorImageContents
    private var location: Image.Location?
    private var name: String?
}

class VectorImageContents {
    // TODO
}
