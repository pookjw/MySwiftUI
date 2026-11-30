// E9C99F480CB4DD26488FF949B5D8B9E1
package import Foundation
private import CoreGraphics

enum ResolvableTextSegmentAttribute {
    struct Value {
        private let uuid: UUID
        @CodableRawRepresentable private(set) var resolvableAttributeKey: NSAttributedString.Key
        private var runs: [ResolvableTextSegmentAttribute.Value.Run]
    }
}

extension ResolvableTextSegmentAttribute.Value {
    fileprivate enum CodingKeys {
        case uuid
        case resolvableAttributeKey
        case runs
    }
    
    fileprivate struct Run {
        // TODO
    }
}

extension ResolvableTextSegmentAttribute.Value.Run {
    enum CodingKeys {
        case range
        case attributesToApply
        case attributeKeysToErase
    }
}

package protocol ResolvableStringAttributeFamily {
    static var attribute: NSAttributedString.Key { get }
    static func decode(from decoder: Decoder) throws -> (any ResolvableStringAttribute)?
}

package protocol ResolvableStringAttributeRepresentation {
    associatedtype Family : ResolvableStringAttributeFamily
    static func encode(_ value: Self, to encoder: Encoder) throws
    func representation(for version: ArchivedViewInput.DeploymentVersion) -> any ResolvableStringAttributeRepresentation
}

extension ResolvableStringAttributeRepresentation {
    package static var attribute: NSAttributedString.Key {
        assertUnimplemented()
    }
    
    package func representation(for version: ArchivedViewInput.DeploymentVersion) -> any ResolvableStringAttributeRepresentation {
        assertUnimplemented()
    }
}

extension ResolvableStringAttributeRepresentation where Self : Codable, Self : ResolvableStringAttributeFamily {
    package static func encode(_ value: Self, to encoder: Encoder) throws {
        assertUnimplemented()
    }
}

package protocol ResolvableStringAttribute : ResolvableStringAttributeRepresentation {
    associatedtype Schedule : TimelineSchedule
    
    func resolve(in context: ResolvableStringResolutionContext) -> AttributedString?
    var schedule : Self.Schedule? { get }
    var requiredFeatures: Text.ResolvedProperties.Features { get }
    func makePlatformAttributes(resolver: inout PlatformAttributeResolver)
    func sizeVariant(_ variant: TextSizeVariant) -> (resolvable: Self, exact: Bool)
}

extension ResolvableStringAttribute {
    package func reduceSchedule<T : TimelineSchedule>(with: T) -> any TimelineSchedule {
        assertUnimplemented()
    }
    
    fileprivate func initialResolution(
        in: EnvironmentValues,
        options: Text.ResolveOptions,
        properties: inout Text.ResolvedProperties
    ) -> AttributedString? {
        assertUnimplemented()
    }
}

package struct ResolvableStringResolutionContext {
    private var referenceDate: Date?
    private var environment: EnvironmentValues
    private var maximumWidth: CGFloat?
}

package struct PlatformAttributeResolver {
    // TODO
}
