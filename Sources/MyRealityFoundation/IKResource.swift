@available(visionOS 2.0, iOS 18.0, macCatalyst 18.0, macOS 15.0, tvOS 26.0, *)
public class IKResource : Resource {
    deinit {
        assertUnimplemented()
    }
    
    public var __coreAsset: __AssetRef {
        get {
            assertUnimplemented()
        }
    }
    
    public var solverDefinitions: [IKSolverDefinition] {
        get {
            assertUnimplemented()
        }
    }
    
    convenience public init(rig: IKRig) throws {
        assertUnimplemented()
    }
}
