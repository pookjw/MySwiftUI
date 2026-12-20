public import Foundation
public import CoreGraphics
public import QuartzCore
public import CoreText
private import _MySwiftUICoreShims

@_spi(Internal)
@objc(MySwiftUICoreGlue2)
open class CoreGlue2 : NSObject {
    @safe nonisolated(unsafe) static var shared: CoreGlue2 = _initializeMyCoreGlue2() as! CoreGlue2
    
    open func initializeTestApp() {
        fatalError("abstract")
    }
    
    open func isStatusBarHidden() -> Bool? {
        fatalError("abstract")
    }
    
    open func configureDefaultEnvironment(_ environemnt: inout EnvironmentValues) {
        fatalError("abstract")
    }
    
    open func configureEmptyEnvironment(_ environment: inout EnvironmentValues) {
        fatalError("abstract")
    }
    
    open func makeRootView(base: AnyView, rootFocusScope: Namespace.ID) -> AnyView {
        fatalError("abstract")
    }
    
    open var systemDefaultDynamicTypeSize: DynamicTypeSize {
        fatalError("abstract")
    }
    
//    open var codableAttachmentCellType: CoreGlue2.CodableAttachmentCellTypeResult {
//        fatalError("abstract")
//    }
    
//    open func linkURL(_ parameters: CoreGlue2.LinkURLParameters) -> URL? {
//        fatalError("abstract")
//    }
    
//    open func linkURL(at point: CGPoint, in size: CGSize, stringDrawing: ResolvedStyledText.StringDrawing) -> URL? {
//        assertUnimplemented()
//    }
    
    open func transformingEquivalentAttributes(_ attributedString: AttributedString) -> AttributedString {
        fatalError("abstract")
    }
    
    open func configure(textContainer: AnyObject, exclusionPaths: [Path]) {
        fatalError("abstract")
    }
    
//    open func resolveLinkHoverEffectGeometry(configuration: TextLinksHoverEffectViewConfiguration) -> TextLinksHoverEffectViewConfiguration.ResolvedGeometry {
//        fatalError("abstract")
//    }
    
//    open func resolveLinkHoverEffectGeometry(in size: CGSize, configuration: TextLinksHoverEffectViewConfiguration) -> TextLinksHoverEffectViewConfiguration.ResolvedGeometry? {
//        fatalError("abstract")
//    }
    
    open func linkHoverEffectPlatformViewType() -> CALayer.Type {
        fatalError("abstract")
    }
    
//    open func updateLinkHoverEffectPlatformLayer(_ layer: CALayer, geometry: TextLinksHoverEffectViewConfiguration.ResolvedGeometry) {
//        fatalError("abstract")
//    }
    
//    open func linksHoverEffectViewConfiguration(_ parameters: CoreGlue2.StringDrawingContextLinkHoverEffectViewParameters) -> TextLinksHoverEffectViewConfiguration? {
//        fatalError("abstract")
//    }
    
//    open func linksHoverEffectViewConfiguration(stringDrawing: ResolvedStyledText.StringDrawing) -> TextLinksHoverEffectViewConfiguration? {
//        fatalError("abstract")
//    }
    
    open func setupPlatformProperties(_ parameters: CoreGlue2.SetupPlatformPropertiesParameters) {
        fatalError("abstract")
    }
    
    open func setupPlatformProperties(_ view: AnyObject, kind: PlatformViewDefinition.ViewKind, platform: DisplayList.ViewUpdater.Platform) {
        assertUnimplemented()
    }
    
    open func setSeparatedState(_ parameters: CoreGlue2.SetSeparatedStateParameters) {
        fatalError("abstract")
    }
    
    open func setSeparatedState(
        _ separatedState: SeparatedState,
        for view: AnyObject,
        identity: _DisplayList_Identity,
        reason: DisplayList.ViewUpdater.Platform.SeparationReason,
        platform: DisplayList.ViewUpdater.Platform
    ) {
        assertUnimplemented()
    }
    
//    open func updatePerspectiveCorrectState(_ parameters: CoreGlue2.UpdatePerspectiveCorrectStateParameters) {
//        fatalError("abstract")
//    }

//    open func updatePerspectiveCorrectState(image: GraphicsImage, size: CGSize, imageLayer: CALayer) {
//        assertUnimplemented()
//    }

//    open func applyUserInfo(to userInfo: inout [String: Any], _ parameters: CoreGlue2.ApplyUserInfoParameters) {
//        fatalError("abstract")
//    }

//    open func applyUserInfo(to userInfo: inout [String: Any], identity: RemoteEffectGroupInfo.ID, on properties: RemoteEffectInfo.Properties, extraHoverDelay: Double?, extraIdleDelay: Double?) {
//        assertUnimplemented()
//    }

//    open func apply(_ parameters: CoreGlue2.ApplyEffectGroupParameters) {
//        fatalError("abstract")
//    }

//    open func apply(to effectGroup: CARemoteEffectGroup, identity: RemoteEffectGroupInfo.ID, on properties: RemoteEffectGroupInfo.Properties, extraHoverDelay: Double?, extraIdleDelay: Double?) {
//        assertUnimplemented()
//    }

//    open func effectType(_ parameters: CoreGlue2.EffectTypeParameters) -> String {
//        fatalError("abstract")
//    }

//    open func externalEffectName(for identifier: RemoteExternalEffectIdentifier) -> String {
//        fatalError("abstract")
//    }

    open func makeGlowPlatformView() -> AnyObject? {
        fatalError("abstract")
    }

//    open func updateGlowPlatformView(_ view: inout AnyObject, _ parameters: CoreGlue2.UpdatePlatformViewParameters) {
//        fatalError("abstract")
//    }

//    open func updateGlowPlatformView(_ view: inout AnyObject, effect: GlowEffectConfiguration, properties: RemoteEffectGroup.Properties, accessibilityID: Int?, identity: _DisplayList_Identity, tintColor: Color.Resolved?) {
//        assertUnimplemented()
//    }

    open func makeSummarySymbolHost(isOn: Bool, font: CTFont, foregroundColor: CGColor) -> AnyObject {
        fatalError("abstract")
    }
    
    open func platformColorProviderTag() -> any Decodable.Type {
        fatalError("abstract")
    }
    
    open func platformGradientProviderTag() -> any Decodable.Type {
        fatalError("abstract")
    }

//    open func updateImageTextAttachment(in attachment: CoreGlue2.TextAttachment, image: CoreGlue2.ResolvedImage) {
//        fatalError("abstract")
//    }
}

extension CoreGlue2 {
    public struct SetupPlatformPropertiesParameters {
        package var view: AnyObject
        package var kind: PlatformViewDefinition.ViewKind
        package var platform: DisplayList.ViewUpdater.Platform
    }
    
    public struct SetSeparatedStateParameters {
        package var state: SeparatedState
        package var view: AnyObject
        package var identity: _DisplayList_Identity
        package var reason: DisplayList.ViewUpdater.Platform.SeparationReason
        package var platform: DisplayList.ViewUpdater.Platform
    }

}
