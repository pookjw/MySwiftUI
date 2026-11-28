// 0B075DB77A31A3DA949C6F4F810CBA16
private import CoreGraphics

struct TextShape {
    private var exclusion: TextShape.Exclusion?
}

extension TextShape {
    fileprivate enum Exclusion {
        case excludeTop(HorizontalEdge, CGSize)
    }
}
