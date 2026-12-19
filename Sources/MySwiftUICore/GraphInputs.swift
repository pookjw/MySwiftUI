// 9FF97745734808976F608CE0DC13C39C
package import AttributeGraph

public struct _GraphInputs {
    package var customInputs = PropertyList() // 0x0
    var time: Attribute<Time> // 0x8
    package var cachedEnvironment: MutableBox<CachedEnvironment> // 0x10
    package internal(set) var phase: Attribute<_GraphInputs.Phase> { // 0x18
        didSet {
            changedDebugProperties.formUnion(.phase)
        }
    }
    package internal(set) var transaction: Attribute<Transaction> // 0x1c
    var changedDebugProperties: _ViewDebug.Properties // 0x20
    var options: _GraphInputs.Options // 0x24
    var mergedInputs: Set<AnyAttribute> // 0x28
    
    init(time: Attribute<Time>, phase: Attribute<_GraphInputs.Phase>, environment: Attribute<EnvironmentValues>, transaction: Attribute<Transaction>) {
        self.changedDebugProperties = _ViewDebug.Properties(rawValue: .max)
        self.options = _GraphInputs.Options(rawValue: 0)
        self.mergedInputs = []
        self.time = time
        self.phase = phase
        self.cachedEnvironment = MutableBox(CachedEnvironment(environment: environment))
        self.transaction = transaction
    }
    
    package var environment: Attribute<EnvironmentValues> {
        get {
            return cachedEnvironment.value.environment
        }
        set {
            cachedEnvironment = MutableBox(wrappedValue: CachedEnvironment(environment: newValue))
            self.changedDebugProperties.formUnion(.environment)
        }
    }
    
    package var animationsDisabled: Bool {
        get {
            return options.contains(.animationsDisabled)
        }
        set {
            if newValue {
                options.formUnion(.animationsDisabled)
            } else {
                options.subtract(.animationsDisabled)
            }
        }
        _modify {
            assertUnimplemented()
        }
    }
    
    package subscript<T : GraphInput>(_ type: T.Type) -> T.Value {
        get {
            return customInputs[T.self]
        }
        set {
            customInputs[type] = newValue
        }
        _modify {
            yield &customInputs[type]
        }
    }
    
    subscript<T : GraphInput>(_ type: T.Type) -> T.Value where T.Value : GraphReusable {
        get {
            return customInputs[T.self]
        }
        set {
            recordReusableInput(T.self)
            customInputs[type] = newValue
        }
        _modify {
            assertUnimplemented()
        }
    }
    
    @inline(always)
    mutating func copyCaches() {
        cachedEnvironment = MutableBox(cachedEnvironment.value)
    }
    
    mutating func append<Input : GraphInput, Value>(_ value: Value, to input: Input.Type) where Input.Value == Stack<Value> {
        customInputs[Input.self].push(value)
    }
    
    package mutating func append<Input : GraphInput, Reusable : GraphReusable>(_ reusable: Reusable, to input: Input.Type) where Input.Value == Stack<Reusable> {
        recordReusableInput(Input.self)
        customInputs[Input.self].push(reusable)
    }
    
    package mutating func popLast<Input : GraphInput, Value>(_ input: Input.Type) -> Value? where Input.Value == Stack<Value> {
        return customInputs[Input.self].pop()
    }
    
    mutating func merge(_ other: _GraphInputs) {
        assertUnimplemented()
    }
    
    mutating func merge(_ other: _GraphInputs, ignoringPhase: Bool) {
        /*
         self -> x19
         ignoringPhase -> w23
         other.phase -> w22
         other.transaction -> w24
         */
        customInputs.merge(other.customInputs)
        // w25
        let otherEnvironment = other.cachedEnvironment.value.environment
        // w28
        let environment = self.cachedEnvironment.value.environment
        
        if otherEnvironment != environment {
            let inserted = self.mergedInputs.insert(otherEnvironment.identifier).inserted
            if inserted {
                let merged = MergedEnvironment(lhs: WeakAttribute(otherEnvironment), rhs: environment)
                self.environment = Attribute(merged)
            }
        }
        
        // <+252>
        // w25
        let ownTransaction = self.transaction
        if other.transaction != ownTransaction {
            let inserted = self.mergedInputs.insert(other.transaction.identifier).inserted
            if inserted {
                let merged = MergedTransaction(lhs: WeakAttribute(other.transaction), rhs: ownTransaction)
                self.transaction = Attribute(merged)
            }
        }
        
        // <+368>
        if !ignoringPhase, other.phase != self.phase {
            let inserted = self.mergedInputs.insert(other.phase.identifier).inserted
            if inserted {
                let merged = MergedPhase(lhs: WeakAttribute(other.phase), rhs: self.phase)
                self.phase = Attribute(merged)
            }
        }
        
        self.changedDebugProperties.formUnion(other.changedDebugProperties)
        self.mergedInputs.formUnion(other.mergedInputs)
        
        var w8 = self.options
        var w9 = w8.union(other.options)
        w9.formIntersection(.animationsDisabled)
        w8.formUnion(w9)
        self.options = w8
    }
    
    package func mapEnvironment<T>(id: CachedEnvironment.ID, _ block: @escaping (EnvironmentValues) -> T) -> Attribute<T> {
        return cachedEnvironment.value.attribute(id: id, block)
    }
    
    fileprivate mutating func recordReusableInput<Input : GraphInput>(_ input: Input.Type) where Input.Value : GraphReusable {
        guard GraphReuseOptions.current.contains(.expandedReuse) else {
            return
        }
        
        let inputs = customInputs[ReusableInputs.self]
        guard inputs.stack.top != Input.self else {
            return
        }
        
        customInputs[ReusableInputs.self] = ReusableInputStorage(
            filter: inputs.filter.union(BloomFilter(type: input)),
            stack: .node(value: input, next: inputs.stack)
        )
    }
}

extension _GraphInputs {
    package struct Phase : Equatable {
        var value: UInt32
        
        init(value: UInt32) {
            self.value = value
        }
        
        package init() {
            self.value = 0
        }
        
        package internal(set) var resetSeed: UInt32 {
            get {
                return value &>> 1
            }
            set {
                value = (value & 1) | ((newValue & 0x7FFFFFFF) &<< 1)
            }
        }
        
        var isInserted: Bool {
            return (value & 1) == 0
        }
        
        var isBeingRemoved: Bool {
            get {
                return (value & 1) != 0
            }
            set {
                if newValue {
                    value |= 1
                } else {
                    value &= ~1
                }
            }
        }
        
        mutating func merge(_ other: _GraphInputs.Phase) {
            value = ((value & ~1) &+ other.value) | (value & 1)
        }
        
        static let invalid = _GraphInputs.Phase(value: 0xFFFFFFF0)
    }
}

extension _GraphInputs {
    struct Options : OptionSet {
        static var viewRequestsLayoutComputer: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 1))
        }
        
        static var viewNeedsGeometry: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 5))
        }
        
        static var viewDisplayListAccessibility: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 4))
        }
        
        static var viewNeedsGeometryAccessibility: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 6))
        }
        
        static var viewStackOrientationIsDefined: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 2))
        }
        
        static var viewStackOrientationIsHorizontal: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 3))
        }
        
        static var viewStackOrientationIsDepth: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 9))
        }
        
        static var supportsVariableFrameDuration: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 10))
        }
        
        static var needsStableDisplayListIDs: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 8))
        }
        
        static var needsDynamicLayout: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 11))
        }
        
        static var animationsDisabled: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 0))
        }
        
        static var needsAccessibility: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 12))
        }
        
        static var doNotScrape: _GraphInputs.Options {
            return _GraphInputs.Options(rawValue: (1 << 13))
        }
        
        let rawValue: UInt32
    }
}

extension _GraphInputs {
    var needsStableDisplayListIDs: Bool {
        return options.contains(.needsStableDisplayListIDs)
    }
}

extension _GraphInputs {
    func intern<T>(_ value: T, id: GraphHost.ConstantID) -> Attribute<T> {
        return GraphHost.currentHost.intern(value, id: id)
    }
}

extension _GraphInputs {
    func makeReusable(indirectMap: IndirectAttributeMap) {
        assertUnimplemented()
    }
}

@available(*, unavailable)
extension _GraphInputs : Sendable {}

fileprivate struct MergedEnvironment : Rule, AsyncAttribute {
    @WeakAttribute var lhs: EnvironmentValues?
    @Attribute private(set) var rhs: EnvironmentValues
    
    var value: EnvironmentValues {
        var result = self.rhs
        
        if let lhs {
            result.plist.merge(lhs.plist)
        }
        
        return result
    }
}

fileprivate struct MergedTransaction : Rule, AsyncAttribute {
    @WeakAttribute var lhs: Transaction?
    @Attribute private(set) var rhs: Transaction
    
    var value: Transaction {
        let lhs = _lhs.attribute?.changedValue(options: .init(rawValue: 8)).value
        var rhs = $rhs.changedValue(options: .init(rawValue: 8)).value
        if let lhs {
            rhs.plist.merge(lhs.plist)
        }
        return rhs
    }
}

fileprivate struct MergedPhase : Rule, AsyncAttribute {
    @WeakAttribute var lhs: _GraphInputs.Phase?
    @Attribute private(set) var rhs: _GraphInputs.Phase
    
    var value: _GraphInputs.Phase {
        // w22
        var rhs = rhs
        
        if let lhs = lhs {
            rhs.merge(lhs)
        }
        
        return rhs
    }
}
