internal import Foundation

final class MeshDefinition {
    // TODO
    
    init(attributes: [MeshAttributeDescriptor], vertexCount: Int, indexCount: Int) {
        assertUnimplemented()
    }
    
    init(attributes: [MeshAttributeDescriptor], vertexCount: Int, indexCount: Int, customNames: [Int : String]) {
        assertUnimplemented()
    }
    
    func setSkeletonName(_ name: String) {
        assertUnimplemented()
    }
    
    func setBoundingBox(_ boundingBox: BoundingBox) {
        assertUnimplemented()
    }
    
    func setDoubleSided(_ doubleSided: Bool) {
        assertUnimplemented()
    }
    
    func setIndices(_ indices: [UInt16]) {
        assertUnimplemented()
    }
    
    func setIndices(_ indices: [UInt32]) {
        assertUnimplemented()
    }
    
    func setIndices(_ data: Data) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, positions: [SIMD3<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, normals: [SIMD3<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, tangents: [SIMD3<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, bitangents: [SIMD3<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, colors: [SIMD3<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, colors: [SIMD4<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, uvs: [SIMD2<Float>]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, custom: [SIMD2<Float>], name: String) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, custom: [SIMD3<Float>], name: String) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, custom: [SIMD4<Float>], name: String) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, data: Data) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, name: String, data: Data) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, blendShapeOffsets: [SIMD3<Float>], name: String) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, jointInfluences: [MeshJointInfluence]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, skinJointIndices: [Int32], skinWeights: [Float]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, skinInfluenceEndIndices: [Int32]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, accumulatedVertexValence: [UInt32]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, vertexAdjacencies: [UInt32]) {
        assertUnimplemented()
    }
    
    func setAttribute(_ attribute: MeshAttributeDescriptor, influencesPerVert: Int, vertCount: Int) {
        assertUnimplemented()
    }
}
