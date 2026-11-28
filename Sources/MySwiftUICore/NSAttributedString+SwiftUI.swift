internal import Foundation
private import CoreGraphics

extension NSAttributedString {
    final var isDynamic: Bool {
        assertUnimplemented()
    }
    
    final var updateSchedule: any TimelineSchedule {
        assertUnimplemented()
    }
    
    struct Metrics {
        // TODO
    }
    
    struct EncodedFontMetrics {
        private var capHeight: CGFloat
        private var ascender: CGFloat
        private var descender: CGFloat
        private var leading: CGFloat
        private var outsets: EdgeInsets
    }
}

extension NSMutableAttributedString {
    final func setUpdateSchedule(_ schedule: (any TimelineSchedule)?) {
        assertUnimplemented()
    }
}

extension NSAttributedString.Key {
    static var updateSchedule: NSAttributedString.Key {
        assertUnimplemented()
    }
}
