// F00DE100DEB1EA63E29A46C946A53E51
private import _MySwiftUICoreShims
private import _SwiftPrivate

package enum ViewStyleRegistry : Sendable {
    package static func registerOverrides(_ overrides: ViewStyleOverrides, for idiom: ViewStyleRegistry.InterfaceIdiom) {
        if var existing = unsafe registries[idiom.idiom] {
            existing.merge(with: overrides)
            unsafe registries[idiom.idiom] = existing
        } else {
            unsafe registries[idiom.idiom] = overrides
        }
    }
    
    package static func overrides(for idiom: ViewStyleRegistry.InterfaceIdiom) -> ViewStyleOverrides {
        return unsafe registries[idiom.idiom] ?? fallbackOverrides
    }
    
    nonisolated(unsafe) static var registries: [AnyInterfaceIdiom: ViewStyleOverrides] = [:]
    nonisolated(unsafe) static var fallbackOverrides = ViewStyleOverrides()
}

extension ViewStyleRegistry {
    package struct InterfaceIdiom : Sendable {
        package let idiom: AnyInterfaceIdiom
        
        package init(idiom: AnyInterfaceIdiom) {
            self.idiom = idiom
        }
        
        package static let carPlay = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .carPlay))
        package static let clarityUI = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .clarityUI))
        package static let complication = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .complication))
        package static let mac = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .mac))
        package static let macCatalyst = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .macCatalyst))
        package static let phone = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .phone))
        package static let pad = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .pad))
        package static let tv = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .tv))
        package static let touchBar = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .touchBar))
        package static let watch = ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .watch))
        package static var vision: ViewStyleRegistry.InterfaceIdiom {
            get { ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .vision)) }
            set {}
        }
        package static var reality: ViewStyleRegistry.InterfaceIdiom {
            get { ViewStyleRegistry.InterfaceIdiom(idiom: AnyInterfaceIdiom(idiom: .vision)) }
            set {}
        }
    }
}

package struct ViewStyleOverrides : Sendable {
    package var registeredStyles: [ObjectIdentifier: Any.Type] = [:]
    package var registeredStyleOverrides: [ObjectIdentifier: Any.Type] = [:]
    package var registeredStyleWriterOverrides: [ObjectIdentifier: Any.Type] = [:]
    
    package init() {}
    
    func registerStyleOverride<T, U : StyleModifier>(_: U.Type, style: T.Type) where U.Style : AnyDefaultStyle {
        assertUnimplemented()
    }
    
    package func register(in inputs: inout _ViewInputs) {
        let defaultStyleModifierProtocolDescriptor = unsafe _defaultStyleModifierProtocolDescriptor()
        registeredStyles
            .forEach { key, value in
                guard let conformance = unsafe swift_conformsToProtocol(value, defaultStyleModifierProtocolDescriptor) else {
                    return
                }
                
                unsafe unsafeBitCast((value, conformance), to: (any DefaultStyleModifier.Type).self).registerDefaultStyle(in: &inputs)
            }
        
        let styleOverrideModifierProtocolDescriptor = unsafe _styleOverrideModifierProtocolDescriptor()
        registeredStyleOverrides
            .forEach { key, value in
                guard let conformance = unsafe swift_conformsToProtocol(value, styleOverrideModifierProtocolDescriptor) else {
                    return
                }
                
                unsafe unsafeBitCast((value, conformance), to: (any StyleOverrideModifier.Type).self).injectStyleOverride(in: &inputs)
            }
        
        registeredStyleWriterOverrides
            .forEach { key, value in
                guard let conformance = unsafe swift_conformsToProtocol(value, _styleWriterOverrideModifierProtocolDescriptor()) else {
                    return
                }
                
                unsafe unsafeBitCast((value, conformance), to: (any StyleWriterOverrideModifier.Type).self).injectStyleOverride(in: &inputs)
            }
    }
    
    func registerDefaultStyle(_: Any.Type?, in: inout _ViewInputs) {
        assertUnimplemented()
    }
    
    func registerStyleOverride(_: Any.Type?, in: inout _ViewInputs) {
        assertUnimplemented()
    }
    
    func registerStyleWriterOverride(_: Any.Type?, in: inout _ViewInputs) {
        assertUnimplemented()
    }
    
    fileprivate mutating func merge(with: ViewStyleOverrides) {
        assertUnimplemented()
    }
    
    package mutating func registerStyleOverride<T, U : StyleModifier>(_: U.Type, style: T.Type) where U.Style : AnyDefaultStyle {
        registeredStyleOverrides[ObjectIdentifier(T.self)] = AnyStyleOverrideModifier<U, T>.self
    }
}

package protocol AnyDefaultStyle {
    init()
}

protocol DefaultStyleModifier : StyleModifier where Style : AnyDefaultStyle {
}

extension DefaultStyleModifier {
    nonisolated static func registerDefaultStyle(in: inout _ViewInputs) {
        assertUnimplemented()
    }
}

protocol StyleOverrideModifier : DefaultStyleModifier {
    associatedtype OriginalStyle
    associatedtype OverrideStyleModifier : StyleModifier
    nonisolated static func injectStyleOverride(in: inout _ViewInputs)
}

fileprivate struct AnyStyleOverrideModifier<Modifier : StyleModifier, Original> : StyleOverrideModifier where Modifier.Style : AnyDefaultStyle {
    typealias OriginalStyle = Original
    typealias OverrideStyleModifier = Modifier

    var style: Modifier.Style
    @safe private nonisolated(unsafe) let styleModifier: Modifier

    init(style: Modifier.Style) {
        assertUnimplemented()
    }

    nonisolated func styleBody(configuration: Modifier.StyleConfiguration) -> some View {
        self.styleModifier.styleBody(configuration: configuration)
    }
}

extension StyleOverrideModifier {
    nonisolated static func injectStyleOverride(in inputs: inout _ViewInputs) {
        assertUnimplemented()
    }
}

protocol StyleWriterOverrideModifier : AnyDefaultStyle {
    associatedtype OriginalStyle
    associatedtype StyleOverride
    
    static func injectStyleOverride(in: inout _ViewInputs)
    // TODO
}

extension StyleWriterOverrideModifier {
    nonisolated static func injectStyleOverride<T : ViewInputPredicate>(in: inout _ViewInputs, requiring: T.Type) {
        assertUnimplemented()
    }
}

protocol DefaultStyleModifierTypeVisitor {
    // TODO
}

fileprivate struct RegisterDefaultStyleVisitor {
    // TODO
}
