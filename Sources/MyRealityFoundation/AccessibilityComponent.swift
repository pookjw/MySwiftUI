public import Foundation
public import Accessibility

@available(macOS 14.0, iOS 17.0, macCatalyst 17.0, tvOS 26.0, *)
public struct AccessibilityComponent : Component {
    public struct CustomContent : Equatable {
        public var label: LocalizedStringResource
        
        public var value: LocalizedStringResource
        
        public var importance: AXCustomContent.Importance
        
        public init(label: LocalizedStringResource, value: LocalizedStringResource, importance: AXCustomContent.Importance) {
            assertUnimplemented()
        }
        
        public static func == (a: AccessibilityComponent.CustomContent, b: AccessibilityComponent.CustomContent) -> Bool {
            assertUnimplemented()
        }
    }
    
    public struct SupportedActions : OptionSet, Sendable {
        public let rawValue: Int
        
        public static let activate: AccessibilityComponent.SupportedActions = {
            assertUnimplemented()
        }()
        
        public static let increment: AccessibilityComponent.SupportedActions = {
            assertUnimplemented()
        }()
        
        public static let decrement: AccessibilityComponent.SupportedActions = {
            assertUnimplemented()
        }()
        
        public init(rawValue: Int) {
            assertUnimplemented()
        }
        
        @available(iOS 17.0, tvOS 26.0, macOS 14.0, macCatalyst 17.0, *)
        public typealias ArrayLiteralElement = AccessibilityComponent.SupportedActions
        
        @available(iOS 17.0, tvOS 26.0, macOS 14.0, macCatalyst 17.0, *)
        public typealias Element = AccessibilityComponent.SupportedActions
        
        @available(iOS 17.0, tvOS 26.0, macOS 14.0, macCatalyst 17.0, *)
        public typealias RawValue = Int
    }
    
    @MainActor @preconcurrency public static func __fromCore(_ coreComponent: __ComponentRef) -> AccessibilityComponent {
        assertUnimplemented()
    }
    
    @MainActor @preconcurrency public func __toCore(_ component: __ComponentRef) {
        assertUnimplemented()
    }
    
    public var isAccessibilityElement: Bool
    
    public var label: LocalizedStringResource?
    
    public var value: LocalizedStringResource?
    
    private(set) var traitsRawValue: UInt64
    
    public var customContent: [AccessibilityComponent.CustomContent]
    
    private(set) var customRotorsRawValue: [AccessibilityComponent.RotorTypeInternal]
    
    public var systemActions: AccessibilityComponent.SupportedActions
    
    public var customActions: [LocalizedStringResource]
    
    enum RotorTypeInternal : Equatable {
        case system(Int)
        case custom(LocalizedStringResource)
        
        static func == (a: AccessibilityComponent.RotorTypeInternal, b: AccessibilityComponent.RotorTypeInternal) -> Bool {
            assertUnimplemented()
        }
    }
    
    init(from: OpaquePointer) {
        assertUnimplemented()
    }
    
    public init() {
        assertUnimplemented()
    }
    
    @_spi(Internal) public static var componentName: String {
        get {
            assertUnimplemented()
        }
    }
    
    @_spi(Internal) public static func __load(from ref: UnsafeRawPointer) {
        assertUnimplemented()
    }
    
    @_spi(Internal) public static func __store(attribute: any MyRealityFoundation::Component, to ref: UnsafeMutableRawPointer, offset: Int, deinitialize: Bool) {
        assertUnimplemented()
    }
    
    @_spi(Internal) public static func __store(attribute: any MyRealityFoundation::Component, to ref: UnsafeMutableRawPointer, offset: Int) {
        assertUnimplemented()
    }
    
    @_spi(Internal) public static var __coreComponentType: __ComponentTypeRef {
        get {
            assertUnimplemented()
        }
    }
    
    @_spi(Internal) public static func __load(from ref: UnsafeRawPointer, offset: Int) -> any MyRealityFoundation::Component {
        assertUnimplemented()
    }
    
    @_spi(Internal) public static var coreComponentType: CoreComponentType {
        assertUnimplemented()
    }
}
