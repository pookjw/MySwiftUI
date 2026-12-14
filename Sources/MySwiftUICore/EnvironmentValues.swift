private import AttributeGraph

public struct EnvironmentValues : CustomStringConvertible {
    private var _plist: PropertyList
    
    package var plist: PropertyList {
        get {
            return _plist
        }
        mutating set {
            guard _plist.id != newValue.id else {
                return
            }
            
            tracker?.invalidateAllValues(from: _plist, to: newValue)
            _plist = newValue
        }
    }
    
    package let tracker: PropertyList.Tracker?
    
    public init() {
        if ViewGraphHost.isDefaultEnvironmentConfigured {
            let defaultEnvironment = unsafe ViewGraphHost.defaultEnvironment
            self._plist = defaultEnvironment._plist.id == .invalid ? PropertyList() : defaultEnvironment._plist
            self.tracker = nil
        } else {
            self._plist = PropertyList()
            self.tracker = nil
            CoreGlue2.shared.configureEmptyEnvironment(&self)
        }
    }
    
    package init(_ plist: PropertyList) {
        self._plist = plist
        self.tracker = nil
    }
    
    package init(_ propertyList: PropertyList, tracker: PropertyList.Tracker) {
        self._plist = propertyList
        self.tracker = tracker
        tracker.initializeValues(from: propertyList)
    }
    
    public subscript<K>(key: K.Type) -> K.Value where K : EnvironmentKey {
        get {
            return getValue(for: key)
        }
        set {
            setValue(newValue, for: key)
        }
    }
    
    package subscript<K>(key: K.Type) -> K.Value where K : DerivedEnvironmentKey {
        if let tracker {
            return tracker.derivedValue(_plist, for: DerivedEnvironmentPropertyKey<K>.self)
        } else {
            return _plist[DerivedEnvironmentPropertyKey<K>.self]
        }
    }
    
    public var description: String {
        assertUnimplemented()
    }
    
    func getValue<Key : EnvironmentKey>(for key: Key.Type) -> Key.Value {
        /*
         _plist = x19
         tracker = x23
         */
        if let tracker {
            return tracker.value(_plist, for: EnvironmentPropertyKey<Key>.self)
        } else {
            return _plist[EnvironmentPropertyKey<Key>.self]
        }
    }
    
    package mutating func setValue<K : EnvironmentKey>(_ value: K.Value, for type: K.Type) {
        _set(value, for: type)
    }
    
    private mutating func _set<Key : EnvironmentKey>(_ value: Key.Value, for key: Key.Type) {
        let old = _plist
        _plist[EnvironmentPropertyKey<Key>.self] = value
        if let tracker {
            tracker.invalidateValue(for: EnvironmentPropertyKey<Key>.self, from: old, to: _plist)
        }
    }
    
    package func removingTracker() -> EnvironmentValues {
        return EnvironmentValues(plist)
    }
    
    package mutating func override(with other: EnvironmentValues) {
        let oldElements = self.plist.elements
        var result = self.plist
        
        result.override(with: other.plist)
        
        if (oldElements?.id ?? .invalid) != (result.elements?.id ?? .invalid) {
            self.plist = result
        }
    }
    
    package func valueWithSecondaryLookup<T : PropertyKeyLookup>(_ type: T.Type) -> T.Primary.Value {
        if let tracker {
            return tracker.valueWithSecondaryLookup(self.plist, secondaryLookupHandler: type)
        } else {
            return self.plist.valueWithSecondaryLookup(type)
        }
    }
}

extension EnvironmentValues {
    package init(_ environmentValues: EnvironmentValues) {
        self._plist = environmentValues.plist
        self.tracker = nil
    }
}

public protocol EnvironmentKey {
    associatedtype Value
    static var defaultValue: Self.Value { get }
    static func _valuesEqual(_ lhs: Self.Value, _ rhs: Self.Value) -> Bool
}

extension EnvironmentKey {
    public static func _valuesEqual(_ lhs: Value, _ rhs: Value) -> Bool {
        return compareValues(lhs, rhs, mode: .unknown3)
    }
}

extension EnvironmentKey where Self.Value : Equatable {
  public static func _valuesEqual(_ lhs: Value, _ rhs: Value) -> Bool {
      return lhs == rhs
  }
}

package struct EnvironmentPropertyKey<T : EnvironmentKey>: PropertyKey {
    package static var defaultValue: T.Value {
        return T.defaultValue
    }
    
    package static func valuesEqual(_ lhs: T.Value, _ rhs: T.Value) -> Bool {
        return T._valuesEqual(lhs, rhs)
    }
}

fileprivate struct DerivedEnvironmentPropertyKey<T : DerivedEnvironmentKey>: DerivedPropertyKey {
    static func value(in propertyList: PropertyList) -> T.Value {
        return T.value(in: EnvironmentValues(propertyList))
    }
}

extension EnvironmentValues {
    package func isIdentical(to other: EnvironmentValues) -> Bool {
        return plist.isIdentical(to: other.plist)
    }
}

extension EnvironmentValues {
    package mutating func configureForRoot() {
        self.locale = .current
    }
    
    package func configuredForRoot() -> EnvironmentValues {
        /*
         self -> x20
         return pointer -> x8 -> x25
         */
        var copy = self
        copy.locale = .current
        return copy
    }
}

//@available(*, unavailable)
//extension EnvironmentValues : Sendable {}
extension EnvironmentValues : @unchecked Sendable {}

package protocol DerivedEnvironmentKey {
    associatedtype Value : Equatable
    static func value(in environment: EnvironmentValues) -> Self.Value
}
