public import MySwiftUICore
public import UIKit

extension DynamicTypeSize {
    init?(uiSizeCategory: UIContentSizeCategory) {
        assertUnimplemented()
    }
    
    @available(iOS 15.0, tvOS 15.0, *)
    @available(macOS, unavailable)
    @available(watchOS, unavailable)
    public init?(_ uiSizeCategory: UIContentSizeCategory) {
        assertUnimplemented()
    }
}
