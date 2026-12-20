package import UIKit
private import ObjectiveC.runtime
private import ObjectiveC.message
internal import _UIKitPrivate
@_spi(Internal) internal import MySwiftUICore
internal import DesignLibrary
#if SwiftUICompatibility
private import SwiftUI
private import _SwiftPrivate
internal import _SwiftUICorePrivate
#endif
private import _MySwiftUICoreShims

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

enum _GlassBackgroundStyle : Hashable {
    case glass(GlassMaterialProvider.ResolvedStyle?)
    case unspecified
    case solidColor
}

extension UIMutableTraitsInternal {
    var resolvedProvider: GlassMaterialProvider.ResolvedStyleProvider? {
        get {
#if SwiftUICompatibility
            if let object = self._object(forTraitToken: ResolvedProviderTraitToken()!) {
                return castToResolvedStyleProvider(object)
            } else {
                return nil
            }
#else
#error("TODO")
#endif
        }
        set {
#if SwiftUICompatibility
            let token = ResolvedProviderTraitToken()!
            
            if let newValue {
                guard let object = self._object(forTraitToken: token) else {
                    fatalError()
                }
                
                let boxClass: AnyClass = type(of: object as AnyObject)
                var valueOffset: Int?
                
                unsafe _forEachField(of: boxClass, options: [.classType]) { name, offset, type, _ in
                    if unsafe String(cString: name) == "value", type == GlassMaterialProvider.ResolvedStyleProvider.self {
                        valueOffset = offset
                        return false
                    }
                    
                    return true
                }
                
                guard let valueOffset else {
                    fatalError()
                }
                
                let box = (boxClass as AnyObject).alloc()
                
                unsafe Unmanaged.passUnretained(box).toOpaque()
                    .advanced(by: valueOffset)
                    .assumingMemoryBound(to: GlassMaterialProvider.ResolvedStyleProvider.self)
                    .initialize(to: newValue)
                
                var superInfo = unsafe objc_super(receiver: Unmanaged.passRetained(box), super_class: boxClass)
                let sendSuper = unsafe unsafeBitCast(msui_objc_msgSendSuper2(), to: (@convention(c) (UnsafePointer<objc_super>, Selector) -> Unmanaged<AnyObject>).self)
                let initializedBox = unsafe sendSuper(&superInfo, #selector(NSObject.init)).takeRetainedValue()
                
                self._setObject(initializedBox, forTraitToken: token)
            } else {
                self._setObject(nil, forTraitToken: token)
            }
#else
#error("TODO")
#endif
        }
    }
    
    var glassPocketContainer: GlassMaterialProvider.Pocket? {
        get {
#if SwiftUICompatibility
            if let object = self._object(forTraitToken: GlassPocketContainerToken()!) {
                return castToGlassPocketContainer(object)
            } else {
                return nil
            }
#else
#error("TODO")
#endif
        }
        set {
#if SwiftUICompatibility
            let token = GlassPocketContainerToken()!
            
            if let newValue {
                guard let object = self._object(forTraitToken: token) else {
                    fatalError()
                }
                
                let boxClass: AnyClass = type(of: object as AnyObject)
                var valueOffset: Int?
                
                unsafe _forEachField(of: boxClass, options: [.classType]) { name, offset, type, _ in
                    if unsafe String(cString: name) == "value", type == GlassMaterialProvider.Pocket.self {
                        valueOffset = offset
                        return false
                    }
                    
                    return true
                }
                
                guard let valueOffset else {
                    fatalError()
                }
                
                let box = (boxClass as AnyObject).alloc()
                
                unsafe Unmanaged.passUnretained(box).toOpaque()
                    .advanced(by: valueOffset)
                    .assumingMemoryBound(to: GlassMaterialProvider.Pocket.self)
                    .initialize(to: newValue)
                
                var superInfo = unsafe objc_super(receiver: Unmanaged.passRetained(box), super_class: boxClass)
                let sendSuper = unsafe unsafeBitCast(msui_objc_msgSendSuper2(), to: (@convention(c) (UnsafePointer<objc_super>, Selector) -> Unmanaged<AnyObject>).self)
                let initializedBox = unsafe sendSuper(&superInfo, #selector(NSObject.init)).takeRetainedValue()
                
                self._setObject(initializedBox, forTraitToken: token)
            } else {
                self._setObject(nil, forTraitToken: token)
            }
#else
#error("TODO")
#endif
        }
    }
    
    var glassFrost: _Glass.Frost {
        get {
            let glassFrostValue = self._value(forNSIntegerTraitToken: GlassFrostToken()!)
            if glassFrostValue == 2 {
                return .none
            } else if glassFrostValue == 1 {
                return .reduced
            } else {
                return .automatic
            }
        }
        set {
            let glassFrostValue: Int
            switch newValue {
            case .reduced:
                glassFrostValue = 1
            case .none:
                glassFrostValue = 2
            default:
                glassFrostValue = 0
            }
            
            self._setNSIntegerValue(glassFrostValue, forTraitToken: GlassFrostToken()!)
        }
    }
    
    var materialBackdropContext: AnyObject? {
        get {
#if SwiftUICompatibility
            return self._object(forTraitToken: MaterialBackdropContextTraitToken()!) as AnyObject?
#else
#error("TODO")
#endif
        }
        set {
#if SwiftUICompatibility
            self._setObject(newValue, forTraitToken: MaterialBackdropContextTraitToken()!)
#else
#error("TODO")
#endif
        }
    }
}

extension UITraitCollection {
    var glassBackgroundStyle: _GlassBackgroundStyle? {
        get {
#if SwiftUICompatibility
            if let object = self._object(forTraitToken: GlassBackgroundStyleToken()!) {
                return castToGlassBackgroundStyle(object)
            } else {
                return nil
            }
#else
#error("TODO")
#endif
        }
        set {
            guard let newValue else {
                fatalError()
            }
            
            func setStyle<T : _UICustomRawRepresentableTraitDefinition>(_ trait: T.Type) {
                let style = unsafe unsafeBitCast(newValue, to: T.Value.self)
                self._setObject(trait._customRawValue(for: style), forTraitToken: GlassBackgroundStyleToken()!)
            }
            
            let trait = _typeByName("5UIKit26_GlassBackgroundStyleTraitV") as! any _UICustomRawRepresentableTraitDefinition.Type
            
            setStyle(trait)
        }
    }
}

extension UIMutableTraits {
    var glassBackgroundStyle: _GlassBackgroundStyle? {
        get {
#if SwiftUICompatibility
            func getStyle<T : _UICustomRawRepresentableTraitDefinition>(_ trait: T.Type) -> _GlassBackgroundStyle? {
                return castToGlassBackgroundStyle(self[trait])
            }
            
            let trait = _typeByName("5UIKit26_GlassBackgroundStyleTraitV") as! any _UICustomRawRepresentableTraitDefinition.Type
            
            return getStyle(trait)
#else
#error("TODO")
#endif
        }
        set {
            guard let newValue else {
                fatalError()
            }
            
            func setStyle<T : _UICustomRawRepresentableTraitDefinition>(_ trait: T.Type) {
                self[trait] = unsafe unsafeBitCast(newValue, to: T.Value.self)
            }
            
            let trait = _typeByName("5UIKit26_GlassBackgroundStyleTraitV") as! any _UICustomRawRepresentableTraitDefinition.Type
            
            setStyle(trait)
        }
    }
}

#if SwiftUICompatibility

func castToResolvedStyleProvider(_ provider: Any) -> GlassMaterialProvider.ResolvedStyleProvider? {
    if type(of: provider) == GlassMaterialProvider.ResolvedStyleProvider.self {
        return withUnsafePointer(to: provider) { providerPointer in
            return withUnsafeTemporaryAllocation(of: GlassMaterialProvider.ResolvedStyleProvider.self, capacity: 1) { resultPointer in
                let success = unsafe swift_dynamicCast(
                    resultPointer.baseAddress.unsafelyUnwrapped,
                    providerPointer,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(Any.self)))!,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(GlassMaterialProvider.ResolvedStyleProvider.self)))!,
                    0
                )
                
                guard success else {
                    return nil
                }
                
                return unsafe resultPointer.baseAddress.unsafelyUnwrapped.move()
            }
        }
    } else if let object = provider as? NSObject, let value = Mirror(reflecting: object).descendant("value") {
        return castToResolvedStyleProvider(value)
    } else {
        return nil
    }
}

func castToGlassPocketContainer(_ pocket: Any) -> GlassMaterialProvider.Pocket? {
    if type(of: pocket) == GlassMaterialProvider.Pocket.self {
        return withUnsafePointer(to: pocket) { pocketPointer in
            return withUnsafeTemporaryAllocation(of: GlassMaterialProvider.Pocket.self, capacity: 1) { resultPointer in
                let success = unsafe swift_dynamicCast(
                    resultPointer.baseAddress.unsafelyUnwrapped,
                    pocketPointer,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(Any.self)))!,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(GlassMaterialProvider.Pocket.self)))!,
                    0
                )
                
                guard success else {
                    return nil
                }
                
                return unsafe resultPointer.baseAddress.unsafelyUnwrapped.move()
            }
        }
    } else if let object = pocket as? NSObject, let value = Mirror(reflecting: object).descendant("value") {
        return castToGlassPocketContainer(value)
    } else {
        return nil
    }
}

func castToGlassBackgroundStyle(_ style: Any) -> _GlassBackgroundStyle? {
    if type(of: style) == _typeByName("5UIKit21_GlassBackgroundStyleO")! {
        return withUnsafePointer(to: style) { stylePointer in
            return withUnsafeTemporaryAllocation(of: _GlassBackgroundStyle.self, capacity: 1) { resultPointer in
                let success = unsafe swift_dynamicCast(
                    resultPointer.baseAddress.unsafelyUnwrapped,
                    stylePointer,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(Any.self)))!,
                    UnsafeRawPointer(bitPattern: UInt(bitPattern: ObjectIdentifier(_typeByName("5UIKit21_GlassBackgroundStyleO")!)))!,
                    0
                )
                
                assert(success)
                
                return unsafe resultPointer.baseAddress.unsafelyUnwrapped.move()
            }
        }
    } else if let object = style as? NSObject {
        let value = Mirror(reflecting: object).descendant("value")!
        return castToGlassBackgroundStyle(value)
    } else {
        return nil
    }
}

@_silgen_name("swift_dynamicCast")
fileprivate func swift_dynamicCast(
    _ dest: UnsafeRawPointer,
    _ src: UnsafeRawPointer,
    _ srcMetadata: UnsafeRawPointer,
    _ dstMetadata: UnsafeRawPointer,
    _ flags: UInt
) -> Bool

func modifyMaterialBackdropContext<T>(_ context: AnyObject, mutation: (_ flags: inout UInt8, _ proxy: inout _SwiftUICorePrivate::MaterialBackdropProxy?) -> T) -> T {
    assert(_typeByName("5UIKit23MaterialBackdropContextC")! == type(of: context))
    
    var flagsOffset: Int!
    var proxyOffset: Int!
    
    unsafe _forEachField(of: _typeByName("5UIKit23MaterialBackdropContextC")!, options: [.classType]) { name, offset, type, kind in
        if unsafe String(cString: name) == "flags" {
            flagsOffset = offset
        } else if unsafe String(cString: name) == "proxy" {
            proxyOffset = offset
        }
        
        return (flagsOffset == nil) || (proxyOffset == nil)
    }
    
    let base = unsafe Unmanaged.passUnretained(context).toOpaque()
    
    let flags = unsafe base
        .advanced(by: flagsOffset)
        .assumingMemoryBound(to: UInt8.self)
    
    let proxy = unsafe base
        .advanced(by: proxyOffset)
        .assumingMemoryBound(to: _SwiftUICorePrivate::MaterialBackdropProxy?.self)
    
    return unsafe mutation(&flags.pointee, &proxy.pointee)
}

func makeMaterialBackdropContext(flags: UInt8, proxy: _SwiftUICorePrivate::MaterialBackdropProxy?) -> AnyObject {
    let contextClass: AnyClass = unsafe objc_lookUpClass("_TtC5UIKit23MaterialBackdropContext")!
    let object = (contextClass as AnyObject).alloc()
    
    var flagsOffset: Int!
    var proxyOffset: Int!
    
    unsafe _forEachField(of: _typeByName("5UIKit23MaterialBackdropContextC")!, options: [.classType]) { name, offset, type, kind in
        if unsafe String(cString: name) == "flags" {
            flagsOffset = offset
        } else if unsafe String(cString: name) == "proxy" {
            proxyOffset = offset
        }
        
        return (flagsOffset == nil) || (proxyOffset == nil)
    }
    
    let base = unsafe Unmanaged.passUnretained(object).toOpaque()
    
    unsafe base
        .advanced(by: flagsOffset)
        .assumingMemoryBound(to: UInt8.self)
        .initialize(to: flags)
    
    unsafe base
        .advanced(by: proxyOffset)
        .assumingMemoryBound(to: _SwiftUICorePrivate::MaterialBackdropProxy?.self)
        .initialize(to: proxy)
    
    var superInfo = unsafe objc_super(receiver: Unmanaged.passRetained(object), super_class: contextClass)
    let sendSuper = unsafe unsafeBitCast(msui_objc_msgSendSuper2(), to: (@convention(c) (UnsafePointer<objc_super>, Selector) -> Unmanaged<AnyObject>).self)
    
    return unsafe sendSuper(&superInfo, #selector(NSObject.init)).takeRetainedValue()
}

#endif

fileprivate final class PrivateSelectors {
    @objc(alloc) func alloc() -> AnyObject {
        fatalError()
    }
}
