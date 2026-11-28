internal import UIKit
private import CoreGraphics

extension NSAttributedString {
    final var isDynamic: Bool {
        assertUnimplemented()
    }
    
    final var updateSchedule: any TimelineSchedule {
        assertUnimplemented()
    }
    
    final func replacingLineBreakModes(_: NSLineBreakMode) -> NSAttributedString {
        assertUnimplemented()
    }
    
    struct Metrics {
        private var size: CGSize
        private let scale: CGFloat
        private var firstBaseline: CGFloat
        private var lastBaseline: CGFloat
        private var baselineAdjustment: CGFloat
        private var requestedWidth: CGFloat
        private var numberOfLines: UInt?
        private var hasTruncatedRanges: Bool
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
