internal import simd

struct MeshSkeleton {
    private var name: String
    private var inverseBindPoses: [simd_float4x4]
    private var jointPaths: [String]
    
    init(name: String, inverseBindPoses: [simd_float4x4], jointPaths: [String]) {
        assertUnimplemented()
    }
}
