// D64CE6C88E7413721C59A34C0C940F2C
public import Foundation
private import AttributeGraph

@usableFromInline
@frozen package struct PropertyList : CustomStringConvertible {
    @usableFromInline
    var elements: Element?
    
    @inlinable package init() {
        elements = nil
    }
    
    @inlinable package var data: AnyObject? {
        get {
            return elements
        }
    }
    
    @inlinable package var isEmpty: Bool {
        get {
            return elements == nil
        }
    }
    
    @inlinable package func isIdentical(to other: PropertyList) -> Bool {
        return elements === other.elements
    }
    
    @usableFromInline
    package var description: String {
        assertUnimplemented()
    }
    
    package func mayNotBeEqual(to other: PropertyList) -> Bool {
        guard
            let selfElements = elements,
            let otherElements = other.elements
        else {
            return !((elements == nil) && (other.elements == nil))
        }
        
        var ignoredTypes: [ObjectIdentifier] = []
        return unsafe !compareLists(Unmanaged.passUnretained(otherElements), Unmanaged.passUnretained(selfElements), ignoredTypes: &ignoredTypes)
    }
    
    package subscript<Key : PropertyKey>(_ key: Key.Type) -> Key.Value {
        get {
            // $s7SwiftUI12PropertyListVy5ValueQzxmcAA0C3KeyRzluig
            withExtendedLifetime(elements) { elements in
                if let result = unsafe find(elements.map { unsafe .passUnretained($0) }, key: key) {
                    return unsafe result.takeUnretainedValue().value
                } else {
                    return key.defaultValue
                }
            }
        }
        set {
            // $s7SwiftUI12PropertyListVy5ValueQzxmcAA0C3KeyRzluis
            let ref: Unmanaged<PropertyList.Element>?
            if let elements {
                unsafe ref = unsafe .passUnretained(elements)
            } else {
                unsafe ref = nil
            }
            
            if let element = unsafe find(ref, key: key) {
                if unsafe Key.valuesEqual(newValue, element.takeUnretainedValue().value) {
                    return
                }
            }
            
            prependValue(newValue, for: key)
        }
    }
    
    @inlinable
    package init(data: AnyObject?) {
        if let data {
            self.elements = (data as! PropertyList.Element)
        }
    }
    
    package mutating func override(with other: PropertyList) {
        /*
         self -> x20 -> x19
         other -> x21
         */
        // x20
        if let selfElements = elements {
            if let otherElements = other.elements {
                if selfElements.before != nil {
                    elements = TypedElement<EmptyKey>(value: (), before: otherElements, after: selfElements)
                } else {
                    elements = selfElements.copy(before: otherElements, after: selfElements.after)
                }
            } else {
                elements = selfElements
            }
        } else {
            elements = other.elements
        }
    }
    
    package func forEach<T : PropertyKey>(keyType: T.Type, _ handler: (T.Value, inout Bool) -> Void) -> Bool {
        assertUnimplemented()
    }
    
    package mutating func merge(_ other: PropertyList) {
        /*
         self = x19
         */
        // x22
        let selfElements = self.elements
        // x21
        let otherElements = other.elements
        
        if let selfElements {
            guard let otherElements else {
                return
            }
            
            // <+68>
            guard selfElements !== otherElements else {
                return
            }
            
            /*
             otherElements = x24
             */
            // x20
            var depth: Int = 0
            // x23
            var x23 = selfElements
            var x24 = otherElements
            /*
             true = <+328>
             false = <+388>
             */
            var flag = false
            while true {
                // <+164>
                if x24.length >= x23.length {
                    // <+224>
                    depth += 1
                    if let _x24 = x24.after {
                        x24 = _x24
                        // x24 = x29, #-0x60
                        // <+192>
                    } else {
                        // <+388>
                        flag = false
                        break
                    }
                } else {
                    // <+180>
                    if let _x23 = x23.after {
                        x23 = _x23
                        // <+188>
                    } else {
                        // <+388>
                        flag = false
                        break
                    }
                }
                
                // <+192>
                if x23 !== x24 {
                    continue // <+164>
                }
                
                // <+328>
                flag = true
                break
            }
            
            if flag {
                // <+328>
                // depth = x29, #-0x78
                if x23 === x24 {
                    if x24 === otherElements {
                        return
                    }
                    
                    // <+564>
                    if let selfElement = self.elements,
                       selfElement === x23 {
                        self.elements = otherElements
                        return
                    }
                    
                    // <+592>
                    if depth == 0 {
                        return
                    }
                    
                    // <+628>
                    withUnsafeTemporaryAllocation(of: Unmanaged<PropertyList.Element>.self, capacity: depth) { buffer in
                        var current: PropertyList.Element? = otherElements
                        
                        for index in 0..<depth {
                            let element = current!
                            unsafe buffer.baseAddress.unsafelyUnwrapped.advanced(by: index).initialize(to: .passUnretained(element))
                            current = element.after
                        }
                        
                        for index in (0..<depth).reversed() {
                            let element = unsafe buffer[index].takeUnretainedValue()
                            self.elements = element.copy(before: element.before, after: self.elements)
                        }
                    }
                    
                    withExtendedLifetime(otherElements) {}
                    
                    return
                } else {
                    // <+388>
                }
            }
            
            // <+388>
            if selfElements.before != nil {
                // <+396>
                self.elements = TypedElement<EmptyKey>(value: (), before: otherElements, after: selfElements)
                return
            } else {
                // <+484>
                self.elements = selfElements.copy(before: otherElements, after: selfElements.after)
                return
            }
        } else {
            // <+252>
            self.elements = otherElements
            return
        }
    }
    
    package var id: UniqueID {
        return elements?.id ?? .invalid
    }
    
    package func valueWithSecondaryLookup<T : PropertyKeyLookup>(_ type: T.Type) -> T.Primary.Value {
        return withExtendedLifetime(self.elements) {
            // $s7SwiftUI12PropertyListV24valueWithSecondaryLookupy7Primary_5ValueQZxmAA0c3KeyH0RzlFAGyXEfU_TA
            let elements: Unmanaged<PropertyList.Element>?
            if let _elements = self.elements {
                unsafe elements = .passUnretained(_elements)
            } else {
                unsafe elements = nil
            }
            
            let value = unsafe findValueWithSecondaryLookup(
                elements,
                secondaryLookupHandler: type,
                filter: BloomFilter(type: T.Primary.self),
                secondaryFilter: BloomFilter(type: T.Secondary.self)
            )
            
            return value ?? T.Primary.defaultValue
        }
    }
    
    package subscript<T : DerivedPropertyKey>(_ type: T.Type) -> T.Value {
        return T.value(in: self)
    }
    
    package mutating func prependValue<T : PropertyKey>(_ value: T.Value, for type: T.Type) {
        self.elements = TypedElement<T>(value: value, before: nil, after: elements)
    }
}

@available(*, unavailable)
extension PropertyList : Sendable {}

extension PropertyList {
    @usableFromInline
    package final class Tracker {
        @AtomicBox private var data: TrackerData
        
        package init() {
            let trackerData = TrackerData(
                plistID: .invalid,
                values: [:],
                derivedValues: [:],
                invalidValues: [],
                unrecordedDependencies: false
            )
            _data = AtomicBox(wrappedValue: trackerData)
        }
        
        package func reset() {
            _data.access { value in
                value.plistID = .invalid
                value.values.removeAll(keepingCapacity: true)
                value.derivedValues.removeAll(keepingCapacity: true)
                value.invalidValues.removeAll(keepingCapacity: true)
                value.unrecordedDependencies = false
            }
        }
        
        package func hasDifferentUsedValues(_ other: PropertyList) -> Bool {
            /*
             other = x22
             */
            // x24, x19, x21, x23, w25
            let trackerData = data
            guard !trackerData.unrecordedDependencies else {
                // <+288>
                return true
            }
            
            // <+116>
            guard other.id != trackerData.plistID else {
                return false
            }
            
            // <+140>
            guard compare(trackerData.values, against: other) else {
                return true
            }
            
            // <+156>
            guard compare(trackerData.derivedValues, against: other) else {
                return true
            }
            
            // <+172>
            for value in trackerData.invalidValues {
                guard value.hasMatchingValue(in: other) else {
                    return true
                }
            }
            
            return false
        }
        
        package func initializeValues(from other: PropertyList) {
            data.plistID = other.elements?.id ?? .invalid
        }
        
        package func invalidateAllValues(from: PropertyList, to: PropertyList) {
            assertUnimplemented()
        }
        
        package func formUnion(_: PropertyList.Tracker) {
            assertUnimplemented()
        }
        
        package func valueWithSecondaryLookup<T : PropertyKeyLookup>(_ other: PropertyList, secondaryLookupHandler: T.Type) -> T.Primary.Value {
            return self.$data.access { data in
                let flag: Bool
                if let elements = other.elements {
                    if data.plistID == elements.id {
                        // <+220>
                        flag = true
                    } else {
                        // <+356>
                        flag = false
                    }
                } else {
                    // <+352>
                    if data.plistID == .invalid {
                        // <+220>
                        flag = true
                    } else {
                        // <+356>
                        flag = false
                    }
                }
                
                if flag {
                    // <+220>
                    if let trackedValue = data.values[ObjectIdentifier(T.Primary.self)] {
                        return trackedValue.unwrap()
                    } else {
                        // <+392>
                        let value = other.valueWithSecondaryLookup(secondaryLookupHandler)
                        let trackedValue = SecondaryLookupTrackedValue<T>(value)
                        data.values[ObjectIdentifier(T.Primary.self)] = trackedValue
                        return value
                    }
                } else {
                    // <+356>
                    data.unrecordedDependencies = true
                    return other.valueWithSecondaryLookup(secondaryLookupHandler)
                }
            }
        }
        
        package func value<T : PropertyKey>(_ other: PropertyList, for type: T.Type) -> T.Value {
            /*
             self -> x20
             other -> x0 -> x26
             T -> x2 -> x21
             */
            self._data.access { value in
                let flag: Bool // true -> <+156> / false -> <+276>
                if let elements = other.elements {
                    if elements.id == value.plistID {
                        // <+156>
                        flag = true
                    } else {
                        // <+276>
                        flag = false
                    }
                } else {
                    if value.plistID == .invalid {
                        // <+156>
                        flag = true
                    } else {
                        // <+276>
                        flag = false
                    }
                }
                
                if flag {
                    // <+156>
                    if let existing = value.values[ObjectIdentifier(T.self)] {
                        return existing.unwrap()
                    } else {
                        let result = other[T.self]
                        value.values[ObjectIdentifier(T.self)] = TrackedValue<T>(value: result)
                        return result
                    }
                } else {
                    // <+276>
                    value.unrecordedDependencies = true
                    return other[T.self]
                }
            }
        }
        
        package func invalidateValue<Key : PropertyKey>(for: Key.Type, from: PropertyList, to: PropertyList) {
            /*
             self -> x20
             from -> x1 -> x23
             to -> x2 -> x21
             Key -> x3 -> x22
             */
            self.$data.access { data in
                let toElements: PropertyList.Element?
                
                if let fromElements = from.elements {
                    guard fromElements.id == data.plistID else {
                        return
                    } 
                    
                    // <+76>
                    if let _toElements = to.elements {
                        // <+104>
                        guard _toElements.id != data.plistID else {
                            return
                        }
                        
                        toElements = _toElements
                        // <+120>
                    } else if data.plistID == .invalid {
                        return
                    } else {
                        toElements = nil
                        // <+120>
                    }
                } else {
                    guard
                        data.plistID == .invalid,
                        let _toElements = to.elements,
                        _toElements.id != data.plistID
                    else {
                        return
                    }
                    
                    // <+116>
                    toElements = _toElements
                    // <+120>
                }
                
                // <+120>
                let removedValue = data.values.removeValue(forKey: ObjectIdentifier(Key.self))
                
                // <+136>
                if let removedValue {
                    // <+144>
                    data.invalidValues.append(removedValue)
                    // <+264>
                } else {
                    // <+248>
                    // <+264>
                }
                
                // <+264>
                move(&data.derivedValues, to: &data.invalidValues)
                
                if let toElements {
                    data.plistID = toElements.id
                } else {
                    data.plistID = .invalid
                }
                
            }
        }
        
        package func derivedValue<T : DerivedPropertyKey>(_ other: PropertyList, for type: T.Type) -> T.Value {
            return self.$data.access { data in
                if let elements = other.elements {
                    if data.plistID != elements.id {
                        data.unrecordedDependencies = true
                        return T.value(in: other)
                    }
                } else if data.plistID != .invalid {
                    data.unrecordedDependencies = true
                    return T.value(in: other)
                }
                
                if let value = data.derivedValues[ObjectIdentifier(T.self)] {
                    return value.unwrap()
                } else {
                    let value = T.value(in: other)
                    data.derivedValues[ObjectIdentifier(T.self)] = DerivedValue<T>(value: value)
                    return value
                }
            }
        }
        
        final func forEach(filter: BloomFilter, _ body: (Unmanaged<PropertyList.Element>, inout Bool) -> Void) -> Bool {
            assertUnimplemented()
        }
    }
}

extension PropertyList {
    @safe @usableFromInline
    class Element : CustomStringConvertible {
        fileprivate let keyType: Any.Type // 0x10
        fileprivate let before: PropertyList.Element? // 0x18
        fileprivate var after: PropertyList.Element? // 0x20
        fileprivate var skip: Unmanaged<PropertyList.Element>? // 0x28
        fileprivate let length: UInt32 // 0x30
        fileprivate let skipCount: UInt32 // 0x34
        fileprivate let skipFilter: BloomFilter // 0x38
        final let id = UniqueID() // 0x40
        
        deinit {
            var after: PropertyList.Element? = self
            
            repeat {
                guard let _after = after else {
                    return
                }
                
                let __after = _after.after
                _after.after = nil
                after = __after
            } while isKnownUniquelyReferenced(&after)
        }
        
        fileprivate init(keyType: Any.Type, before: Element?, after: Element?) {
            self.keyType = keyType
            self.before = before
            self.after = after
            var skipFilter = BloomFilter(type: keyType)
            
            if let before {
                var length = before.length + 1
                if let after {
                    length += after.length
                }
                self.length = length
                self.skipCount = 0
                skipFilter.value = .max
                self.skipFilter = skipFilter
                unsafe self.skip = .passUnretained(self)
            } else if let after {
                let length = after.length + 1
                if after.skipCount > 15 {
                    self.length = length
                    self.skipCount = 1
                    unsafe self.skip = .passUnretained(after)
                    self.skipFilter = skipFilter
                } else {
                    self.length = length
                    self.skipCount = after.skipCount &+ 1
                    unsafe self.skip = after.skip
                    self.skipFilter = after.skipFilter.union(skipFilter)
                }
            } else {
                self.length = 1
                self.skipCount = 1
                unsafe self.skip = nil
                self.skipFilter = skipFilter
            }
        }
        
        @usableFromInline
        var description: String {
            fatalError() // abstract
        }
        
        fileprivate func matches(_ other: Element, ignoredTypes: inout [ObjectIdentifier]) -> Bool {
            fatalError() // abstract
        }
        
        fileprivate func copy(before: Element?, after: Element?) -> Element {
            fatalError() // abstract
        }
        
        func value<T>(as type: T.Type) -> T {
            fatalError("abstract")
        }
        
        func forEach(filter: BloomFilter, _ handler: (Unmanaged<Element>, inout Bool) -> Void) -> Bool {
            assertUnimplemented()
        }
    }
}

@available(*, unavailable)
extension PropertyList.Element : Sendable {}

package protocol PropertyKeyLookup {
    associatedtype Primary : PropertyKey
    associatedtype Secondary : PropertyKey
    
    static func lookup(in value: Secondary.Value) -> Primary.Value?
} 

package protocol PropertyKey {
    associatedtype Value
    
    static var defaultValue: Value {
        get
    }
    
    static func valuesEqual(_ lhs: Value, _ rhs: Value) -> Bool
}

extension PropertyKey {
    package static func valuesEqual(_ lhs: Value, _ rhs: Value) -> Bool {
        return compareValues(lhs, rhs, options: [.unknown0, .unknown1])
    }
}

extension PropertyKey where Value : Equatable {
    package static func valuesEqual(_ lhs: Value, _ rhs: Value) -> Bool {
        return lhs == rhs
    }
}

package protocol DerivedPropertyKey {
    associatedtype Value : Equatable
    static func value(in propertyList: PropertyList) -> Self.Value
}

fileprivate func findValueWithSecondaryLookup<T : PropertyKeyLookup>(
    _ element: Unmanaged<PropertyList.Element>?,
    secondaryLookupHandler: T.Type,
    filter: BloomFilter,
    secondaryFilter: BloomFilter
) -> T.Primary.Value? {
    /*
     element = x21
     secondaryLookupHandler = x29 - 0x88 ~ - 0x90
     filter = x27
     secondaryFilter = x20
     T = x23
     Primary = x28
     Secondary = x29 = 0x80
     */
    guard let element = unsafe element else {
        return nil
    }
    
    // x21
    var skip: Unmanaged<PropertyList.Element> = unsafe element
    while true {
        if unsafe skip.takeUnretainedValue().skipFilter.mayContain(filter) || skip.takeUnretainedValue().skipFilter.mayContain(secondaryFilter) {
            if
                let before = unsafe skip.takeUnretainedValue().before,
                let result = unsafe findValueWithSecondaryLookup(Unmanaged.passUnretained(before), secondaryLookupHandler: secondaryLookupHandler, filter: filter, secondaryFilter: secondaryFilter)
            {
                return result
            }
            
            let keyType = unsafe skip.takeUnretainedValue().keyType
            if keyType == T.Primary.self {
                // <+876>
                // offset 0x48에 접근하는 것을 보아 TypedElement.value를 가져오는 것으로 보임
                let element = unsafe Unmanaged<TypedElement<T.Primary>>.fromOpaque(skip.toOpaque())
                let value = unsafe element.takeUnretainedValue().value
                return value
            }
            
            if keyType == T.Secondary.self {
                // <+672>
                // offset 0x48에 접근하는 것을 보아 TypedElement.value를 가져오는 것으로 보임
                let element = unsafe Unmanaged<TypedElement<T.Secondary>>.fromOpaque(skip.toOpaque())
                let value = unsafe element.takeUnretainedValue().value
                if let result = T.lookup(in: value) {
                    return result
                }
            }
            
            if let after = unsafe skip.takeUnretainedValue().after {
                unsafe skip = unsafe .passUnretained(after)
                continue
            }
            
            return nil
        } else {
            guard let newSkip = unsafe skip.takeUnretainedValue().skip else {
                return nil
            }
            unsafe skip = unsafe newSkip
        }
    }
    
    return nil
}

fileprivate func find1<T : PropertyKey>(_ element: Unmanaged<PropertyList.Element>?, key: T.Type, filter: BloomFilter) -> Unmanaged<TypedElement<T>>? {
    guard let element = unsafe element else {
        return nil
    }
    
    // filter = x22
    var skip: Unmanaged<PropertyList.Element> = unsafe element
    while true {
        if unsafe skip.takeUnretainedValue().skipFilter.mayContain(filter) {
            if
                let before = unsafe skip.takeUnretainedValue().before,
                let result = unsafe find1(Unmanaged.passUnretained(before), key: key, filter: filter)
            {
                return unsafe result
            }
            
            if unsafe skip.takeUnretainedValue().keyType == key {
                return unsafe Unmanaged.fromOpaque(skip.toOpaque())
            }
            
            if let after = unsafe skip.takeUnretainedValue().after {
                unsafe skip = unsafe .passUnretained(after)
                continue
            }
            
            return nil
        } else {
            guard let newSkip = unsafe skip.takeUnretainedValue().skip else {
                return nil
            }
            unsafe skip = unsafe newSkip
        }
    }
    
    return nil
}

fileprivate func compareLists(_ source: Unmanaged<PropertyList.Element>, _ against: Unmanaged<PropertyList.Element>, ignoredTypes: inout [ObjectIdentifier]) -> Bool {
    guard unsafe source.takeUnretainedValue().length == against.takeUnretainedValue().length else {
        return false
    }
    
    /*
     source = x20
     against = x19
     */
    if unsafe source == against {
        return true
    }
    
    // ignoredTypes = x21
    guard unsafe source.takeUnretainedValue().matches(against.takeUnretainedValue(), ignoredTypes: &ignoredTypes) else {
        return false
    }
    
    if let before = unsafe source.takeUnretainedValue().before {
        guard
            let otherBefore = unsafe against.takeUnretainedValue().before,
            unsafe compareLists(Unmanaged.passUnretained(before), Unmanaged.passUnretained(otherBefore), ignoredTypes: &ignoredTypes)
        else {
            return false
        }
    } else if unsafe against.takeUnretainedValue().before != nil {
        return false
    }
    
    if let after = unsafe source.takeUnretainedValue().after {
        guard let otherAfter = unsafe against.takeUnretainedValue().after else {
            return false
        }
        return unsafe compareLists(Unmanaged.passUnretained(after), Unmanaged.passUnretained(otherAfter), ignoredTypes: &ignoredTypes)
    } else if unsafe against.takeUnretainedValue().after != nil {
        return false
    }
    
    return true
}

fileprivate func move(_ source: inout [ObjectIdentifier: AnyTrackedValue], to destination: inout [AnyTrackedValue]) {
    /*
     source = x20
     destination = x21
     */
    guard !source.isEmpty else {
        return
    }
    
    destination.append(contentsOf: source.values)
    source.removeAll(keepingCapacity: true)
}

fileprivate func compare(_ source: [ObjectIdentifier: AnyTrackedValue], against: PropertyList) -> Bool {
    /*
     source = x19
     against = x21
     */
    for value in source.values {
        guard value.hasMatchingValue(in: against) else {
            return false
        }
    }
    return true
}

fileprivate func find<T : PropertyKey>(_ element: Unmanaged<PropertyList.Element>?, key: T.Type) -> Unmanaged<TypedElement<T>>? {
    return unsafe find1(element, key: key, filter: BloomFilter(type: key))
}

fileprivate class TypedElement<Key : PropertyKey>: PropertyList.Element {
    let value: Key.Value // 0x48
    
    @inline(__always)
    init(value: Key.Value, before: PropertyList.Element?, after: PropertyList.Element?) {
        self.value = value
        super.init(keyType: Key.self, before: before, after: after)
    }
    
    override var description: String {
        assertUnimplemented()
    }
    
    override func matches(_ element: PropertyList.Element, ignoredTypes: inout [ObjectIdentifier]) -> Bool {
        /*
         self -> x20
         element -> x0 -> x21
         ignoredTypes -> x1 -> x19
         */
        guard let casted = element as? Self else {
            return false
        }
        
        for ref in ignoredTypes {
            if ref == ObjectIdentifier(Key.self) {
                return true
            }
        }
        
        // <+100>
        guard Key.valuesEqual(self.value, casted.value) else {
            return false
        }
        
        ignoredTypes.append(ObjectIdentifier(Key.self))
        return true
    }
    
    override func copy(before: PropertyList.Element?, after: PropertyList.Element?) -> PropertyList.Element {
        return TypedElement(value: value, before: before, after: after)
    }
    
    override func value<T>(as type: T.Type) -> T {
        assertUnimplemented()
    }
}

@_spi(Internal) open class ViewGraphHostEnvironmentWrapper : NSObject, NSSecureCoding, @unchecked Sendable {
    public static var supportsSecureCoding: Bool {
        return true
    }
    
    package var environment = EnvironmentValues()
    package var phase = ViewGraphHost.Phase()
    
    public required init?(coder: NSCoder) {
        return nil
    }
    
    public override init() {
        super.init()
    }
    
    public func encode(with coder: NSCoder) {
        // noop
    }
    
    open override func isEqual(_ object: Any?) -> Bool {
        guard let casted = object as? ViewGraphHostEnvironmentWrapper else {
            return false
        }
        
        guard self.phase.base == casted.phase.base else {
            return false
        }
        
        let selfElement = self.environment.plist.elements
        let otherElement = casted.environment.plist.elements
        
        if let selfElement, let otherElement {
            var ignoreTypes: [ObjectIdentifier] = []
            return unsafe compareLists(Unmanaged.passUnretained(selfElement), Unmanaged.passUnretained(otherElement), ignoredTypes: &ignoreTypes)
        } else if (selfElement == nil) && (otherElement == nil) {
            return true
        } else {
            return false
        }
    }
}

fileprivate struct TrackerData {
    var plistID: UniqueID // 0x0
    var values: [ObjectIdentifier: any AnyTrackedValue] // 0x8
    var derivedValues: [ObjectIdentifier: any AnyTrackedValue] // 0x10
    var invalidValues: [any AnyTrackedValue] // 0x18
    var unrecordedDependencies: Bool // 0x20
    
    @inline(always)
    init(
        plistID: UniqueID,
        values: [ObjectIdentifier : any AnyTrackedValue],
        derivedValues: [ObjectIdentifier : any AnyTrackedValue],
        invalidValues: [any AnyTrackedValue],
        unrecordedDependencies: Bool
    ) {
        self.plistID = plistID
        self.values = values
        self.derivedValues = derivedValues
        self.invalidValues = invalidValues
        self.unrecordedDependencies = unrecordedDependencies
    }
}

fileprivate protocol AnyTrackedValue {
    func unwrap<Value>() -> Value
    func hasMatchingValue(in propertyList: PropertyList) -> Bool
}

fileprivate struct EmptyKey : PropertyKey {
    static let defaultValue: () = ()
}

fileprivate struct TrackedValue<T : PropertyKey> : AnyTrackedValue {
    private(set) var value: T.Value
    
    func unwrap<Value>() -> Value {
        return unsafe unsafeBitCast(self.value, to: Value.self)
    }
    
    func hasMatchingValue(in propertyList: PropertyList) -> Bool {
        return T.valuesEqual(self.value, propertyList[T.self])
    }
}

fileprivate struct DerivedValue<T : DerivedPropertyKey> : AnyTrackedValue {
    private(set) var value: T.Value
    
    func unwrap<Value>() -> Value {
        return unsafe unsafeBitCast(self.value, to: Value.self)
    }
    
    func hasMatchingValue(in propertyList: PropertyList) -> Bool {
        let incoming = T.value(in: propertyList)
        return self.value == incoming
    }
}

fileprivate struct SecondaryLookupTrackedValue<T : PropertyKeyLookup> : AnyTrackedValue {
    private var value: T.Primary.Value
    
    init(_ value: T.Primary.Value) {
        self.value = value
    }
    
    func unwrap<Value>() -> Value {
        return unsafe unsafeBitCast(self.value, to: Value.self)
    }
    
    func hasMatchingValue(in propertyList: PropertyList) -> Bool {
        let value = propertyList.valueWithSecondaryLookup(T.self)
        return T.Primary.valuesEqual(self.value, value)
    }
}
