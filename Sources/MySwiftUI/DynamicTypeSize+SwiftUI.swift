public import MySwiftUICore
public import UIKit

extension DynamicTypeSize {
    init?(uiSizeCategory: UIContentSizeCategory) {
        if uiSizeCategory == .extraSmall {
            self = .xSmall
        } else if uiSizeCategory == .small {
            self = .small
        } else if uiSizeCategory == .medium {
            self = .medium
        } else if uiSizeCategory == .large {
            self = .large
        } else if uiSizeCategory == .extraLarge {
            self = .xLarge
        } else if uiSizeCategory == .extraExtraLarge {
            self = .xxLarge
        } else if uiSizeCategory == .extraExtraExtraLarge {
            self = .xxxLarge
        } else if uiSizeCategory == .accessibilityMedium {
            self = .accessibility1
        } else if uiSizeCategory == .accessibilityLarge {
            self = .accessibility2
        } else if uiSizeCategory == .accessibilityExtraLarge {
            self = .accessibility3
        } else if uiSizeCategory == .accessibilityExtraExtraLarge {
            self = .accessibility4
        } else if uiSizeCategory == .accessibilityExtraExtraExtraLarge {
            self = .accessibility5
        } else {
            return nil
        }
    }
    
    @available(iOS 15.0, tvOS 15.0, *)
    @available(macOS, unavailable)
    @available(watchOS, unavailable)
    public init?(_ uiSizeCategory: UIContentSizeCategory) {
        self.init(uiSizeCategory: uiSizeCategory)
    }
}
