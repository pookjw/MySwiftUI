public import Foundation
internal import CoreRE

@available(macOS 10.15, iOS 13.0, macCatalyst 13.0, tvOS 26.0, *)
@preconcurrency @MainActor public class AnimationResource : Resource {
    deinit {
        assertUnimplemented()
    }
    
    private let coreAsset: OpaquePointer
    
    init(_ coreAsset: OpaquePointer, name: String?) {
        assertUnimplemented()
    }
    
    static nonisolated(unsafe) var codableActionTypeMap: [String : (action: any (EntityAction & Codable).Type, parameter: any Codable.Type)] = [:]
    static nonisolated(unsafe) var actionSubscriptions: [ObjectIdentifier : [ActionEventType : CoreRE::SubscriptionHandle]] = [:]
    static nonisolated(unsafe) var actionTypeMap: [String : any EntityAction.Type] = [:]
    static nonisolated(unsafe) var actionHandlerCreators: [ObjectIdentifier : (AnimationPlaybackController, ActionEventData, Bool, Double, Double, __Engine, UnsafeRawPointer, MyRealityFoundation::Entity?) -> (any ActionHandlerProtocol)?] = unsafe [:]
    static nonisolated(unsafe) var actionHandlers: [UnsafeRawPointer : any ActionHandlerProtocol] = unsafe [:]
    
    @MainActor @preconcurrency public var __coreAsset: __AssetRef {
        get {
            assertUnimplemented()
        }
    }
    
    @MainActor @preconcurrency final public let name: String? = {
        assertUnimplemented()
    }()
    }

@available(macOS 10.15, iOS 13.0, macCatalyst 13.0, tvOS 26.0, *)
extension AnimationResource {
    @MainActor @preconcurrency public func `repeat`(duration: TimeInterval = .infinity) -> AnimationResource {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public func `repeat`(count: Int) -> AnimationResource {
        assertUnimplemented()
    }
}

@available(macOS 12.0, iOS 15.0, macCatalyst 15.0, tvOS 26.0, *)
extension AnimationResource {
    @MainActor @preconcurrency public static func group(with resources: [AnimationResource]) throws -> AnimationResource {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public static func sequence(with resources: [AnimationResource]) throws -> AnimationResource {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public static func generate(with definition: any AnimationDefinition) throws -> AnimationResource {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public func store(in: Entity) {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public var definition: any AnimationDefinition {
        get {
            assertUnimplemented()
        }
    }
}

@available(macOS 15.0, iOS 18.0, macCatalyst 18.0, visionOS 2.0, tvOS 26.0, *)
extension AnimationResource {
    @MainActor @preconcurrency public static func makeActionAnimation<T>(for action: T, duration: TimeInterval = 1.0, name: String = "", bindTarget: BindTarget? = nil, blendLayer: Int32 = 0, repeatMode: AnimationRepeatMode = .none, fillMode: AnimationFillMode = [], trimStart: TimeInterval? = nil, trimEnd: TimeInterval? = nil, trimDuration: TimeInterval? = nil, offset: TimeInterval = 0, delay: TimeInterval = 0, speed: Float = 1.0) throws -> AnimationResource where T : EntityAction {
        assertUnimplemented()
    }
}

extension AnimationResource {
    func timelineAsset() -> OpaquePointer? {
        assertUnimplemented()
    }
}

extension AnimationResource : RequestLoadable {
    nonisolated var networkSendBlockingCategory: NetworkSendBlockingCategory {
        assertUnimplemented()
    }
    
    nonisolated func addToLoadRequest(_ request: __AssetLoadRequest) {
        assertUnimplemented()
    }
}
