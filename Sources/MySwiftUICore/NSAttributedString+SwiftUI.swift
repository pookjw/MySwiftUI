// 68D51D45BC7225E72FB030F887E5A492
internal import UIKit
private import CoreGraphics
private import UIFoundation

extension NSAttributedString {
    @safe fileprivate static nonisolated(unsafe) let emptyString = NSAttributedString()
    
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
    
    struct MetricsCache {
        private(set) var kitCache: AnyObject? // 0x0
        let string: NSAttributedString // 0x8
        let lineLimit: Int? // 0x10
        let lowerLineLimit: Int? // 0x20
        let minScaleFactor: CGFloat // 0x30
        let bodyHeadOutdent: CGFloat // 0x38
        let pixelLength: CGFloat // 0x40
        let widthIsFlexible: Bool // 0x48
        let drawWithRequestedWidth: Bool // 0x49
        let isCollapsible: Bool // 0x4a
        private(set) var entries: [(CGSize, NSAttributedString.Metrics)] // 0x50
        
        fileprivate func findMetrics(requestedSize: CGSize, wantsNumberOfLineFragments: Bool) -> NSAttributedString.Metrics? {
            assertUnimplemented()
        }
        
        func metrics(requestedSize: CGSize, layoutMargins: EdgeInsets, wantsNumberOfLineFragments: Bool, context: TextDrawingContext) -> NSAttributedString.Metrics {
            assertUnimplemented()
        }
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
    
    static let resolvableTextSegment: NSAttributedString.Key = { assertUnimplemented() }()
    static let kitLink: NSAttributedString.Key = { assertUnimplemented() }()
}

extension ResolvedStyledText {
    final class StringDrawing : ResolvedStyledText {
        private var cache: NSAttributedString.MetricsCache // 0x168
        
        override init(
            storage: NSAttributedString?,
            layoutProperties: TextLayoutProperties,
            layoutMargins: EdgeInsets?,
            stylePadding: EdgeInsets,
            archiveOptions: ArchivedViewInput.Value,
            isCollapsible: Bool,
            features: Text.ResolvedProperties.Features,
            suffix: ResolvedTextSuffix,
            attachments: Text.ResolvedProperties.CustomAttachments,
            styles: [_ShapeStyle_Pack.Style],
            transitions: [Text.ResolvedProperties.Transition],
            scaleFactorOverride: CGFloat?,
            links: Text.ResolvedProperties.Links
        ) {
            let sp0x1c: Bool
            if layoutProperties.flags.contains(.unknown0) {
                sp0x1c = true
            } else if let storage {
                if storage.isDynamic {
                    sp0x1c = archiveOptions.flags.contains(.isArchived)
                } else {
                    sp0x1c = false
                }
            } else {
                sp0x1c = false
            }
            
            // <+292>
            let string: NSAttributedString
            if let storage {
                // <+352>
                let scaleFactor = scaleFactorOverride ?? 1.0
                
                if !(scaleFactor == 1.0) {
                    string = storage._ui_attributedSubstring(
                        from: NSRange(location: 0, length: storage.length),
                        scaledByScaleFactor: scaleFactor
                    )
                } else {
                    string = storage
                }
            } else {
                // <+484>
                string = .emptyString
            }
            
            self.cache = NSAttributedString.MetricsCache(
                kitCache: nil,
                string: string,
                lineLimit: layoutProperties.lineLimit,
                lowerLineLimit: layoutProperties.lowerLineLimit,
                minScaleFactor: (scaleFactorOverride == nil) ? layoutProperties.minScaleFactor : 1.0,
                bodyHeadOutdent: layoutProperties.bodyHeadOutdent,
                pixelLength: layoutProperties.pixelLength,
                widthIsFlexible: sp0x1c,
                drawWithRequestedWidth: (layoutProperties.hyphenationFactor != 0),
                isCollapsible: isCollapsible,
                entries: []
            )
            
            super.init(
                storage: storage,
                layoutProperties: layoutProperties,
                layoutMargins: layoutMargins,
                stylePadding: stylePadding,
                archiveOptions: archiveOptions,
                isCollapsible: isCollapsible,
                features: features,
                suffix: suffix,
                attachments: attachments,
                styles: styles,
                transitions: transitions,
                scaleFactorOverride: scaleFactorOverride,
                links: links
            )
        }
        
        override var drawingMargins: EdgeInsets {
            assertUnimplemented()
        }
        
        override func sizeThatFits(_ size: _ProposedSize) -> CGSize {
            assertUnimplemented()
        }
        
        override func resetCache() {
            assertUnimplemented()
        }
        
        override var majorAxis: Axis {
            assertUnimplemented()
        }
        
        override func drawingScale(size: CGSize) -> CGFloat {
            assertUnimplemented()
        }
        
        override func spacing() -> Spacing {
            assertUnimplemented()
        }
        
        override func size(in size: CGSize) -> CGSize {
            assertUnimplemented()
        }
        
        override func metrics(in size: CGSize, layoutMargins: EdgeInsets?) -> NSAttributedString.Metrics {
            assertUnimplemented()
        }
        
        override func size(in size: CGSize, context: TextDrawingContext) -> CGSize {
            assertUnimplemented()
        }
        
        override func explicitAlignment(_ key: AlignmentKey, at size: CGSize) -> CGFloat? {
            assertUnimplemented()
        }
        
        override func draw(in: CGRect, with: CGSize, applyingMarginOffsets: Bool, containsResolvable: Bool, context: TextDrawingContext, renderer: TextRendererBoxBase?) {
            assertUnimplemented()
        }
        
        override func linkURL(at location: CGPoint, in size: CGSize) -> URL? {
            assertUnimplemented()
        }
        override func linksHoverEffectViewConfiguration() -> TextLinksHoverEffectViewConfiguration? {
            assertUnimplemented()
        }
    }
}

extension Dictionary where Key == NSAttributedString.Key, Value == Any {
    mutating func transferAttributedStringStyles(to style: inout Text.Style) {
        assertUnimplemented()
    }
}

extension Text.Style {
    func nsAttributes(
        content: (() -> String)?,
        environment: EnvironmentValues,
        includeDefaultAttributes: Bool,
        with: Text.ResolveOptions,
        properties: inout Text.ResolvedProperties
    ) -> [NSAttributedString.Key: Any] {
        assertUnimplemented()
    }
}
