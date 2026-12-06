// 45A852A73BEF313599F8AEDEA4BAAE07
public import Foundation
public import CoreText

extension EnvironmentValues {
    @available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
    public var lineHeight: AttributedString.LineHeight? {
        get {
            return self[EnvironmentValues.__Key_lineHeight.self]
        }
        set {
            self[EnvironmentValues.__Key_lineHeight.self] = newValue
        }
    }
    
    // TODO: Entry Macro
    fileprivate struct __Key_lineHeight : EnvironmentKey {
        static var defaultValue: AttributedString.LineHeight? {
            return nil
        }
    }
}
