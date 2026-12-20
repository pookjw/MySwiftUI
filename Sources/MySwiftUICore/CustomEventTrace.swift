package import AttributeGraph

@_spi(Internal) public struct CustomEventTrace {
    nonisolated(unsafe) static var recorder: Recorder? = nil
    
    package static func instantiateBegin(_ subgraph: Subgraph) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.instantiateBegin.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: subgraph)
    }
    
    package static func instantiateEnd(_ subgraph: Subgraph) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.instantiateEnd.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: subgraph)
    }
    
    package static func uninstantiateBegin(_ subgraph: Subgraph) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.uninstantiateBegin.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: subgraph)
    }
    
    package static func uninstantiateEnd(_ subgraph: Subgraph) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.uninstantiateEnd.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: subgraph)
    }
    
    package static func register(graph: Graph) {
        assertUnimplemented()
    }
    
    package static var isEnabled: Bool {
        return unsafe recorder != nil
    }
    
    package static func setEnabledCategory(_ category: CustomEventCategory, enabled: Bool) {
        unsafe enabledCategories[Int(category.rawValue)] = enabled
    }
    
    package static func trace<T>(_ cateogry: CustomEventCategory, _: Int8, value: T) {
        assertUnimplemented()
    }
    
    package static func getNextTraceID(id: inout UInt32) -> UInt32 {
        assertUnimplemented()
    }
    
    package static func observableFireWithTransaction(transaction: UInt32, key: AnyKeyPath?, attribute: AnyAttribute) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.observable.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.observable.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.ObservableEventType.firedWithTransaction.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (transaction, key, attribute))
    }
    
    package static func transactionBegin(_ transaction: UInt32) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.begin.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: transaction)
    }
    
    package static func transactionEnd(_ transaction: UInt32) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.end.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: transaction)
    }
    
    package static func transactionAppend(to transaction: UInt32) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.append.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: transaction)
    }
    
    package static func transactionEnqueue(_ transaction: UInt32) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.enqueue.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: transaction)
    }
    
    package static func transactionContinueAsNewTransaction(_ transaction: UInt32) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.continueAsNewTransaction.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: transaction)
    }
    
    package static func transactionContinueAsContinuation(_ graphHost: GraphHost) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.transaction.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.transaction.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.TransactionEventType.continueAsContinuation.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: graphHost)
    }
    
    package static func enqueueAction(_ actionID: UInt32, _ reason: CustomEventTrace.ActionEventType.Reason?) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.action.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.action.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.ActionEventType.enqueue.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (actionID, reason?.rawValue))
    }
    
    package static func startAction(_ actionID: UInt32, _ reason: CustomEventTrace.ActionEventType.Reason?) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.action.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.action.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.ActionEventType.start.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (actionID, reason?.rawValue))
    }
    
    package static func finishAction(_ actionID: UInt32, _ reason: CustomEventTrace.ActionEventType.Reason?) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.action.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.action.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.ActionEventType.finish.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (actionID, reason?.rawValue))
    }
    
    package static func additionalInfo(_: UInt32, info: AnyAttribute?) {
        assertUnimplemented()
    }
    
    package static func setNeedsUpdate(values: ViewGraphRootValues, graph: Graph) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.graph.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.graph.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.GraphEventType.setNeedsUpdate.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (values, graph))
    }
    
    package static func animationBegin(attribute: AnyAttribute?, propertyType: Any.Type, function: Animation.Function) {
        var d0: Double = .nan
        var d1: Double = .nan
        var d2: Double = 1.0
        var d3: Double = .nan
        CustomEventTrace.extractFunctionData(function, &d0, &d1, &d2, &d3)
        
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationBegin.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (attribute, propertyType, d0, d1, d2, d3))
    }
    
    package static func animationEnd(_ attribute: AnyAttribute?) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationEnd.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: attribute)
    }
    
    package static func animationAttrUpdate(_ attribute: AnyAttribute?) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationAttrUpdate.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: attribute)
    }
    
    package static func animationScheduleTick(attribute: AnyAttribute?, time: Time) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationScheduleTick.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (attribute, time.seconds))
    }
    
    package static func animationTick(onMain: Bool, time: Time) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationTick.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (onMain, time.seconds))
    }
    
    package static func animationRetarget(attribute: AnyAttribute?, propertyType: Any.Type, function: Animation.Function) {
        var d0: Double = .nan
        var d1: Double = .nan
        var d2: Double = 1.0
        var d3: Double = .nan
        CustomEventTrace.extractFunctionData(function, &d0, &d1, &d2, &d3)
        
        guard
            unsafe enabledCategories[Int(CustomEventCategory.animation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.animation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.AnimationEventType.animationRetarget.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (attribute, propertyType, d0, d1, d2, d3))
    }
    
    package static func recordGraphHostRoot(_ graph: Graph?, _ globalGraph: Subgraph, newRoot: Subgraph, _ host: GraphHost) {
        let hostKind = host.hostKind().rawValue
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.assign.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (hostKind, graph, globalGraph, newRoot))
    }
    
    package static func recordNamedProperty<T>(_ values: ViewGraphRootValues, _ attribute: Attribute<T>) {
        guard
            unsafe enabledCategories[Int(CustomEventCategory.instantiation.rawValue)],
            let recorder = unsafe recorder
        else {
            return
        }
        
        let cefOp = unsafe recorder.cefOp
        unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.instantiation.rawValue
        unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.InstantiationEventType.recordNamedProperty.rawValue
        unsafe recorder.graph.addTraceEvent(cefOp, value: (values, attribute))
    }
    
    package static func instantiate<T>(root: Subgraph, closure: () -> T) -> T {
        CustomEventTrace.instantiateBegin(root)
        defer {
            CustomEventTrace.instantiateEnd(root)
        }
        let result = closure()
        return result
    }
    
    package static func uninstantiate<T>(root: Subgraph, closure: () -> T) -> T {
        CustomEventTrace.uninstantiateBegin(root)
        defer {
            CustomEventTrace.uninstantiateEnd(root)
        }
        let result = closure()
        return result
    }
    
    package static func dynamicBodyUpdate(buffer: _DynamicPropertyBuffer, hasValue: Bool, bodyChanged: Bool) {
        /*
         buffer -> x19
         hasValue -> w23
         bodyChanged -> w20
         */
        guard
            unsafe enabledCategories[Int(CustomEventCategory.dynamicProperties.rawValue)]
        else {
            return
        }
        
        withUnsafeTemporaryAllocation(of: Int.self, capacity: buffer.count) { pointer in
            var count = 0
            buffer.applyChanged { fieldOffset in
                unsafe pointer.baseAddress!.advanced(by: count).initialize(to: fieldOffset)
                count += 1
            }
            
            guard
                unsafe enabledCategories[Int(CustomEventCategory.dynamicProperties.rawValue)],
                let recorder = unsafe recorder
            else {
                return
            }
            
            let properties = unsafe UnsafeMutableBufferPointer(start: pointer.baseAddress, count: count)
            let cefOp = unsafe recorder.cefOp
            unsafe cefOp.advanced(by: 4).pointee = CustomEventCategory.dynamicProperties.rawValue
            unsafe cefOp.advanced(by: 5).pointee = CustomEventTrace.DynamicPropertyEventType.propertiesUpdated.rawValue
            unsafe recorder.graph.addTraceEvent(cefOp, value: (properties, hasValue: hasValue, bodyChanged: bodyChanged))
        }
    }
    
    nonisolated(unsafe) fileprivate static var enabledCategories: [Bool] = Array(repeating: false, count: 256)
    
    fileprivate static func extractFunctionData(
        _ function: Animation.Function,
        _ a: inout Double,
        _ b: inout Double,
        _ c: inout Double,
        _ d: inout Double
    ) {
        switch function {
        case .linear(let duration):
            a = duration
        case .circularEaseIn(let duration):
            a = duration
        case .circularEaseOut(let duration):
            a = duration
        case .circularEaseInOut(let duration):
            a = duration
        case .bezier(let duration, _, _):
            a = duration
        case .spring(let duration, _, _, _, _):
            a = duration
        case .customFunction(_):
            // <+212>
            break
        case .delay(let delay, let function):
            // <+52>
            if b.isNaN {
                b = delay / c
            }
            CustomEventTrace.extractFunctionData(function, &a, &b, &c, &d)
        case .speed(let speed, let function):
            // <+128>
            c = speed * c
            CustomEventTrace.extractFunctionData(function, &a, &b, &c, &d)
        case .repeat(let count, _, let function):
            // <+164>
            d = count * d
            CustomEventTrace.extractFunctionData(function, &a, &b, &c, &d)
        }
    }
}

extension CustomEventTrace {
    @unsafe final class Recorder {
        private(set) var graph: Graph
        private(set) var cefOp: UnsafeMutablePointer<Int8>
        
        init(graph: Graph) {
            // inlined
            assertUnimplemented()
        }
        
        deinit {
            assertUnimplemented()
        }
        
    }
}

package enum CustomEventCategory : Int8, Hashable {
    case unknown = 0
    case observable = 0x4f
    case transaction = 0x54
    case action = 0x41
    case graph = 0x47
    case animation = 0x42
    case instantiation = 0x43
    case dynamicProperties = 0x44
}

extension CustomEventTrace {
    package enum ObservableEventType : Int8, Hashable {
        case firedWithTransaction = 0x46
    }
}

extension CustomEventTrace {
    package enum TransactionEventType : Int8, Hashable {
        case begin = 0x42
        case end = 0x45
        case append = 0x41
        case enqueue = 0x51
        case continueAsNewTransaction = 0x4e
        case continueAsContinuation = 0x43
    }
}

extension CustomEventTrace {
    package enum ActionEventType : Int8, Hashable {
        case enqueue = 0x45
        case start = 0x53
        case finish = 0x46
        case gestureMetadata = 0x47
    }
}

extension CustomEventTrace.ActionEventType {
    package enum Reason : UInt32, Hashable {
        case onAppear = 0x41
        case onChange = 0x43
        case onDisappear = 0x44
        case gesture = 0x47
        case didReleaseButton = 0x52
        case animationLogicallyCompleted = 0x53
        case animationRemoved = 0x54
        case hoverChanged = 0x55
        case scrollChanged = 0x56
        case scrollPrefetch = 0x57
        case signalPrefetch = 0x58
        case navSelectionUpdate = 0x59
        case splitSidebarVisibilityChanged = 0x5a
        case preferenceChange = 0x5b
        case onFocusChanged = 0x5c
        case navStackPush = 0x5d
        case navStackPop = 0x5e
    }
}

extension CustomEventTrace {
    package enum AnimationEventType : Int8, Hashable {
        case animationBegin = 0x1
        case animationEnd = 0x2
        case animationAttrUpdate = 0x3
        case animationScheduleTick = 0x4
        case animationTick = 0x5
        case animationRetarget = 0x6
    }
}

extension CustomEventTrace {
    @_spi(Internal) public enum InstantiationEventType : Int8, Hashable {
        case assign = 0x41
        case instantiateBegin = 0x42
        case instantiateEnd = 0x43
        case uninstantiateBegin = 0x44
        case uninstantiateEnd = 0x45
        case recordNamedProperty = 0x46
    }
}

extension CustomEventTrace.InstantiationEventType {
    @_spi(Internal) public enum Kind : Int8, Hashable {
        case graph = 0x0
        case app = 0x1
        case view = 0x2
        case gesture = 0x3
        case widget = 0x4
    }
}

extension CustomEventTrace {
    package enum GraphEventType : Int8, Hashable {
        case setNeedsUpdate = 0x4e
    }
}

extension CustomEventTrace {
    package enum DynamicPropertyEventType : Int8, Hashable {
        case propertiesUpdated = 0x41
    }
}
