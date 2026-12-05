package enum AccessibilityCore {
    package struct TextResolutionOptions : OptionSet {
        static var includeResolvables: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 1 << 0)
        }
        
        static var includeDefaultAttributes: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 1 << 1)
        }
        
        static var updateResolvables: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 1 << 2)
        }
        
        static var resolveSuffix: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 1 << 3)
        }
        
        static var includeLinks: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 1 << 4)
        }
        
        static var defaultPlainText: AccessibilityCore.TextResolutionOptions {
            return AccessibilityCore.TextResolutionOptions(rawValue: 0)
        }
        
        static let defaultAttributedText: AccessibilityCore.TextResolutionOptions = [.includeDefaultAttributes, .updateResolvables]
        
        package var rawValue: UInt32
        
        package init(rawValue: UInt32) {
            self.rawValue = rawValue
        }
        
        func inserting(_ options: AccessibilityCore.TextResolutionOptions) -> AccessibilityCore.TextResolutionOptions {
            return self.union(options)
        }
        
        func removing(_ options: AccessibilityCore.TextResolutionOptions) -> AccessibilityCore.TextResolutionOptions {
            return self.subtracting(options)
        }
    }
}
