// 0B075DB77A31A3DA949C6F4F810CBA16
internal import CoreGraphics

struct TextShape {
    private var exclusion: TextShape.Exclusion?
    
    @inline(always) // 원래 없음
    var hasExclusion: Bool {
        return self.exclusion != nil
    }
}

extension TextShape {
    struct Resolved {
        private var boundsSize: CGSize
        private var kind: TextShape.Resolved.Kind
        
        init() {
            self.boundsSize = .zero
            self.kind = .bounds
        }
        
        init(boundsSize: CGSize, kind: TextShape.Resolved.Kind) {
            self.boundsSize = boundsSize
            self.kind = kind
        }
    }
    
    fileprivate enum Exclusion {
        case excludeTop(HorizontalEdge, CGSize)
    }
}

extension TextShape.Resolved {
    enum Kind {
        case excludeTop(AbsoluteEdge, CGSize) // 0, 1, 2, 3
        case bounds // 4
    }
}
