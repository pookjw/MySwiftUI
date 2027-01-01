// 96A6D9E0D6EA43C386EBC45EDA3A548B

package enum AccessibilityImageLabel {
    case text(Text)
    case systemSymbol(String)
}

extension AccessibilityImageLabel {
    fileprivate final class SystemSymbolTextStorage {
        private var symbolName: String
        
        init() {
            assertUnimplemented()
        }
    }
}
