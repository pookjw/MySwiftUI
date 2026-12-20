// 86198BE84992F869797CA0AA59ABF833
@_spi(Internal) internal import MySwiftUICore
private import RealityKit
internal import _UIKitPrivate
private import MRUIKit
private import CoreRE
private import _RealityFoundationPrivate

@MainActor
class UIKitFeedbackGeneratorBridge<Content : View> {
    weak var host: _UIHostingView<Content>? = nil {
        didSet {
            /*
             self -> x20
             oldValue -> x0 -> x19
             */
            guard self.host !== oldValue else {
                return
            }
            
            if let oldValue {
                oldValue._request(.none, withReason: .audioFeedback)
            }
            
            // <+88>
            if let host {
                host._request(.tracked, withReason: .audioFeedback)
            }
            
            if
                let layer = self.host?.layer,
                let component = RECALayerGetCALayerClientComponent(layer)
            {
                let reEntity = component.entity
                let entity = unsafe RealityKit::Entity.fromCore(
                    unsafeBitCast(reEntity, to: OpaquePointer.self),
                    ignoringEntityInfo: false
                )
                
                self.hostingEntity = entity
            } else {
                self.hostingEntity = nil
            }
        }
    }
    
    fileprivate var hostingEntity: RealityKit::Entity? = nil
    fileprivate var activeEntities: [ViewIdentity: AudioFeedbackEntity] = [:]
    fileprivate var processedFeedbackSeeds: Set<FeedbackRequest.Seed> = []
    fileprivate var feedbackSeed = VersionSeed.empty
    
    func addPreferences(to viewGraph: ViewGraph) {
        viewGraph.addPreference(FeedbackRequest.PreferenceKey.self)
    }
    
    @MainActor final func preferencesDidChange(_ preferenceValues: PreferenceValues) {
        // x23 / x19 + 0x10
        let pref = preferenceValues[FeedbackRequest.PreferenceKey.self]
        
        guard !feedbackSeed.matches(pref.seed) else {
            return
        }
        
        // x23 / x19 + 0x28
        guard let host else {
            return
        }
        
        self.feedbackSeed = pref.seed
        
        // x19 + 0x30~0x48 (pointsPerMeter, 0, 0, 0)
        let pointsPerMeter = host.traitCollection._pointsPerMeter()
        
        for (identity, value) in pref.value {
            guard !value.1.isEmpty else {
                continue
            }
            
            do {
                // value.0 = d13, d8, d15
                let logPrefix = "\(identity): "
                let entity = self.entity(for: identity, logPrefix: logPrefix)
                // <+1432>
                let b1 = host.bounds
                let d14 = b1.origin.x + b1.width * 0.5
                let d9 = value.0.x - d14
                let d10 = host.bounds.maxY
                let b2 = host.bounds
                
                let d1 = d10 - (b2.origin.y + b2.height * 0.5) - value.0.y
                let d0 = d9
                
                entity.position = SIMD3<Float>(
                    Float(d0),
                    Float(d1),
                    Float(value.0.z)
                ) / Float(pointsPerMeter)
                Log.log("\(logPrefix)Positioning entity \(entity.id) at \(entity.position)")
                
                let requests = value.1.filter { !processedFeedbackSeeds.contains($0.seed) }
                for request in requests {
                    Log.log("\(logPrefix)Starting playback of `\(request.feedbackType)`")
                    processedFeedbackSeeds.insert(request.seed)
                    
                    guard let name = _MRUICadenzaNameForFeedback(request.feedbackType.mruiFeedbackType) else {
                        continue
                    }
                    
                    let feedback = _UIFeedback(dictionaryRepresentation: ["name": name, "type": "custom"])
                    let entityRef = entity.__coreEntity.__as(CoreRE::Entity.self)
                    
                    if let feedback {
                        feedback.entityRef = entityRef
                        feedback.play()
                    }
                }
            }
        }
    }
    
    fileprivate func entity(for: ViewIdentity, logPrefix: String) -> AudioFeedbackEntity {
        assertUnimplemented()
    }
}

extension _UIViewSeparatedStateRequestReason {
    static let audioFeedback = _UIViewSeparatedStateRequestReason(rawValue: "SwiftUI.AudioFeedback")
}
