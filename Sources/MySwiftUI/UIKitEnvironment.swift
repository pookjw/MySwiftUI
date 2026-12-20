// 859636D0EA4E0B7C4D7D1B41B613A4D5
public import MySwiftUICore
public import _UIKitShims
private import _UIKitPrivate
package import UIKit

struct UITraitBridgedEnvironmentResolver : BridgedEnvironmentResolver {
    static func read<T : EnvironmentKey>(for key: T.Type, from environment: EnvironmentValues) -> T.Value {
        // Casting 오류가 뜬다면 그 Type에 UITraitBridgedEnvironmentKey의 conform 누락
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

extension TypesettingConfigurationKey : _UIKitShims::UITraitBridgedEnvironmentKey {
    package static func read(from traitCollection: UITraitCollection) -> TypesettingConfiguration {
        if let language = traitCollection.typesettingLanguage {
            // <+324>
            let typesettingLanguage = TypesettingLanguage.explicit(language)
            return TypesettingConfiguration(language: typesettingLanguage)
        } else {
            // <+280>
            return TypesettingConfiguration(language: .automatic)
        }
    }
    
    package static func write(to traits: inout UIMutableTraits, value: TypesettingConfiguration) {
        /*
         traits -> x0 -> x29 - 0x58
         value -> x1 -> x20
         */
        // <+264>
        switch value.language.storage {
        case .explicit(let language, _):
            traits.typesettingLanguage = language
        case .automatic, .contentAware:
            traits.typesettingLanguage = nil
        @unknown default:
            fatalError("Unreachable err")
        }
    }
}

extension Text.AlignmentStrategy.EnvironmentKey : _UIKitShims::UITraitBridgedEnvironmentKey {
    package static func read(from traitCollection: UITraitCollection) -> Text.AlignmentStrategy {
        if let direction = traitCollection[UITraitResolvesNaturalAlignmentWithBaseWritingDirection.self] {
            if direction {
                return .writingDirectionBased
            } else {
                return .layoutBased
            }
        } else {
            return .default
        }
    }
    
    package static func write(to mutableTraits: inout any UIMutableTraits, value: Text.AlignmentStrategy) {
        let direction: Bool?
        if let storage = value.storage {
            switch storage {
            case .layoutBased:
                direction = false
            case .writingDirectionBased:
                direction = true
            }
        } else {
            direction = nil
        }
        
        mutableTraits[UITraitResolvesNaturalAlignmentWithBaseWritingDirection.self] = direction
    }
}

extension EnvironmentValues.MaxAllowedDynamicRangeKey : _UIKitShims::UITraitBridgedEnvironmentKey {
    package static func read(from traitCollection: UITraitCollection) -> Image.DynamicRange? {
        if traitCollection._headroomUsage == .unknown0 {
            return .standard
        } else {
            return nil
        }
    }
    
    package static func write(to mutableTraits: inout any UIMutableTraits, value: Image.DynamicRange?) {
        if let value {
            switch value.storage {
            case .standard:
                mutableTraits._headroomUsage = .unknown0
            case .constrainedHigh, .high:
                mutableTraits._headroomUsage = .unknown1
            @unknown default:
                fatalError("Unreachable err")
            }
        } else {
            mutableTraits._headroomUsage = .unknown1
        }
    }
}

fileprivate struct UITraitBridgedEnvironmentPropertyKeyLookup<T : _UIKitShims::UITraitBridgedEnvironmentKey> : PropertyKeyLookup {
    typealias Primary = EnvironmentPropertyKey<T>
    typealias Secondary = EnvironmentPropertyKey<InheritedTraitCollectionKey>
    
    static func lookup(in value: UITraitCollection?) -> Primary.Value? {
        return value.map { traitCollection in
            // $s7SwiftUI42UITraitBridgedEnvironmentPropertyKeyLookup33_859636D0EA4E0B7C4D7D1B41B613A4D5LLV6lookup2in5ValueQzSgSo0C10CollectionCSg_tFZAhKcfu_TA
            return T.read(from: traitCollection)
        }
    }
}
