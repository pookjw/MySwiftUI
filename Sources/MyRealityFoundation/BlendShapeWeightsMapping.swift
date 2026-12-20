@available(macOS 15.0, iOS 18.0, macCatalyst 18.0, visionOS 2.0, tvOS 26.0, *)
public class BlendShapeWeightsMapping : Resource {
    nonisolated(unsafe) let coreAsset: OpaquePointer
    
    deinit {
        assertUnimplemented()
    }
    
    init(_ coreAsset: OpaquePointer) {
        assertUnimplemented()
    }
    
    public init(meshResource: MeshResource) {
        assertUnimplemented()
    }
    
    public init(blendShapeName: String, weightNames: [String]) {
        assertUnimplemented()
    }
    
    public var __coreAsset: __AssetRef {
        get {
            assertUnimplemented()
        }
    }
    }
