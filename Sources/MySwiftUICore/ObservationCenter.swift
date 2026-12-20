// 7DF024579E4FC31D4E92A33BBA0366D6
private import Observation
@_spi(SwiftUI) internal import _ObservationPrivate
internal import AttributeGraph
private import _DarwinFoundation3.pthread
private import _DarwinPrivate

package final class ObservationCenter : @unchecked Sendable {
    static var current: ObservationCenter {
        return _current.value
    }
    
    fileprivate static let _current = ThreadSpecific(ObservationCenter())
    
    fileprivate var latestTriggers: [AnyKeyPath] = [] // 0x10
    private var latestAccessLists: [ObservationTracking._AccessList] = [] // 0x18
    fileprivate var invalidations: [AnyWeakAttribute: (mutation: ObservationGraphMutation, accessList: ObservationTracking._AccessList)] = [:] // 0x20
    
    private init() {
    }
    
    func _withObservationStashed<T>(do block: () throws -> T) rethrows -> (value: T, accessOccurred: Bool) {
        /*
         x29 = sp + 0x140
         self = sp + 0x70
         do = sp + 0x88
         T = x25
         */
        var accessList: ObservationTracking._AccessList?
        let result = try withUnsafeMutablePointer(to: &accessList) { pointer in
            let key: pthread_key_t = 106 // tls_key::observation_transaction
            let old = unsafe pthread_getspecific(key)
            unsafe _pthread_setspecific_static(key, pointer)
            
            defer {
                unsafe _pthread_setspecific_static(key, old)
            }
            return try block()
        }
        
        if let accessList {
            latestAccessLists.append(accessList)
            return (result, true)
        } else {
            return (result, false)
        }
    }
    
    func _withObservation<T>(do block: () throws -> T) rethrows -> (value: T, accessList: ObservationTracking._AccessList?) {
        var accessList: ObservationTracking._AccessList?
        let result = try withUnsafeMutablePointer(to: &accessList) { pointer in
            let key: pthread_key_t = 106 // tls_key::observation_transaction
            let old = unsafe pthread_getspecific(key)
            unsafe _pthread_setspecific_static(key, pointer)
            
            defer {
                unsafe _pthread_setspecific_static(key, old)
            }
            return try block()
        }
        
        if let accessList {
            return (result, accessList)
        } else {
            return (result, nil)
        }
    }
    
    func _withObservation<T, U>(attribute: Attribute<U>, do block: () throws -> T) rethrows -> T {
        let previousAccessLists = latestAccessLists
        latestAccessLists = []
        
        var accessList: ObservationTracking._AccessList?
        let result: T
        do {
            result = try withUnsafeMutablePointer(to: &accessList) { pointer in
                let key: pthread_key_t = 106 // tls_key::observation_transaction
                let old = unsafe pthread_getspecific(key)
                unsafe _pthread_setspecific_static(key, pointer)
                
                defer {
                    unsafe _pthread_setspecific_static(key, old)
                }
                return try block()
            }
        } catch {
            latestAccessLists = previousAccessLists
            throw error
        }
        
        if let accessList {
            latestAccessLists.append(accessList)
        }
        
        // <+1076>
        invalidate(attribute, onChangeIn: latestAccessLists)
        latestAccessLists = previousAccessLists
        
        return result
    }
    
    func invalidate<T>(_ attribute: Attribute<T>, onChangeIn accessLists: [ObservationTracking._AccessList]) {
        for accessList in accessLists {
            invalidate(attribute, onChangeIn: accessList)
        }
    }
    
    fileprivate func invalidate<T>(_ attribute: Attribute<T>, onChangeIn accessList: ObservationTracking._AccessList) {
        /*
         self = sp + 0xf0
         onChangeIn = sp + 0x108
         attribute = x20
         */
        // <+408>
        // sp + 0xe0
        guard let subgraph = attribute.identifier.subgraph2 else {
            return
        }
        
        // sp + 0x150
        let currentHost = WeakUncheckedSendable(GraphHost.currentHost)
        // x28
        let weakAttribute = WeakAttribute(attribute)
        // x21
        var accessList = accessList
        
        if let (existingMutation, existingAccessList) = invalidations.removeValue(forKey: weakAttribute.base) {
            // <+632>
            accessList.merge(existingAccessList)
            existingMutation.cancel()
        }
        
        // <+768>
        let tracking = ObservationTracking(accessList)
        let observerID = Subgraph.addObserver(subgraph) { [weak self] in
            // $s7SwiftUI17ObservationCenterC10invalidate33_7DF024579E4FC31D4E92A33BBA0366D6LL_10onChangeIny14AttributeGraph0Q0VyxG_0C00C8TrackingV11_AccessListVtlFyycfU_TA
            guard let self else {
                return
            }
            
            // <+200>
            // self -> x24
            if let removedValue = self.invalidations.removeValue(forKey: weakAttribute.base) {
                // <+320>
                removedValue.mutation.cancel()
            }
        }
        
        let mutation = ObservationGraphMutation(
            observationCenter: self,
            invalidatingMutation: InvalidatingGraphMutation(attribute: weakAttribute.base),
            observationTracking: [tracking],
            subgraphObservers: [(subgraph, observerID)]
        )
        invalidations[weakAttribute.base] = (mutation, accessList)
        
        // <+1308>
        ObservationTracking._installTracking(
            tracking,
            willSet: { [subgraph = UncheckedSendable(subgraph)] tracking in
                // $s7SwiftUI17ObservationCenterC10invalidate33_7DF024579E4FC31D4E92A33BBA0366D6LL_10onChangeIny14AttributeGraph0Q0VyxG_0C00C8TrackingV11_AccessListVtlFyAMYbcfU0_TA
                guard subgraph.value.isValid else {
                    return
                }
                
                Update.ensure {
                    // $s7SwiftUI17ObservationCenterC10invalidate33_7DF024579E4FC31D4E92A33BBA0366D6LL_10onChangeIny14AttributeGraph0Q0VyxG_0C00C8TrackingV11_AccessListVtlFyAMYbcfU0_yyXEfU_
                    guard
                        let attribute = weakAttribute.attribute,
                        let graphHost = currentHost.value
                    else {
                        mutation.cancel()
                        return
                    }
                    
                    let transaction = graphHost.asyncTransaction(
                        .current,
                        id: Transaction.id,
                        mutation: mutation,
                        style: (pthread_main_np() != 1) ? .deferred : .immediate,
                        mayDeferUpdate: true
                    )
                    
                    CustomEventTrace.observableFireWithTransaction(
                        transaction: transaction,
                        key: tracking.changed,
                        attribute: attribute.identifier
                    )
                }
            },
            didSet: nil
        )
    }
}

struct ObservationGraphMutation : GraphMutation, @unchecked Sendable {
    private let observationCenter: ObservationCenter
    private var invalidatingMutation: InvalidatingGraphMutation
    private var observationTracking: [ObservationTracking]
    private var subgraphObservers: [(Subgraph, Int)]
    
    fileprivate init(observationCenter: ObservationCenter, invalidatingMutation: InvalidatingGraphMutation, observationTracking: [ObservationTracking], subgraphObservers: [(Subgraph, Int)]) {
        self.observationCenter = observationCenter
        self.invalidatingMutation = invalidatingMutation
        self.observationTracking = observationTracking
        self.subgraphObservers = subgraphObservers
    }
    
    func apply() {
        /*
         observationCenter = x21
         invalidatingMutation = x22
         observationTracking = x25
         subgraphObservers = x20
         */
        for (subgraph, observerID) in subgraphObservers {
            subgraph.removeObserver(observerID)
        }
        
        // <+212>
        observationCenter.latestTriggers.removeAll(keepingCapacity: true)
        
        // <+344>
        for tracking in observationTracking {
            if let changed = tracking.changed {
                observationCenter.latestTriggers.append(changed)
            }
            tracking.cancel()
        }
        
        // <+572>
        observationCenter.invalidations.removeValue(forKey: invalidatingMutation.attribute)
        
        if let attribute = invalidatingMutation.attribute.attribute {
            attribute.invalidate()
        }
    }
    
    func combine<T : GraphMutation>(with other: T) -> Bool {
        assertUnimplemented()
    }
    
    func cancel() {
        for tracking in observationTracking {
            tracking.cancel()
        }
        
        for observer in subgraphObservers {
            observer.0.removeObserver(observer.1)
        }
    }
}

fileprivate struct ObservationEntry {
    private let context: AnyObject
    private var properties: Set<AnyKeyPath>
    
    init(_ context: AnyObject, properties: Set<AnyKeyPath> = []) {
        self.context = context
        self.properties = properties
    }
    
    func union(_ entry: ObservationEntry) -> ObservationEntry {
        ObservationEntry(context, properties: properties.union(entry.properties))
    }
}

extension ObservationTracking._AccessList {
    fileprivate mutating func merge(_ other: ObservationTracking._AccessList) {
        withUnsafeMutablePointer(to: &self) { selfPointer in
            withUnsafePointer(to: other) { otherPointer in
                let selfEntries = unsafe UnsafeMutableRawPointer(selfPointer)
                    .assumingMemoryBound(to: [ObjectIdentifier: ObservationEntry].self)
                let otherEntries = unsafe UnsafeRawPointer(otherPointer)
                    .assumingMemoryBound(to: [ObjectIdentifier: ObservationEntry].self)
                
                unsafe selfEntries.pointee.merge(otherEntries.pointee) { $0.union($1) }
            }
        }
    }
}

extension Rule {
    func withObservation<T>(observationCenter: ObservationCenter = .current, do: () throws -> T) rethrows -> T {
        return try observationCenter._withObservation(
            attribute: self.attribute
        ) {
            return try `do`()
        }
    }
}

extension StatefulRule {
    package func withObservation<T>(observationCenter: ObservationCenter = .current, do: () throws -> T) rethrows -> T {
        return try observationCenter._withObservation(
            attribute: self.attribute
        ) {
            return try `do`()
        }
    }
}
