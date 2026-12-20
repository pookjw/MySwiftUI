@_spi(Internal) public struct GestureCategory : RawRepresentable {
    package static var magnify: GestureCategory { return GestureCategory(rawValue: 1 << 0) }
    package static var rotate: GestureCategory { return GestureCategory(rawValue: 1 << 1) }
    package static var drag: GestureCategory { return GestureCategory(rawValue: 1 << 2) }
    package static var select: GestureCategory { return GestureCategory(rawValue: 1 << 3) }
    package static var longPress: GestureCategory { return GestureCategory(rawValue: 1 << 4) }
    package static var windowDrag: GestureCategory { return GestureCategory(rawValue: 1 << 5) }
    
    @_spi(Internal) public let rawValue: Int
    
    @_spi(Internal) public init(rawValue: Int) {
        self.rawValue = rawValue
    }
}

extension GestureCategory {
    package static var defaultValue: GestureCategory { return GestureCategory(rawValue: 0) }
}

extension GestureCategory {
    package struct Key : PreferenceKey {
        package static var _includesRemovedValues: Bool {
            assertUnimplemented()
        }
        
        package static var defaultValue: GestureCategory { return GestureCategory.defaultValue }
        
        package static func reduce(value: inout GestureCategory, nextValue: () -> GestureCategory) {
            let next = nextValue()
            value = GestureCategory(rawValue: (value.rawValue | next.rawValue))
        }
    }
}

extension GestureCategory : OptionSet {}
