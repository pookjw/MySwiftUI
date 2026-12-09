// 89A8FDC4A276F1EFD5AD996B93AE9C24
internal import Foundation

final class MeshAttributeDescriptor {
    // TODO
    
    static var positionFloat3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var positionHalf3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var normalFloat3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var normalShort3Normalized: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var tangentFloat3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var tangentShort3Normalized: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var bitangentFloat3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var bitangentShort3Normalized: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var colorFloat3: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var colorFloat4: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var colorUChar3Normalized: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var colorUChar4Normalized: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var uv0Float2: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var blendShapeOffset: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var skinInfluences: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var skinInfluenceEndIndices: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var vertexAdjacencies: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    static var accumulatedVertexValence: MeshAttributeDescriptor {
        assertUnimplemented()
    }
    
    func makeData(positions: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(normals: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(tangents: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(bitangents: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(colors: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(colors: [SIMD4<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(uvs: [SIMD2<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(custom: [SIMD2<Float>], name: String) -> Data {
        assertUnimplemented()
    }
    
    func makeData(custom: [SIMD3<Float>], name: String) -> Data {
        assertUnimplemented()
    }
    
    func makeData(custom: [SIMD4<Float>], name: String) -> Data {
        assertUnimplemented()
    }
    
    func makeData(blendShapeOffsets: [SIMD3<Float>]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(jointIndices: [Int32], weights: [Float]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(jointInfluences: [MeshJointInfluence]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(vertexAdjacencies: [UInt32]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(skinInfluenceEndIndices: [Int32]) -> Data {
        assertUnimplemented()
    }
    
    func makeData(accumulatedVertexValence: [UInt32]) -> Data {
        assertUnimplemented()
    }
}
