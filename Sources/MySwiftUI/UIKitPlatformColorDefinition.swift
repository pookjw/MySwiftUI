// 005A2BB2D44F4D559B7E508DC5B95FFB
@_spi(Internal) internal import MySwiftUICore
public import UIKit
private import RealitySimulationServices
private import _UIKitPrivate
public import _UIKitShims

final class UIKitPlatformColorDefinition : @MainActor PlatformColorDefinition {
    override class var system : PlatformSystemDefinition {
        return .uiKit
    }
    
    override class var deserializationType: any (NSObject & NSSecureCoding).Type {
        assertUnimplemented()
    }
    
    override class func resolvedColor(_ color : AnyObject, environment: MySwiftUICore::EnvironmentValues) -> MySwiftUICore::Color.Resolved? {
        /*
         color -> x0 -> x19
         environment -> x1 -> x21
         */
        // x24
        let wrapper = ViewGraphHostEnvironmentWrapper()
        // x23
        let removed = environment.removingTracker()
        // x29 - 0x58
        let inheritedTraitCollection = removed[InheritedTraitCollectionKey.self]
        // x26
        let traitCollection1: UITraitCollection
        if let inheritedTraitCollection {
            traitCollection1 = inheritedTraitCollection
        } else {
            traitCollection1 = .current
        }
        
        // <+228>
        // x29
        let traitCollection2 = traitCollection1.resolvedPreTraitCollection(environment: environment, wrapper: wrapper, forImageAssetsOnly: false)
        let traitCollection3 = traitCollection2.coreResolvedBaseTraitCollection(environment: environment, wrapper: wrapper, options: [])
        // x25
        let traitCollection4 = traitCollection3.coreResolvedGlassMaterialTraitCollection(environment: environment, wrapper: wrapper)
        
        _ = environment[InheritedColorSeedKey.self]
        
        let resolvedUIColor = color.resolvedColor(with: traitCollection4)
        let resolvedColor = Color.ResolvedHDR(platformColor: resolvedUIColor)
        
        if let resolvedColor {
            return resolvedColor.base
        } else {
            return nil
        }
    }
    
    override class func resolvedHDRColor(_ color: AnyObject, environment: MySwiftUICore::EnvironmentValues) -> MySwiftUICore::Color.ResolvedHDR? {
        /*
         color -> x0 -> x19
         environment -> x1 -> x21
         */
        // <+96>
        // x24
        let wrapper = ViewGraphHostEnvironmentWrapper()
        // x23
        let env1 = environment.removingTracker()
        // x26
        let traitCollection = env1[InheritedTraitCollectionKey.self] ?? .current
        // x20
        let resolved1 = traitCollection.resolvedPreTraitCollection(environment: environment, wrapper: wrapper, forImageAssetsOnly: false)
        let options = UICoreTraitCollectionResolutionOptions(rawValue: 0)
        // x25 -> x20
        let resolved2 = resolved1.coreResolvedBaseTraitCollection(environment: environment, wrapper: wrapper, options: options)
        // x25
        let resolved3 = resolved2.coreResolvedGlassMaterialTraitCollection(environment: environment, wrapper: wrapper)
        // x29 - 0x5c
        let _ = environment[InheritedColorSeedKey.self]
        
        // <+376>
        let resolvedColor = color.resolvedColor(with: resolved3)
        return Color.ResolvedHDR(platformColor: resolvedColor)
    }
}

extension UITraitCollection {
    @MainActor func resolvedEnvironment(base: MySwiftUICore::EnvironmentValues) -> MySwiftUICore::EnvironmentValues {
        // base -> x23
        var resolved = self.resolvedPreEnvironment(base: base)
        resolved = self.coreResolvedBaseEnvironment(base: resolved)
        resolved = self.resolvedPostEnvironment(base: resolved)
        resolved = self.coreResolvedGlassMaterialEnvironment(base: resolved)
        return resolved
    }
    
    @inline(always) // 원래 없음
    @MainActor @preconcurrency func resolvedTraitCollection(
        environment: MySwiftUICore::EnvironmentValues,
        wrapper: ViewGraphHostEnvironmentWrapper?,
        forImageAssetsOnly: Bool,
        options: UICoreTraitCollectionResolutionOptions
    ) -> UITraitCollection {
        let resolved_1 = self.resolvedPreTraitCollection(environment: environment, wrapper: wrapper, forImageAssetsOnly: forImageAssetsOnly)
        let resolved_2 = resolved_1.coreResolvedBaseTraitCollection(environment: environment, wrapper: wrapper, options: options)
        let resolved_3 = resolved_2.coreResolvedGlassMaterialTraitCollection(environment: environment, wrapper: wrapper)
        return resolved_3
    }
    
    fileprivate func resolvedPreEnvironment(base: MySwiftUICore::EnvironmentValues) -> MySwiftUICore::EnvironmentValues {
        /*
         self = x25
         base = x24
         */
        
        var environmentValues = base
        environmentValues.bridgedEnvironmentKeys = []
        environmentValues[InheritedTraitCollectionKey.self] = self._traitCollectionByRemovingEnvironmentWrapper()
        
        if let placementTarget = mrui_placementTarget {
            switch placementTarget.anchoredPlane() {
            case .vertical:
                environmentValues._anchoredPlane = .vertical
                break
            case .horizontal:
                environmentValues._anchoredPlane = .horizontal
                break
            default:
                // <+940>
                break
            }
        }
        
        // <+940>
        if self._platterGroundingShadowVisibility() != .automatic {
            environmentValues.platterGroundingShadowVisibility = Visibility(rawValue: self._platterGroundingShadowVisibility().rawValue) ?? .automatic
        }
        
        // <+992>
        environmentValues.isInOrnament = self.mrui_ornamentStatus
        
        if self.userInterfaceIdiom == .vision {
            let material: Material?
            switch _containerVibrancy() {
            case .lighterGlass:
                material = .lighterGlass
            case .darkerGlass:
                material = .darkerGlass
            case .ultraDarkerGlass:
                material = .ultraDarkerGlass
            default:
                material = nil
            }
            environmentValues.backgroundMaterial = material
            
            if (environmentValues.backgroundMaterial == nil) && environmentValues.isContainedInPlatter {
                environmentValues.backgroundMaterial = .vibrantGlassContent
            }
            
            environmentValues.isVisionEnabled = (self.userInterfaceIdiom == .vision)
        }
        
        environmentValues.accessibilitySettingsDefinition = PlatformSystemDefinition.uiKit
        return environmentValues
    }
    
    fileprivate func resolvedPostEnvironment(base: MySwiftUICore::EnvironmentValues) -> MySwiftUICore::EnvironmentValues {
        var result = base
        
        guard self._vibrancy() == 1 else {
            return result
        }
        
        guard isLinkedOnOrAfter(.v5) else {
            return result
        }
        
        guard result.backgroundMaterial == nil else {
            return result
        }
        
        switch self._containerVibrancy() {
        case .lighterGlass:
            result.backgroundMaterial = .lighterGlass
        case .darkerGlass:
            result.backgroundMaterial = .darkerGlass
        case .ultraDarkerGlass:
            result.backgroundMaterial = .ultraDarkerGlass
        default:
            result.backgroundMaterial = nil
        }
        
        guard result.backgroundMaterial == nil else {
            return result
        }
        
        guard result.isContainedInPlatter else {
            return result
        }
        
        result.backgroundMaterial = .vibrantGlassContent
        return result
    }
    
    @MainActor @preconcurrency fileprivate func resolvedPreTraitCollection(environment: MySwiftUICore::EnvironmentValues, wrapper: ViewGraphHostEnvironmentWrapper?, forImageAssetsOnly: Bool) -> UITraitCollection {
        /*
         self -> x20
         environment -> x0 -> x26
         wrapper -> x1 -> x21
         */
        // x19
        let wrapper = wrapper ?? self._environmentWrapper
        // <+168>
        // x21
        var modified = self._modifyingTraits(environmentWrapper: wrapper) { traits in
            // $sSo17UITraitCollectionC7SwiftUIE016resolvedPreTraitB033_005A2BB2D44F4D559B7E508DC5B95FFBLL11environment7wrapper18forImageAssetsOnlyAbC17EnvironmentValuesV_AC013ViewGraphHostX7WrapperCSgSbtFy5UIKit15UIMutableTraits_pzXEfU_TA
            /*
             traits -> x0 -> x19
             environment -> x1 -> x21
             */
            // x29 - 0x58
            let keys = environment[BridgedEnvironmentKeysKey.self]
            
            func copyValueToMutableTraits<T : _UIKitShims::UITraitBridgedEnvironmentKey>(for type: T.Type) {
                T.write(to: &traits, value: environment[T.self])
            }
            
            for key in keys {
                _openExistential(key, do: copyValueToMutableTraits)
            }
            
            // <+272>
            if isVisionInterfaceIdiom() {
                // x25
                let envVibrancy = _UIUserInterfaceContainerVibrancy(material: environment.backgroundMaterial)
                let traitVibrancy = traits._containerVibrancy
                
                if envVibrancy != traitVibrancy {
                    traits._containerVibrancy = envVibrancy
                }
            }
            
            // <+472>
            TypesettingConfigurationKey.write(to: &traits, value: environment.typesettingConfiguration)
            traits.activeAppearance = (environment.appearsActive ? .active : .inactive)
        }
        
        // w20
        let isInOrnament = environment.isInOrnament
        if isInOrnament != modified.mrui_ornamentStatus {
            modified = modified.mrui_traitCollection(bySettingOrnamentStatus: isInOrnament)
        }
        
        // <+332>
        // x22
        var array: [UITraitCollection] = [modified]
        
        var alignment: RSSSceneAlignment = .unspecified
        switch environment.anchoredPlane {
        case .horizontal:
            alignment = .horizontal
        case .vertical:
            alignment = .vertical
        case nil:
            break
        }
        
        // x23 -> x25
        let target_1 = RSSPlacementTarget(alignment: alignment)
        // x24
        let target_2 = modified.mrui_placementTarget
        
        if target_1 != target_2 {
            // <+720>
            let collection = UITraitCollection.mrui_traitCollection(with: target_1)
            array.append(collection)
        }
        
        // <+796>
        if array.count < 2 {
            return modified
        }
        
        return UITraitCollection(traitsFrom: array)
    }
}

extension MySwiftUICore::EnvironmentValues {
    var bridgedEnvironmentKeys: [any _UIKitShims::UITraitBridgedEnvironmentKey.Type] {
        get {
            return self[BridgedEnvironmentKeysKey.self]
        }
        set {
            self[BridgedEnvironmentKeysKey.self] = newValue
        }
    }
}

fileprivate struct BridgedEnvironmentKeysKey : MySwiftUICore::EnvironmentKey {
    @safe static nonisolated(unsafe) let defaultValue: [any _UIKitShims::UITraitBridgedEnvironmentKey.Type] = []
}

extension AppearsActiveKey : _UIKitShims::UITraitBridgedEnvironmentKey {
    public static func read(from traitCollection: UITraitCollection) -> Bool {
        return traitCollection.activeAppearance != .inactive
    }
    
    public static func write(to mutableTraits: inout any UIMutableTraits, value: Bool) {
        mutableTraits.activeAppearance = (value ? .active : .inactive)
    }
}
