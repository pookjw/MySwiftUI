// F9F204BD2F8DB167A76F17F3FB1B3335

package import AttributeGraph
private import notify
private import Synchronization
private import Darwin.POSIX.dlfcn
private import _DarwinFoundation3._stdlib
private import _MySwiftUICoreShims

nonisolated(unsafe) fileprivate var threadAssertionTrace = unsafe Trace(
    unknown_block_1: nil,
    unknown_block_2: nil,
    unknown_block_3: nil,
    willUpdateSubGraph: { _, _, _ in
        Update.assertIsLocked()
    },
    unknown_block_5: nil,
    didUpdateSubGraph: { _, _ in
        Update.assertIsLocked()
    },
    unknown_block_7: nil,
    didUpdateGraph: { _, _ in
        Update.assertIsLocked()
    },
    unknown_block_9: nil,
    willUpdateGraph: { _, _ in
        Update.assertIsLocked()
    },
    unknown_block_11: nil,
    block_12: { _, _, _ in
        Update.assertIsLocked()
        assertUnimplemented(message: "block name")
    },
    unknown_block_13: nil,
    unknown_block_14: nil,
    unknown_block_15: nil,
    unknown_block_16: nil,
    unknown_block_17: nil,
    didCreateGraph: { _, _ in
        Update.assertIsLocked()
    },
    didDestroyGraph: { _, _ in
        Update.assertIsLocked()
    },
    didSetNeedsUpdate: { _, _ in
        Update.assertIsLocked()
    },
    didCreateSubgraph: { _, _ in
        Update.assertIsLocked()
    },
    didInvalidate: { _, _ in
        Update.assertIsLocked()
    },
    unknown_block_23: nil,
    unknown_block_24: nil,
    didAddValue: { _, _ in
        Update.assertIsLocked()
    },
    unknown_block_26: nil,
    unknown_block_27: nil,
    unknown_block_28: nil,
    unknown_block_29: nil,
    unknown_block_30: nil,
    didSetValue: { _, _, _ in
        Update.assertIsLocked()
    },
    didInvalidateValue: { _, _ in
        Update.assertIsLocked()
    },
    didAddIndirect: { _, _ in
        Update.assertIsLocked()
    },
    didSetIndirectAttribute: { _, _, _ in
        Update.assertIsLocked()
    },
    didSetIndirect: { _, _, _ in
        Update.assertIsLocked()
    },
    unknown_block_36: nil,
    block_37: { _, _, _, _, _ in
        Update.assertIsLocked()
        assertUnimplemented(message: "block name")
    },
    unknown_block_38: nil,
    unknown_block_39: nil,
    unknown_block_40: nil,
    unknown_block_41: nil,
    unknown_block_42: nil
)

func handleTraceNotification(graph: Graph, token: Int32) {
    let state = unsafe withUnsafeTemporaryAllocation(of: UInt64.self, capacity: 1) { pointer in
        unsafe notify_get_state(token, pointer.baseAddress)
        return unsafe pointer.baseAddress.unsafelyUnwrapped.pointee
    }
    
    guard state == 1 else {
        return
    }
    
    guard let SwiftUITracingSupport = unsafe dlopen("/System/Library/PrivateFrameworks/SwiftUITracingSupport.framework/SwiftUITracingSupport", RTLD_LOCAL) else {
        return
    }
    
    guard unsafe (unsafe dlsym(SwiftUITracingSupport, "swiftUITraceRegister")) != nil else {
        return
    }
    
    Update.locked {
        assertUnimplemented()
    }
}

fileprivate let waitingForPreviewThunks: Bool = {
    guard let value = unsafe getenv("XCODE_RUNNING_FOR_PREVIEWS") else {
        return false
    }
    
    return unsafe atoi(value) != 0
}()

nonisolated(unsafe) fileprivate var blockedGraphHosts: [Unmanaged<GraphHost>] = unsafe []

@_spi(Internal) open class GraphHost : @unchecked Sendable {
    package func timeDidChange() {
        assertUnimplemented()
    }

    @safe nonisolated(unsafe) fileprivate static let sharedGraph: Graph = {
        let graph = Graph()
        let assertLocks = unsafe getenv("SWIFTUI_ASSERT_LOCKS")
        
        if unsafe assertLocks != nil {
            let integer = unsafe atoi(assertLocks)
            if integer != 0 {
                unsafe withUnsafePointer(to: &threadAssertionTrace) { pointer in
                    unsafe graph.setTrace(pointer)
                }
            }
        }
        
        let token: Int32 = withUnsafeTemporaryAllocation(of: Int32.self, capacity: 1) { outToken in
            unsafe notify_register_dispatch("com.apple.swiftuitrace.state", outToken.baseAddress, .main, { token in
                handleTraceNotification(graph: graph, token: token)
            })
            
            return unsafe outToken.baseAddress.unsafelyUnwrapped.pointee
        }
        
        handleTraceNotification(graph: graph, token: token)
        LayoutTrace.register(graph: graph)
        
        return graph
    }() 
    
    package static var isUpdating: Bool {
        return GraphHost.sharedGraph.counter(options: [.unknown0, .unknown1, .unknown2]) != 0
    }
    
    package static var currentHost: GraphHost {
        let graph: Graph?
        if let currentAttribute = AnyAttribute.current {
            // <+84>
            graph = currentAttribute.graph
        } else {
            if let subgraph = Subgraph.current {
                graph = subgraph.graph
            } else {
                graph = nil
            }
        }
        
        guard let graph else {
            fatalError("no current graph host")
        }
        
        return unsafe unsafeBitCast(graph.context!, to: GraphHost.self)
    }
    
    package final var globalSubgraph: Subgraph {
        return data.globalSubgraph
    }
    
    package final var rootSubgraph: Subgraph {
        return data.rootSubgraph
    }
    
    package final var graphInputs: _GraphInputs {
        return data.inputs
    }
    
    package var parentHost: GraphHost? {
        return nil
    }
    
    open var graphDelegate: (any GraphDelegate)? {
        return nil
    }
    
    package private(set) final var data: GraphHost.Data // 0x10
    private var constants: [ConstantKey: AnyAttribute] // 0x78
    package final private(set) var isInstantiated: Bool // 0x80
    package final var hostPreferenceValues: WeakAttribute<PreferenceValues> // 0x84
    private var lastHostPreferencesSeed: VersionSeed // 0x8c
    private var pendingTransactions: [AsyncTransaction] // 0x90
    private var inTransaction: Bool // 0x98
    private var continuations: [any GraphMutation] // 0xa0
    package private(set) final var mayDeferUpdate: Bool // 0xa8
    var removedState: GraphHost.RemovedState { // 0xa9
        didSet {
            self.updateRemovedState()
        }
    }
    
    final var isValid: Bool {
        return data.graph != nil
    }
    
    final var hasPendingTransactions: Bool {
        return !pendingTransactions.isEmpty
    }
    
    final var isUpdating: Bool {
        guard let graph = data.graph else {
            return false
        }
        
        return (graph.counter(options: [.unknown1, .unknown2]) != 0)
    }
    
    package init(data: GraphHost.Data) {
        self.data = data
        self.constants = [:]
        self.isInstantiated = false
        self.hostPreferenceValues = WeakAttribute()
        self.lastHostPreferencesSeed = VersionSeed(value: .max)
        self.pendingTransactions = []
        self.inTransaction = false
        self.continuations = []
        self.mayDeferUpdate = true
        self.removedState = GraphHost.RemovedState(rawValue: 0)
        
        CustomEventTrace.recordGraphHostRoot(data.graph, data.globalSubgraph, newRoot: data.rootSubgraph, self)
        
        self.data.graph!.onUpdate { [weak self] in
            guard let self else {
                return
            }
            
            guard let graphDelegate = self.graphDelegate else {
                return
            }
            
            graphDelegate.updateGraph { _ in }
        }
        
        self.data.graph!.onInvalidation { [weak self] attribute in
            // $s7SwiftUI9GraphHostC4dataA2C4DataV_tcfcySo11AGAttributeacfU0_TA
            guard let self else {
                return
            }
            
            self.graphInvalidation(from: attribute)
        }
        
        unsafe self.data.graph!.context = unsafe UnsafeRawPointer(Unmanaged.passUnretained(self).toOpaque())
    }
    
    deinit {
        invalidate()
        unsafe blockedGraphHosts.removeAll { unsafe $0.takeUnretainedValue() === self }
    }
    
    final func invalidate() {
        if isInstantiated {
            data.globalSubgraph.willInvalidate(isInserted: false)
            isInstantiated = false
        }
        
        data.invalidate()
    }
    
    package final func uninstantiate() {
        uninstantiate(immediately: false)
    }
    
    final func uninstantiate(immediately: Bool) {
        /*
         self -> x20
         immediately -> w0 -> w19
         */
        guard isInstantiated else {
            return
        }
        
        let rootSubgraph = self.data.rootSubgraph
        CustomEventTrace.uninstantiate(root: rootSubgraph) {
            // $s7SwiftUI9GraphHostC13uninstantiate11immediatelyySb_tFyyXEfU_
            /*
             self -> x0 -> x19
             immediately -> w1 -> w21
             */
            self.data.inputs.cachedEnvironment = MutableBox(
                CachedEnvironment(
                    environment: self.data.inputs.cachedEnvironment.value.environment
                )
            )
            
            // <+232>
            self.uninstantiateOutputs()
            self.data.rootSubgraph.willRemove()
            if !self.data.isRemoved {
                self.data.globalSubgraph.removeChild(self.data.rootSubgraph)
            }
            self.data.rootSubgraph.willInvalidate(isInserted: false)
            
            // x20
            let rootSubgraph = self.data.rootSubgraph
            if immediately {
                // <+332>
                rootSubgraph.invalidate()
                // <+412>
            } else {
                // <+344>
                Update.enqueueAction(reason: nil) {
                    // $s7SwiftUI9GraphHostC13uninstantiate11immediatelyySb_tFyyXEfU_yycfU_TA
                    rootSubgraph.invalidate()
                }
            }
            
            // <+412>
            self.data.rootSubgraph = Subgraph(graph: self.data.graph!)
            CustomEventTrace.recordGraphHostRoot(self.data.graph!, self.data.globalSubgraph, newRoot: self.data.rootSubgraph, self)
            
            if !self.data.isRemoved {
                self.data.globalSubgraph.addChild(self.data.rootSubgraph)
            }
            
            self.isInstantiated = false
        }
    }
    
    open func hostKind() -> CustomEventTrace.InstantiationEventType.Kind {
        return .view
    }
    
    package final func addPreference<T : HostPreferenceKey>(_ key: T.Type) {
        Graph.withoutUpdate {
            data.hostPreferenceKeys.add(key)
        }
    }
    
    package final func removePreference<T : HostPreferenceKey>(_ key: T.Type) {
        Graph.withoutUpdate {
            data.hostPreferenceKeys.remove(key)
        }
    }
    
    package final func updateRemovedState() {
        var removedState = self.removedState // w22
        let isRemoved: Bool // w21
        if removedState.isEmpty {
            if let parentHost {
                let parentRemovedState = parentHost.removedState
                removedState = parentRemovedState
                isRemoved = parentRemovedState.contains(.hiddenForReuse)
            } else {
                removedState = []
                isRemoved = false
            }
        } else {
            isRemoved = true
        }
        
        let isHiddenForReuse = removedState.contains(.hiddenForReuse) // w22
        
        if isRemoved != data.isRemoved {
            if isRemoved {
                data.rootSubgraph.willRemove()
                data.globalSubgraph.removeChild(data.rootSubgraph)
            } else {
                data.globalSubgraph.addChild(data.rootSubgraph)
                data.rootSubgraph.didReinsert()
            }
            data.isRemoved = isRemoved
        }
        
        if isHiddenForReuse != data.isHiddenForReuse {
            data.isHiddenForReuse = isHiddenForReuse
            isHiddenForReuseDidChange()
        }
    }
    
    package func isHiddenForReuseDidChange() {
        // noop
    }
    
    package final func setNeedsUpdate(mayDeferUpdate: Bool, values: ViewGraphRootValues) {
        /*
         self = x20
         mayDeferUpdate = x21
         values = x19
         */
        self.mayDeferUpdate = (self.mayDeferUpdate && mayDeferUpdate)
        
        guard let graph = data.graph else {
            return
        }
        
        CustomEventTrace.setNeedsUpdate(values: values, graph: graph)
        graph.setNeedsUpdate()
    }
    
    package final func flushTransactions() {
        guard isValid else {
            return
        }
        
        Update.begin()
        
        let pendingTransactions = pendingTransactions
        guard !pendingTransactions.isEmpty else {
            Update.end()
            return
        }
        
        self.pendingTransactions = []
        
        for pendingTransaction in pendingTransactions {
            let transaction = pendingTransaction.transaction
            
            runTransaction(
                transaction,
                do: {
                    // $s7SwiftUI15withTransactionyxAA0D0V_xyKXEtKlFxyKXEfU_yt_Tg503$s7A74UI16AsyncTransaction33_F9F204BD2F8DB167A76F17F3FB1B3335LLV5applyyyFyyXEfU_AA0gD001_ijklmnopqR0LLVTf1nnc_n
                    withTransaction(transaction) {
                        for mutation in pendingTransaction.mutations {
                            mutation.apply()
                        }
                    }
                },
                id: pendingTransaction.traceID
            )
        }
        
        if let graphDelegate {
            graphDelegate.graphDidChange()
        }
        
        self.mayDeferUpdate = true
        Update.end()
    }
    
    package final func runTransaction() {
        runTransaction(nil, do: {}, id: nil)
    }
    
    package final func runTransaction(_ transaction: Transaction?, do block: () -> Void, id: UInt32?) {
        instantiateIfNeeded()
        
        if let transaction {
            self.data.transaction = transaction
        }
        
        startTransactionUpdate(id: id)
        block()
        
        // inlined
        self.finishTransactionUpdate(in: data.globalSubgraph, id: id)
        
        if let transaction, !transaction.isEmpty {
            data.transaction = Transaction()
        }
    }
    
    @inline(__always)
    package final func finishTransactionUpdate(in subgraph: Subgraph, postUpdate: (Bool) -> Void = { _ in }, id: UInt32?) {
        var i = 0
        while true {
            let continuations = self.continuations
            self.continuations = []
            
            for continuation in continuations {
                continuation.apply()
            }
            
            i &+= 1
            subgraph.update(1)
            postUpdate(!self.continuations.isEmpty)
            
            if i == 8 {
                break
            }
            
            if self.continuations.isEmpty{
                break
            }
        }
        
        if let id {
            CustomEventTrace.transactionEnd(id)
        }
        
        self.inTransaction = false
    }
    
    package final func updatePreferences() -> Bool {
        let seed: VersionSeed
        if let hostPreferenceValues = hostPreferenceValues.wrappedValue {
            seed = hostPreferenceValues.seed
        } else {
            seed = .empty
        }
        
        let lastHostPreferencesSeed = lastHostPreferencesSeed
        let result = !seed.matches(lastHostPreferencesSeed)
        self.lastHostPreferencesSeed = seed
        return result
    }
    
    package final func graphInvalidation(from attribute: AnyAttribute?) {
        // self -> x20
        let flag: Bool // true -> <+248> / false -> <+296>
        if let attribute {
            // <+36>
            let ref = Unmanaged<GraphHost>.fromOpaque(attribute.graph.context!)
            // x19
            let context = ref.takeUnretainedValue()
            // x21
            let transaction = context.data.transaction
            
            var w8 = false
            if self.mayDeferUpdate {
                // <+152>
                w8 = context.mayDeferUpdate
            }
            
            // <+176>
            self.mayDeferUpdate = w8
            
            if !transaction.isEmpty {
                // <+184>
                self.asyncTransaction(
                    transaction,
                    id: Transaction.ID(value: _threadTransactionID(false)),
                    mutation: EmptyGraphMutation(),
                    style: .deferred,
                    mayDeferUpdate: true
                )
                
                // <+296>
                flag = false
            } else {
                // <+240>
                // <+248>
                flag = true
            }
        } else {
            // <+248>
            flag = true
        }
        
        if flag {
            // <+248>
            if let graphDelegate {
                graphDelegate.graphDidChange()
            }
        }
        
        // <+296>
    }
    
    package final func instantiateIfNeeded() {
        guard !isInstantiated else {
            return
        }
        
        if waitingForPreviewThunks {
            // <+76>
            for unsafe graphHost in unsafe blockedGraphHosts {
                if unsafe graphHost == Unmanaged.passUnretained(self) {
                    return
                }
            }
            
            // <+172>
            unsafe blockedGraphHosts.append(Unmanaged.passUnretained(self))
        } else {
            // <+164>
            instantiate()
            return
        }
    }
    
    package final func startTransactionUpdate(id: UInt32?) {
        self.inTransaction = true
        
        if let id {
            CustomEventTrace.transactionBegin(id)
        }
        
        // <+144>
        data.transactionSeed &+= 1
    }
    
    package final func instantiate() {
        guard !isInstantiated else {
            return
        }
        
        if let graphDelegate {
            graphDelegate.updateGraph(body: { _ in })
        }
        
        CustomEventTrace.instantiate(root: data.rootSubgraph) {
            instantiateOutputs()
        }
        
        isInstantiated = true
    }
    
    open func instantiateOutputs() {
        // noop
    }
    
    open func uninstantiateOutputs() {
        // noop
    }
    
    package final func preferenceValues() -> PreferenceValues {
        instantiateIfNeeded()
        
        if let values = hostPreferenceValues.wrappedValue {
            return values
        } else {
            return PreferenceValues()
        }
    }
    
    package final func preferenceValue<T : HostPreferenceKey>(_: T.Type) -> T.Value {
        /*
         self -> x20 -> x25
         T -> x1 -> x19
         */
        // <+140>
        if self.data.hostPreferenceKeys.contains(T.self) {
            // <+468>
            self.instantiateIfNeeded()
            return (self.hostPreferenceValues.wrappedValue ?? PreferenceValues())[T.self].value
        } else {
            // <+236>
            self.addPreference(T.self)
            self.instantiateIfNeeded()
            let result = (self.hostPreferenceValues.wrappedValue ?? PreferenceValues())[T.self].value
            self.removePreference(T.self)
            return result
        }
    }
    
    @discardableResult
    package final func asyncTransaction<T>(
        _ transaction: Transaction = Transaction(),
        id: Transaction.ID = Transaction.id,
        invalidating: WeakAttribute<T>,
        style: _GraphMutation_Style = .deferred,
        mayDeferUpdate: Bool = true
    ) -> UInt32 {
        let mutation = InvalidatingGraphMutation(attribute: invalidating.base)
        return asyncTransaction(
            transaction,
            id: id,
            mutation: mutation,
            style: style,
            mayDeferUpdate: mayDeferUpdate
        )
    }
    
    @discardableResult
    package final func asyncTransaction(
        _ transaction: Transaction = Transaction(),
        id: Transaction.ID = Transaction.id,
        _ body: @escaping () -> Void
    ) -> UInt32 {
        return asyncTransaction(
            transaction,
            id: id,
            mutation: CustomGraphMutation(body: body),
            style: .deferred,
            mayDeferUpdate: true
        )
    }
    
    @discardableResult
    package final func asyncTransaction<T>(
        _ transaction: Transaction = Transaction(),
        id: Transaction.ID = Transaction.id,
        setting target: WeakAttribute<T>,
        to newValue: T,
        style: _GraphMutation_Style = .deferred,
        mayDeferUpdate: Bool = true
    ) -> UInt32 {
        return asyncTransaction(
            transaction,
            id: id,
            mutation: AssignmentGraphMutation(target, newValue: newValue),
            style: style,
            mayDeferUpdate: mayDeferUpdate
        )
    }
    
    @discardableResult
    package final func asyncTransaction<T : GraphMutation>(
        _ transaction: Transaction = Transaction(),
        id: Transaction.ID = Transaction.id,
        mutation: T,
        style: _GraphMutation_Style = .deferred,
        mayDeferUpdate: Bool = true
    ) -> UInt32 {
        /*
         transaction = x24
         id = w19
         mutation = x25
         style = w26
         mayDeferUpdate = x20
         T = x23
         ?? = x22
         
         self = x21
         */
        return Update.locked {
            guard let graph = data.graph else {
                return 0
            }
            
            let w22: Bool
            switch style {
            case .immediate:
                w22 = (graph.counter(options: [.unknown1, .unknown2]) != 0)
            case .deferred:
                w22 = true
            }
            
            self.mayDeferUpdate = (self.mayDeferUpdate && mayDeferUpdate)
            
            // x20
            let count = pendingTransactions.count
            if count != 0 {
                /*
                 true = <+440>
                 false = <+716>
                 */
                @inline(__always)
                func appendIfCompatible(_ last: inout AsyncTransaction, _ transaction: Transaction, _ id: Transaction.ID, _ mutation: T) -> Bool {
                    let flag: Bool

                    if last.transactionID == id {
                        if last.transaction.isEmpty {
                            // <+712>
                            if transaction.isEmpty {
                                // <+440>
                                flag = true
                            } else {
                                // <+716>
                                flag = false
                            }
                        } else {
                            if transaction.isEmpty {
                                // <+716>
                                flag = false
                            } else {
                                // <+328>
                                if transaction.mayConcatenate(with: last.transaction) {
                                    // <+440>
                                    flag = true
                                } else {
                                    // <+716>
                                    flag = false
                                }
                            }
                        }
                    } else {
                        // <+716>
                        flag = false
                    }

                    if flag {
                        // <+440>
                        last.append(mutation)
                        CustomEventTrace.transactionAppend(to: last.traceID)
                    }
                    return flag
                }

                if appendIfCompatible(&pendingTransactions[count - 1], transaction, id, mutation) {
                    if !w22 {
                        // <+596>
                        let lastTransaction = self.pendingTransactions.removeLast()
                        flushTransactions()
                        self.pendingTransactions.append(lastTransaction)
                    }
                    // <+1496>
                    return self.pendingTransactions.last?.traceID ?? 0
                } else {
                    // <+716>
                    if !w22 {
                        flushTransactions()
                    }
                    // <+740>
                }
            } else {
                // <+656>
                if let graphDelegate {
                    graphDelegate.beginTransaction()
                }

                // <+740>
            }
            
            // <+740>
            let asyncTransaction = AsyncTransaction(transaction: transaction, transactionID: id, mutations: [mutation])
            CustomEventTrace.transactionEnqueue(asyncTransaction.traceID)
            self.pendingTransactions.append(asyncTransaction)
            return asyncTransaction.traceID
        }
    }
    
    package func setEnvironment(_ environmentValues: EnvironmentValues) {
        data.environment = EnvironmentValues(environmentValues.plist)
    }
    
    final func intern<T>(_ value: T, for type: Any.Type = T.self, id: GraphHost.ConstantID) -> Attribute<T> {
        /*
         self = x19
         value = x23
         type = x22
         id = x21
         */
        // x20
        let constants = constants
        
        if !constants.isEmpty {
            let key = ConstantKey(type: type, id: id)
            if let value = constants[key] {
                return Attribute(identifier: value)
            }
        }
        
        // <+120>
        let attribute = data.globalSubgraph.apply {
            Attribute(value: value)
        }
        self.constants[ConstantKey(type: type, id: id)] = attribute.identifier
        return attribute
    }
    
    @discardableResult
    package final func emptyTransaction(_ transaction: Transaction = Transaction()) -> UInt32 {
        return self.asyncTransaction(
            transaction,
            id: Transaction.ID(value: _threadTransactionID(false)),
            mutation: EmptyGraphMutation(),
            style: .deferred,
            mayDeferUpdate: true
        )
    }
    
    package var environment: EnvironmentValues {
        return data.environment
    }
    
    final func continueTransaction<T : GraphMutation>(_ mutation: T) {
        /*
         self -> x20 -> x26
         mutation -> x0 -> sp + 0x10
         */
        Update.assertIsLocked()
        
        // x24
        var host = self
        
        if !self.inTransaction {
            // <+236>
            while true {
                if let parentHost = host.parentHost {
                    host = parentHost
                    
                    if parentHost.inTransaction {
                        break
                    }
                } else {
                    // <+752>
                    Update.enqueueAction(reason: nil) {
                        // $s7SwiftUI9GraphHostC19continueTransactionyyxAA0C8MutationRzlFyycfU_TA
                        let id = self.asyncTransaction(
                            Transaction(),
                            mutation: mutation,
                            mayDeferUpdate: true
                        )
                        
                        CustomEventTrace.transactionContinueAsNewTransaction(id)
                    }
                    
                    return
                }
            }
            
            // <+304>
        } else {
            // <+304>
        }
        
        // <+304>
        CustomEventTrace.transactionContinueAsContinuation(host)
        
        // <+436>
        if let lastIndex = host.continuations.indices.last {
            let result = host.continuations[lastIndex].combine(with: mutation)
            if result {
                return
            }
            
            // <+596>
        } else {
            // <+596>
        }
        
        // <+596>
        host.continuations.append(mutation)
    }
    
    package func incrementPhase() {
        self.data.phase.value &+= 2
        
        if let graphDelegate {
            graphDelegate.graphDidChange()
        }
    }
}

extension GraphHost {
    package struct Data {
        package private(set) var graph: Graph? // 0x0
        package private(set) var globalSubgraph: Subgraph // 0x8
        package fileprivate(set) var rootSubgraph: Subgraph // 0x10
        fileprivate var isRemoved: Bool // 0x18
        package fileprivate(set) var isHiddenForReuse: Bool // 0x19
        @Attribute var time: Time // 0x1c
        @Attribute var environment: EnvironmentValues // 0x20
        @Attribute var phase: _GraphInputs.Phase // 0x24
        @Attribute package var hostPreferenceKeys: PreferenceKeys // 0x28
        @Attribute fileprivate var transaction: Transaction // 0x2c
        @Attribute package var updateSeed: UInt32 // 0x30
        @Attribute fileprivate var transactionSeed: UInt32 // 0x34
        fileprivate(set) var inputs: _GraphInputs // 0x38
        
        package init() {
            let graph = Graph(shared: GraphHost.sharedGraph)
            self.graph = graph
            
            let globalSubgraph = Subgraph(graph: graph)
            self.globalSubgraph = globalSubgraph
            
            let oldCurrentSubgraph = Subgraph.current
            Subgraph.current = globalSubgraph
            
            defer {
                Subgraph.current = oldCurrentSubgraph
                CustomEventTrace.instantiateEnd(globalSubgraph)
            }
            
            CustomEventTrace.instantiateBegin(globalSubgraph)
            
            let time = Attribute(value: Time.zero)
            self._time = time
            
            let environment = Attribute(value: EnvironmentValues(PropertyList()))
            CustomEventTrace.recordNamedProperty(.environment, environment)
            self._environment = environment
            
            let phase = Attribute(value: _GraphInputs.Phase())
            self._phase = phase
            self._hostPreferenceKeys = Attribute(value: PreferenceKeys())
            
            let transaction = Attribute(value: Transaction())
            self._transaction = transaction
            
            self._updateSeed = Attribute(value: 0)
            self._transactionSeed = Attribute(value: 0)
            self.inputs = _GraphInputs(
                time: time,
                phase: phase,
                environment: environment,
                transaction: transaction
            )
            
            let subgraph = Subgraph(graph: graph)
            self.rootSubgraph = subgraph
            globalSubgraph.addChild(subgraph)
            
            self.isRemoved = false
            self.isHiddenForReuse = false
        }
        
        mutating func invalidate() {
            guard let graph else {
                return
            }
            
            Update.ensure {
                globalSubgraph.invalidate()
                unsafe graph.context = nil
                graph.invalidate()
                self.graph = nil
            }
        }
    }
    
    package enum ConstantID : Int8, Hashable {
        case defaultValue
        case implicitViewRoot
        case trueValue
        case defaultValue3D
        case failedValue
        case placeholder
        case preferenceKeyDefault
    }
}

extension GraphHost {
    struct RemovedState : OptionSet {
        let rawValue: UInt8
        
        static var unattached: GraphHost.RemovedState { GraphHost.RemovedState(rawValue: 1 << 0) }
        static var hiddenForReuse: GraphHost.RemovedState { GraphHost.RemovedState(rawValue: 1 << 1) }
    }
}

package protocol GraphMutation {
    func apply()
    mutating func combine<T : GraphMutation>(with other: T) -> Bool
}

struct InvalidatingGraphMutation : GraphMutation {
    let attribute: AnyWeakAttribute
    
    func apply() {
        guard let unwrapped = attribute.attribute else {
            return
        }
        
        unwrapped.invalidate()
    }
    
    func combine<T>(with other: T) -> Bool where T : GraphMutation {
        guard let casted = other as? InvalidatingGraphMutation else {
            return false
        }
        
        return self.attribute == casted.attribute
    }
}

struct AssignmentGraphMutation<T> : GraphMutation {
    private var target: WeakAttribute<T>?
    private var newValue: T
    
    init(_ target: WeakAttribute<T>?, newValue: T) {
        self.target = target
        self.newValue = newValue
    }
    
    func apply() {
        target?.projectedValue?.value = newValue
    }
    
    func combine<U>(with other: U) -> Bool where U : GraphMutation {
        assertUnimplemented()
    }
}

struct CustomGraphMutation : GraphMutation {
    private let body: () -> Void
    
    init(body: @escaping () -> Void) {
        self.body = body
    }
    
    func apply() {
        self.body()
    }
    
    func combine<T>(with other: T) -> Bool where T : GraphMutation {
        return false
    }
}

fileprivate struct ConstantKey : Hashable {
    static func == (lhs: ConstantKey, rhs: ConstantKey) -> Bool {
        return (lhs.type == rhs.type) && (lhs.id == rhs.id)
    }
    
    private var type: Any.Type
    private var id: GraphHost.ConstantID
    
    init(type: Any.Type, id: GraphHost.ConstantID) {
        self.type = type
        self.id = id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(type))
        hasher.combine(id)
    }
}

fileprivate struct AsyncTransaction {
    private static let nextTraceID = Atomic<UInt32>(1)
    
    fileprivate let transaction: Transaction
    fileprivate let transactionID: Transaction.ID
    fileprivate let traceID: UInt32
    fileprivate private(set) var mutations: [any GraphMutation]
    
    init(transaction: Transaction, transactionID: Transaction.ID, mutations: [any GraphMutation]) {
        self.transaction = transaction
        self.transactionID = transactionID
        
        self.traceID = (AsyncTransaction.nextTraceID.load(ordering: .relaxed) &>> 1) + 1
        _ = AsyncTransaction.nextTraceID.wrappingAdd(2, ordering: .relaxed)
        self.mutations = mutations
    }
    
    mutating func append<T : GraphMutation>(_ mutation: T) {
        if let index = mutations.indices.last, mutations[index].combine(with: mutation) {
            return
        }
        mutations.append(mutation)
    }
}

package enum _GraphMutation_Style : Hashable {
    case immediate
    case deferred
}

fileprivate struct EmptyGraphMutation : GraphMutation {
    func apply() {
        // noop
    }
    
    func combine<T>(with other: T) -> Bool where T : GraphMutation {
        return T.self == EmptyGraphMutation.self
    }
}

extension GraphHost : CustomReflectable {
    public var customMirror: Mirror {
        assertUnimplemented()
    }
}
