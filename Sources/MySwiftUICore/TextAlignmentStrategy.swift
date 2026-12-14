// 8E36682D53697E2727026F5BB0D40D34
internal import UIFoundation
private import Foundation

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text {
    public struct AlignmentStrategy : Hashable, Sendable {
        package private(set) var storage: Text.AlignmentStrategy.Storage?
        
        public static let layoutBased = Text.AlignmentStrategy(storage: .layoutBased)
        public static let writingDirectionBased = Text.AlignmentStrategy(storage: .writingDirectionBased)
        public static let `default` = Text.AlignmentStrategy(storage: nil)
        
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
extension Text.AlignmentStrategy {
    package enum Storage : Hashable, Sendable {
        case layoutBased
        case writingDirectionBased
    }
    
    package struct EnvironmentKey : BridgedEnvironmentKey {
        package static var defaultValue: Text.AlignmentStrategy {
            return .default
        }
    }
}

extension EnvironmentValues {
    var textAlignment: Text.AlignmentStrategy {
        get {
            return self[Text.AlignmentStrategy.EnvironmentKey.self]
        }
        set {
            self[Text.AlignmentStrategy.EnvironmentKey.self] = newValue
        }
    }
}

extension NSParagraphStyle {
    func textAlignment(for layoutDirection: LayoutDirection) -> TextAlignment? {
        guard let textAlignment else {
            return nil
        }
        
        switch textAlignment {
        case .left:
            return (layoutDirection != .rightToLeft) ? .leading : .trailing
        case .center:
            return .center
        case .right:
            return (layoutDirection == .leftToRight) ? .trailing : .leading
        @unknown default:
            return nil
        }
    }
    
    fileprivate var textAlignment: AttributedString.TextAlignment? {
        switch self.horizontalAlignment() {
        case .leading:
            // <+136>
            switch self.baseWritingDirection {
            case .natural:
                return nil
            case .leftToRight:
                return .left
            case .rightToLeft:
                return .right
            @unknown default:
                return nil
            }
        case .trailing:
            // <+84>
            switch self.baseWritingDirection {
            case .natural:
                return nil
            case .leftToRight:
                return .right
            case .rightToLeft:
                return .left
            @unknown default:
                return nil
            }
        case .left:
            // <+60>
            return .left
        case .right:
            // <+216>
            return .right
        case .center:
            // <+124>
            return .center
        @unknown default:
            return nil
        }
    }
}
