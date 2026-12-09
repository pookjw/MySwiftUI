// CE8713EF1F659E3933681417E097F9F6
@_spi(Internal) internal import MySwiftUICore
internal import Foundation
internal import CoreText
internal import QuartzCore
private import _UIKitPrivate
private import CoreRE
private import _MySwiftUIShims

@_objcRuntimeName(MySwiftUIGlue2) final class MySwiftUIGlue2 : CoreGlue2 {
    override func initializeTestApp() {
        assertUnimplemented()
    }
    
    override func isStatusBarHidden() -> Bool? {
        assertUnimplemented()
    }
    
    override func configureDefaultEnvironment(_ environment: inout EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func configureEmptyEnvironment(_ environment: inout EnvironmentValues) {
        assertUnimplemented()
    }
    
    override func makeRootView(base: AnyView, rootFocusScope: Namespace.ID) -> AnyView {
        assertUnimplemented()
    }
    
    override var systemDefaultDynamicTypeSize: DynamicTypeSize {
        let sizeCategory = _UIApplicationDefaultContentSizeCategory()
        
        if let size = DynamicTypeSize(uiSizeCategory: sizeCategory) {
            return size
        }
        
        return .large
    }
    
//    override var codableAttachmentCellType: CoreGlue2.CodableAttachmentCellTypeResult {
//        assertUnimplemented()
//    }
    
//    override func linkURL(_ parameters: CoreGlue2.LinkURLParameters) -> URL? {
//        assertUnimplemented()
//    }
    
    override func transformingEquivalentAttributes(_ attributedString: AttributedString) -> AttributedString {
        return attributedString.transformingUIKitAttributedForSwiftUI()
    }
    
    override func configure(textContainer: AnyObject, exclusionPaths: [Path]) {
        assertUnimplemented()
    }
    
//    override func resolveLinkHoverEffectGeometry(in size: CGSize, configuration: TextLinksHoverEffectViewConfiguration) -> TextLinksHoverEffectViewConfiguration.ResolvedGeometry? {
//        assertUnimplemented()
//    }
    
    override func linkHoverEffectPlatformViewType() -> CALayer.Type {
        assertUnimplemented()
    }
    
//    override func updateLinkHoverEffectPlatformLayer(_ layer: CALayer, geometry: TextLinksHoverEffectViewConfiguration.ResolvedGeometry) {
//        assertUnimplemented()
//    }
    
//    override func linksHoverEffectViewConfiguration(_ parameters: CoreGlue2.StringDrawingContextLinkHoverEffectViewParameters) -> TextLinksHoverEffectViewConfiguration? {
//        assertUnimplemented()
//    }
    
//    override func updatePerspectiveCorrectState(_ parameters: CoreGlue2.UpdatePerspectiveCorrectStateParameters) {
//        assertUnimplemented()
//    }
    
//    override func applyUserInfo(to userInfo: inout [String: Any], _ parameters: CoreGlue2.ApplyUserInfoParameters) {
//        assertUnimplemented()
//    }
    
//    override func apply(_ parameters: CoreGlue2.ApplyEffectGroupParameters) {
//        assertUnimplemented()
//    }
    
//    override func effectType(_ parameters: CoreGlue2.EffectTypeParameters) -> String {
//        assertUnimplemented()
//    }
    
    override func makeGlowPlatformView() -> AnyObject? {
        assertUnimplemented()
    }
    
//    override func updateGlowPlatformView(_ view: inout AnyObject, _ parameters: CoreGlue2.UpdatePlatformViewParameters) {
//        assertUnimplemented()
//    }
    
    override func makeSummarySymbolHost(isOn: Bool, font: CTFont, foregroundColor: CGColor) -> AnyObject {
        assertUnimplemented()
    }
    
    override func platformColorProviderTag() -> any Decodable.Type {
        assertUnimplemented()
    }
    
    override func platformGradientProviderTag() -> any Decodable.Type {
        assertUnimplemented()
    }
    
//    override func updateImageTextAttachment(in attachment: CoreGlue2.TextAttachment, image: CoreGlue2.ResolvedImage) {
//        assertUnimplemented()
//    }
    
    override func setupPlatformProperties(_ parameters: CoreGlue2.SetupPlatformPropertiesParameters) {
        _setupPlatformProperties(parameters.view, kind: parameters.kind, platform: parameters.platform)
    }
    
    override func setSeparatedState(_ parameters: CoreGlue2.SetSeparatedStateParameters) {
        // parameters -> x0 -> x20
        // <+316>
        // x27
        let state = parameters.state
        // x23
        let view = unsafeBitCast(parameters.view, to: UIView.self)
        // x29 - 0x90
        let identity = parameters.identity
        // x21/x28
        let reason = parameters.reason
        // x29 - 0x68
        let platform = parameters.platform
        // w22
        let separatedState = SeparatedState.separated
        // w24
        let requestState: _UIViewSeparatedState
        switch state {
        case .none:
            // <+424>
            requestState = .none
        case .tracked:
            // <+476>
            requestState = .tracked
        case .separated:
            // <+492>
            requestState = .separated
        }
        
        // <+500>
        view._request(requestState, withReason: _UIViewSeparatedStateRequestReason(rawValue: reason.rawValue))
        
        // <+548>
        // separatedState -> w22 -> x19
        if
            state == separatedState,
            let reEntity = view._reEntity,
            let componentType = CoreRE::Component.ClassPtr.selectableSceneContentIdentifier
        {
            // <+672>
            let component = reEntity.getOrAddComponent(ofType: componentType)
            component.selectableSceneContentIdentifier_identifier = identity.value
            // <+708>
        } else {
            // <+708>
        }
        
        // <+708>
    }
}

extension MySwiftUIGlue2 {
    fileprivate func _setupPlatformProperties(_ view: AnyObject, kind: PlatformViewDefinition.ViewKind, platform: DisplayList.ViewUpdater.Platform) {
        guard
            case .drawing = kind,
            let casted = view as? CGDrawingView
                else {
            return
        }
        
        let technique_1 = RenderingTechnique.defaultTextValue
        let technique_2 = RenderingTechnique.perspectiveCorrect
        
        casted._usesPerspectiveCorrectRendering = (technique_1 == technique_2)
    }
}
