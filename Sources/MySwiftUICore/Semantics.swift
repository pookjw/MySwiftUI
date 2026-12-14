// 6401BBC0F2663213443101ED0E1CE437
package import _DyldPrivate

package func isLinkedOnOrAfter(_ semantics: Semantics) -> Bool {
    if let sdk = Semantics.forced.sdk {
        return semantics.value <= sdk.value
    } else {
        return dyld_program_sdk_at_least(dyld_build_version_t(platform: .max, version: semantics.value))
    }
}

func isDeployedOnOrAfter(_ semantics: Semantics) -> Bool {
    if let deploymentTarget = Semantics.forced.deploymentTarget {
        return semantics.value <= deploymentTarget.value
    } else {
        return dyld_program_minos_at_least(dyld_build_version_t(platform: .max, version: semantics.value))
    }
}

package struct Semantics : Hashable, Comparable, CustomStringConvertible {
    package static func <(lhs : Semantics, rhs : Semantics) -> Bool {
        return lhs.value < rhs.value
    }
    
    package static func <=(lhs : Semantics, rhs : Semantics) -> Bool {
        return lhs.value <= rhs.value
    }
    
    package static var firstRelease: Semantics { Semantics(value: SwiftUI_v1().version) }
    package static var latest: Semantics { Semantics(value: .max - 1) }
    package static var maximal: Semantics { Semantics(value: .max) }
    
    package static var v1: Semantics { Semantics(value: SwiftUI_v1().version) }
    package static var v1_3_1: Semantics { Semantics(value: SwiftUI_v1_3_1().version) }
    package static var v1_4: Semantics { Semantics(value: SwiftUI_v1_4().version) }
    package static var v2: Semantics { Semantics(value: SwiftUI_v2().version) }
    package static var v2_1: Semantics { Semantics(value: SwiftUI_v2_1().version) }
    package static var v2_3: Semantics { Semantics(value: SwiftUI_v2_3().version) }
    package static var v3: Semantics { Semantics(value: SwiftUI_v3().version) }
    package static var v3_2: Semantics { Semantics(value: SwiftUI_v3_2().version) }
    package static var v3_4: Semantics { Semantics(value: SwiftUI_v3_4().version) }
    package static var v4: Semantics { Semantics(value: SwiftUI_v4().version) }
    package static var v5: Semantics { Semantics(value: SwiftUI_v5().version) }
    package static var v5_2: Semantics { Semantics(value: SwiftUI_v5_2().version) }
    package static var v6: Semantics { Semantics(value: SwiftUI_v6().version) }
    package static var v6_1: Semantics { Semantics(value: SwiftUI_v6_1().version) }
    package static var v6_2: Semantics { Semantics(value: SwiftUI_v6_2().version) }
    package static var v6_4: Semantics { Semantics(value: SwiftUI_v6_4().version) }
    package static var v7: Semantics { Semantics(value: SwiftUI_v7().version) }
    package static var v7_1: Semantics { Semantics(value: SwiftUI_v7_1().version) }
    package static var v7_2: Semantics { Semantics(value: SwiftUI_v7_2().version) }
    package static var v7_4: Semantics { Semantics(value: SwiftUI_v7_4().version) }
    package static var v8: Semantics { Semantics(value: SwiftUI_v8().version) }
    
    @safe nonisolated(unsafe) package static var forced: Semantics.Forced = Semantics.Forced()
    
    fileprivate var value: UInt32
    
    package var prior: Semantics {
        return Semantics(value: value - 1)
    }
    
    package var description: String {
        assertUnimplemented()
    }
    
    package func test<T>(as: WritableKeyPath<Semantics.Forced, Semantics?>, _ body: () throws -> T) rethrows -> T {
        assertUnimplemented()
    }
}

extension Semantics {
    package struct Forced {
        package var sdk: Semantics?
        package var deploymentTarget: Semantics?
        
        package init() {
            let firstRelease = Semantics.firstRelease
            let flag = dyld_program_sdk_at_least(dyld_build_version_t(platform: .max, version: firstRelease.value))
            if flag {
                sdk = nil
                deploymentTarget = nil
            } else {
                sdk = firstRelease
                deploymentTarget = firstRelease
            }
        }
    }
}

extension Semantics {
    package struct UnifiedLayout : Feature {
        static var introduced: Semantics {
            return Semantics.maximal
        }
        
        package static var isEnabled: Bool {
            if isLinkedOnOrAfter(Semantics.UnifiedLayout.introduced) {
                return true
            } else {
                return EnableUnifiedLayoutFeature.isEnabled
            }
        }
        
        static func setTestEnabled(_ enabled: Bool) {
            let defaults = EnableUnifiedLayoutFeature.defaults
            EnableUnifiedLayoutFeature.cachedValue = nil
            
            if enabled {
                defaults.setValue(true, forKey: EnableUnifiedLayoutFeature.key)
            } else {
                defaults.removeObject(forKey: EnableUnifiedLayoutFeature.key)
            }
        }
        
        package init() {}
        
        // TODO
    }
}

extension Semantics {
    package struct DismissPopsInNavigationSplitViewRoots {
        // TODO
    }
}

package struct SemanticsIsLinkedOnOrAfter<T> {
    // TODO
}

package protocol SemanticProtocol {
    static var semantic: Semantics {
        get
    }
}

package struct Semantics_v2 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v2().version)
}

package struct Semantics_v2_1 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v2_1().version)
}

package struct Semantics_v2_3 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v2_3().version)
}

package struct Semantics_v3 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v3().version)
}

package struct Semantics_v4 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v4().version)
}

package struct Semantics_v4_4 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v4_4().version)
}

package struct Semantics_v5 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v5().version)
}

package struct Semantics_v5_2 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v5_2().version)
}

package struct Semantics_v6 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v6().version)
}

package struct Semantics_v6_1 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v6_1().version)
}

package struct Semantics_v6_4 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v6_4().version)
}

package struct Semantics_v7 : SemanticProtocol {
    package static let semantic = Semantics(value: SwiftUI_v7().version)
}

@c(swiftUI_v1_os_versions)
package func SwiftUI_v1() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e30901)
}

@c(swiftUI_autumn_2019_os_versions)
package func SwiftUI_Autumn_2019() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e30902)
}

@c(swiftUI_late_fall_2019_os_versions)
package func SwiftUI_Late_Fall_2019() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e31015)
}

@c(swiftUI_v1_3_1_os_versions)
package func SwiftUI_v1_3_1() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e31201)
}

@c(swiftUI_v1_4_os_versions)
package func SwiftUI_v1_4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e40301)
}

@c(swiftUI_late_spring_2020_os_versions)
package func SwiftUI_Late_Spring_2020() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e40415)
}

@c(swiftUI_summer_2020_os_versions)
package func SwiftUI_Summer_2020() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e40601)
}

@c(swiftUI_v2_os_versions)
package func SwiftUI_v2() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e40901)
}

@c(swiftUI_v2_1_os_versions)
package func SwiftUI_v2_1() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e41015)
}

@c(swiftUI_v2_3_os_versions)
package func SwiftUI_v2_3() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e50301)
}

@c(swiftUI_v3_0_os_versions)
package func SwiftUI_v3() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e50901)
}

@c(swiftUI_v3_2_os_versions)
package func SwiftUI_v3_2() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e51201)
}

@c(swiftUI_v3_4_os_versions)
package func SwiftUI_v3_4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e60301)
}

@c(swiftUI_v4_0_os_versions)
package func SwiftUI_v4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e60901)
}

@c(swiftUI_v4_4_os_versions)
package func SwiftUI_v4_4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e62300)
}

@c(swiftUI_v5_0_os_versions)
package func SwiftUI_v5() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e70901)
}

@c(swiftUI_v5_2_os_versions)
package func SwiftUI_v5_2() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e70d01)
}

@c(swiftUI_v6_0_os_versions)
package func SwiftUI_v6() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e80000)
}

@c(swiftUI_v6_1_os_versions)
package func SwiftUI_v6_1() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e80100)
}

@c(swiftUI_v6_2_os_versions)
package func SwiftUI_v6_2() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e80200)
}

@c(swiftUI_v6_4_os_versions)
package func SwiftUI_v6_4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e80400)
}

@c(swiftUI_v7_0_os_versions)
package func SwiftUI_v7() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e90000)
}

@c(swiftUI_v7_1_os_versions)
package func SwiftUI_v7_1() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e90100)
}

@c(swiftUI_v7_2_os_versions)
package func SwiftUI_v7_2() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e90200)
}

@c(swiftUI_v7_4_os_versions)
package func SwiftUI_v7_4() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07e90400)
}

@c(swiftUI_v8_0_os_versions)
package func SwiftUI_v8() -> dyld_build_version_t {
    return dyld_build_version_t(platform: .max, version: 0x07ea0000)
}

package protocol SemanticFeature : Feature {
    static var introduced: Semantics { get }
    static var requirement: SemanticRequirement { get }
}

extension SemanticFeature {
    package static var requirement: SemanticRequirement {
        return .linkedOnOrAfter
    }
    
    static var prior: Semantics {
        return introduced.prior
    }
    
    package static var isEnabled: Bool {
        switch requirement {
        case .linkedOnOrAfter:
            return isLinkedOnOrAfter(introduced)
        case .deployedOnOrAfter:
            return isDeployedOnOrAfter(introduced)
        }
    }
}

package struct _SemanticFeature<T : SemanticProtocol>: SemanticFeature {
    package static var introduced: Semantics {
        return T.semantic
    }
    
    @inlinable package init() {}
}

package enum SemanticRequirement : Hashable {
    case linkedOnOrAfter
    case deployedOnOrAfter
}

fileprivate struct EnableUnifiedLayoutFeature : UserDefaultKeyedFeature {
    static var key: String {
        return "com.apple.SwiftUI.EnableUnifiedLayout"
    }
    
    static var defaultFeatureValue: Bool {
        return false
    }
    
    @safe nonisolated(unsafe) static var cachedValue: Bool?
}
