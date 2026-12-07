internal import UIKit
internal import MySwiftUICore

struct SwiftUIResolvedTextProvider : ResolvedTextProvider {
    static func defaultLinkColor(for environment: EnvironmentValues) -> Color {
        if environment.isVisionEnabled {
            return Color(_platformColor: UIColor.link, definition: UIKitPlatformColorDefinition.self)
        } else {
            return .accentColor
        }
    }
    
    static func updateWidgetTextAttachment(_ attachment: NSTextAttachment, namedImage: Image.NamedResolved) {
        assertUnimplemented()
    }
}
