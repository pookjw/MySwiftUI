package import UIKit
private import ObjectiveC.runtime
internal import _UIKitPrivate
#if SwiftUICompatibility
private import SwiftUI
#endif

extension Notification.Name {
    static let applicationWillBeginSnapshotSessionNotification = Notification.Name(rawValue: "_UIApplicationWillBeginSnapshotSessionNotification")
    static let applicationDidEndSnapshotSessionNotification = Notification.Name(rawValue: "_UIApplicationDidEndSnapshotSessionNotification")
    static let sceneDidUpdateSystemSceneDisplacementNotification = Notification.Name(rawValue: "_MRUISceneDidUpdateSystemSceneDisplacementNotification")
    static let sceneDidChangeRelativeTransformNotification = Notification.Name(rawValue: "_MRUISceneDidChangeRelativeTransformNotification")
    static let windowSceneWorldTrackingCapabilitiesDidChange = Notification.Name(rawValue: "_MRUIWindowSceneWorldTrackingCapabilitiesDidChange")
    static let windowSceneDidBeginSnapToSurfaceNotification = Notification.Name(rawValue: "MRUIWindowSceneDidBeginSnapToSurfaceNotification")
    static let windowSceneDidChangeSnappingSurfaceClassificationNotification = Notification.Name(rawValue: "MRUIWindowSceneDidChangeSnappingSurfaceClassificationNotification")
    static let windowDidMoveToSceneNotification = Notification.Name(rawValue: "_UIWindowDidMoveToSceneNotification")
}

func UICoreKeyboardTrackingClass() -> AnyClass {
    return unsafe objc_lookUpClass("UICoreKeyboardTracking")!
}

func MaterialBackdropContextTraitToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    /*
     UIKit은 내부적으로
     1. Shared Lock (_TtCV5UIKitP33_2B7F8531C57DD9B1FF22BDF345CB17E114_UISwiftTraits10UnfairLock) 생성 및 Lock/Unlock
     2. +[UITraitCollection _defineObjectTraitWithName:identifier:defaultValue:affectsColorAppearance:defaultValueRepresentsUnspecified:isPrivate:placeholderToken:]을 통해 Trait를 정의
     3. 만약 내가 이 로직을 똑같이 구현하면 "Attempting to define a trait for a placeholder token that corresponds to a trait that was already defined: 30" Exception이 나오게 되기에 UIKit에서 등록을 시키고 그것을 가져와야함
     */
    _ = UITraitCollection().private_coreResolvedBaseEnvironment(base: SwiftUI::EnvironmentValues())
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "MaterialBackdropContext", identifier: "UIMaterialBackdropContext")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func ResolvedProviderTraitToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedBaseEnvironment(base: SwiftUI::EnvironmentValues())
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "ResolvedProvider", identifier: "UIResolvedProviderTrait")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

// ___lldb_unnamed_symbol324225
func ColorMaterialRenderingModeToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "UIColor.materialRenderingMode", identifier: "UITraitColorMaterialRenderingMode")!
    
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func DisplayScaleToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "DisplayScale", identifier: "UITraitDisplayScale")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func GlassElevationLevelToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "GlassElevationLevel", identifier: "_UITraitGlassElevationLevel")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func GlassBackgroundStyleToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "GlassBackgroundStyle", identifier: "UIGlassBackgroundStyleTrait")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func GlassFrostToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "GlassFrost", identifier: "UIGlassFrost")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

func GlassPocketContainerToken() -> (any _UITraitTokenProtocol)? {
#if SwiftUICompatibility
    _ = UITraitCollection().private_coreResolvedGlassMaterialEnvironment(base: SwiftUI::EnvironmentValues())
    
    let token = UITraitCollection._existingTraitTokenReservingPlaceholderIfNecessary(withName: "GlassPocketContainer", identifier: "UIGlassPocketContainer")!
    return unsafe unsafeBitCast(token, to: (any _UITraitTokenProtocol).self)
#else
#error("TODO")
#endif
}

@MainActor var _UIUpdateSequenceScheduledItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterUpdateScheduled)!
}

@MainActor var _UIUpdateSequenceBeginItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterEventDispatch)!
}

@MainActor var _UIUpdateSequenceCADisplayLinksItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterCADisplayLinkDispatch)!
}

@MainActor var _UIUpdateSequenceCATransactionCommitItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterCATransactionCommit)!
}

@MainActor var _UIUpdateSequenceLowLatencyHIDEventsItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterLowLatencyEventDispatch)!
}

@MainActor var _UIUpdateSequenceLowLatencyCATransactionCommitItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterLowLatencyCATransactionCommit)!
}

@MainActor var _UIUpdateSequenceDoneItemInternal: UnsafeMutablePointer<_UIUpdateSequenceItemInternal> {
    return unsafe item(from: .afterUpdateComplete)!
}

fileprivate func iterateIvars(type: AnyClass, includeSuperclass: Bool, iteration: (_ ivar: Ivar) -> Bool) {
    var _classType: AnyClass? = type
    
    while let classType = _classType {
        let (ivarsCount, ivars) = withUnsafeTemporaryAllocation(of: UInt32.self, capacity: 1) { pointer in
            let ivars = unsafe class_copyIvarList(classType, pointer.baseAddress)
            return unsafe (pointer.baseAddress.unsafelyUnwrapped.pointee, ivars)
        }
        
        guard let ivars = unsafe ivars else {
            return
        }
        
        defer {
            unsafe ivars.deallocate()
            _classType = classType.superclass()
        }
        
        let span = unsafe Span(_unsafeElements: UnsafeBufferPointer<Ivar>(start: ivars, count: Int(ivarsCount)))
        
        for i in unsafe span.indices {
            let ivar = unsafe span[i]
            let shouldContinue = unsafe iteration(ivar)
            guard shouldContinue else {
                return
            }
        }
    }
}

fileprivate func iterateIvars(object: AnyObject, iteration: (_ ivar: Ivar, _ name: String, _ offset: Int, _ pointer: UnsafeMutableRawPointer) -> Bool) {
    var type: AnyClass? = type(of: object)
    
    while let _type = type {
        unsafe iterateIvars(type: _type, includeSuperclass: true) { ivar in
            let name = unsafe String(cString: ivar_getName(ivar)!)
            let offset = unsafe ivar_getOffset(ivar)
            let pointer = unsafe Unmanaged
                .passUnretained(object)
                .toOpaque()
                .advanced(by: offset)
            
            return unsafe iteration(ivar, name, offset, pointer)
        }
        
        type = _getSuperclass(_type)
    }
}

fileprivate func item(from phase: UIUpdateActionPhase) -> UnsafeMutablePointer<_UIUpdateSequenceItemInternal>? {
    var result: UnsafeMutablePointer<_UIUpdateSequenceItemInternal>?
    
    unsafe iterateIvars(object: phase) { ivar, name, offset, pointer in
        guard name == "_item" else {
            return true
        }
        
        unsafe result = unsafe pointer
            .assumingMemoryBound(to: UnsafeMutablePointer<_UIUpdateSequenceItemInternal>.self)
            .pointee
        
        return false
    }
    
    return unsafe result
}

extension UIView {
    var typedStorage: _UITypedStorage {
        let ivar = unsafe class_getInstanceVariable(UIView.self, "_typedStorage")!
        let storage = unsafe Unmanaged.passUnretained(self).toOpaque()
            .advanced(by: ivar_getOffset(ivar))
            .assumingMemoryBound(to: _UITypedStorage?.self)
        if let typedStorage = unsafe storage.pointee {
            return typedStorage
        }
        let typedStorage = _UITypedStorage()
        unsafe storage.pointee = typedStorage
        return typedStorage
    }
}

/*
 [ObjectIdentifier: _UITypedStorage.BaseValue]
 _UITypedStorage.BaseValue
 -> (subclass) _UITypedStorage.(TypedValue in $186ef9d7c)<Swift.Optional<UIKit::_UICornerProvider>>
 */
fileprivate func modifyTypedStorage<T>(_ storage: AnyObject, mutation: (_ storage: inout [ObjectIdentifier: AnyObject]) -> T) -> T {
    var result: T!
    
    unsafe iterateIvars(object: storage) { ivar, name, offset, pointer in
        guard name == "storage" else {
            return true
        }
        
        let storagePointer = unsafe pointer
            .assumingMemoryBound(to: [ObjectIdentifier: AnyObject].self)
        
        result = unsafe mutation(&storagePointer.pointee)
        return false
    }
    
    return result
}

func glassBackgroundStyle(typedStorage: _UITypedStorage) -> AnyObject? {
    return modifyTypedStorage(typedStorage) { storage in
        for key in storage.keys {
            // UIKit::_UIIntelligenceLightSourceConfiguration._GlassBackgroundStyleKey
            if unsafe _mangledTypeName(unsafeBitCast(key, to: Any.Type.self)) == "So6UIViewC5UIKitE10$186ef90d8yXZ24_GlassBackgroundStyleKeyV" {
                return storage[key]
            }
        }
        
        return nil
    }
}

func getTraitsInternal(_ mutation: any UIMutableTraits) -> any UIMutableTraitsInternal {
    return unsafe unsafeBitCast(mutation, to: (any UIMutableTraitsInternal).self)
}

extension UIModalPresentationStyle {
    package static var msui_blurOverFullScreen: UIModalPresentationStyle {
        return unsafe UIModalPresentationStyle(rawValue: 8).unsafelyUnwrapped
    }
}
