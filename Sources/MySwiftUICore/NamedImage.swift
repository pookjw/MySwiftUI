internal import Foundation

enum NamedImage {
    struct BitmapKey : Equatable {
        // TODO

        static func == (lhs: Self, rhs: Self) -> Bool {
            assertUnimplemented()
        }
    }
    
    enum Key : Equatable {
        case bitmap(NamedImage.BitmapKey)
        case uuid(UUID)
    }
}
