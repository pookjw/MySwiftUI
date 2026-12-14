// 859636D0EA4E0B7C4D7D1B41B613A4D5
public import MySwiftUICore
public import _UIKitShims
private import _UIKitPrivate
package import UIKit

struct UITraitBridgedEnvironmentResolver : BridgedEnvironmentResolver {
    static func read<T : EnvironmentKey>(for key: T.Type, from environment: EnvironmentValues) -> T.Value {
        let casted = key as! (any _UIKitShims::UITraitBridgedEnvironmentKey.Type)
        return environment.getBridgedValue(for: casted) as! T.Value
    }

    static func write<T : EnvironmentKey>(for key: T.Type, to environment: inout EnvironmentValues, value: T.Value) {
        let casted = key as! (any _UIKitShims::UITraitBridgedEnvironmentKey.Type)
        
        UITraitBridgedEnvironmentResolver.write(
            bridgedKey: casted,
            to: &environment,
            value: value
        )
    }
    
    static func write<T : _UIKitShims::UITraitBridgedEnvironmentKey, U>(bridgedKey: T.Type, to environment: inout EnvironmentValues, value: U) {
        environment.setBridgedValue(value: value as! T.Value, for: bridgedKey)
    }
}

extension EnvironmentValues {
    public subscript<T : _UIKitShims::UITraitBridgedEnvironmentKey>(key: T.Type) -> T.Value {
        get {
            return self.getBridgedValue(for: key)
        }
        set {
            self.setBridgedValue(value: newValue, for: key)
        }
    }

    fileprivate func getBridgedValue<T : _UIKitShims::UITraitBridgedEnvironmentKey>(for key: T.Type) -> T.Value {
        return self.valueWithSecondaryLookup(UITraitBridgedEnvironmentPropertyKeyLookup<T>.self)
    }
    
    fileprivate mutating func setBridgedValue<T : _UIKitShims::UITraitBridgedEnvironmentKey>(value: T.Value, for type: T.Type) {
        var keys = self.bridgedEnvironmentKeys
        if !keys.contains(where: { $0 == type }) {
            keys.append(type)
            self.bridgedEnvironmentKeys = keys
        }
        
        self.setValue(value, for: type)
    }
}

extension PointScaleKey : _UIKitShims::UITraitBridgedEnvironmentKey {
    package static func read(from traitCollection: UITraitCollection) -> PointScale {
        return PointScale(pointsPerMeter: traitCollection._pointsPerMeter())
    }
    
    package static func write(to mutableTraits: inout any UIMutableTraits, value: PointScale) {
    }
}

fileprivate struct UITraitBridgedEnvironmentPropertyKeyLookup<T : _UIKitShims::UITraitBridgedEnvironmentKey> : PropertyKeyLookup {
    typealias Primary = EnvironmentPropertyKey<T>
    typealias Secondary = EnvironmentPropertyKey<InheritedTraitCollectionKey>
    
    static func lookup(in value: UITraitCollection?) -> Primary.Value? {
        return value.map { T.read(from: $0) }
    }
}
