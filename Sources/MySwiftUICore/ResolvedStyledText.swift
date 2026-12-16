// B6B30FF60BE9B7CF80B161CEF951DAD7
internal import Foundation
internal import CoreGraphics
internal import UIKit
private import _MySwiftUICoreShims
internal import RenderBox

package class ResolvedStyledText {
    package private(set) final var layoutProperties: TextLayoutProperties // 0x10
    private(set) final var layoutMargins: EdgeInsets // 0xa8
    private(set) final var scaleFactorOverride: CGFloat? // 0xc8
    final let storage: NSAttributedString? // 0xd8
    final let stylePadding: EdgeInsets // 0xe0
    final let archiveOptions: ArchivedViewInput.Value // 0x100
    private let isCollapsible: Bool // 0x102
    private final let features: Text.ResolvedProperties.Features // 0x104
    final let styles: [_ShapeStyle_Pack.Style] // 0x108
    final let transitions: [Text.ResolvedProperties.Transition] // 0x110
    private let links: Text.ResolvedProperties.Links // 0x118
    final var _computedMaxFontMetrics: NSAttributedString.EncodedFontMetrics? // 0x120
    
    func resetCache() {
        assertUnimplemented()
    }
    
    var drawingMargins: EdgeInsets {
        assertUnimplemented()
    }
    
    init(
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
        self._computedMaxFontMetrics = nil
        self.stylePadding = stylePadding
        self.layoutProperties = layoutProperties
        self.scaleFactorOverride = nil
        self.storage = storage
        self.archiveOptions = archiveOptions
        self.isCollapsible = isCollapsible
        self.features = features
        self.styles = styles
        self.transitions = transitions
        self.links = links
        
        if let layoutMargins {
            // <+520>
            self.layoutMargins = layoutMargins
        } else if let storage {
            // <+320>
            var metrics: NSAttributedString.EncodedFontMetrics? = nil
            
            self.layoutMargins = layoutProperties.textSizing.layoutMargins(
                for: storage,
                metrics: &metrics, 
                layoutProperties: layoutProperties
            )
            
            self._computedMaxFontMetrics = metrics
        } else {
            // <+540>
            self.layoutMargins = .zero
        }
    }
    
    func lineHeightScalingAdjustment(
        lineHeightMultiple: CGFloat,
        maximumLineHeight: CGFloat,
        minimumLineHeight: CGFloat
    ) -> CGFloat {
        var d0 = lineHeightMultiple
        var d1 = maximumLineHeight
        let d2 = minimumLineHeight
        let d8 = d0
        var flag = (d0 != 0)
        d0 = 1
        
        if flag {
            flag = d8 < d0
        }
        
        d0 = 0
        
        guard flag || (d1 != 0) || !(d2 == 0) else {
            return d0
        }
        
        var d4: CGFloat
        var d3: CGFloat
        
        if let _computedMaxFontMetrics {
            d4 = _computedMaxFontMetrics.ascender
            d3 = _computedMaxFontMetrics.descender
            // <+208>
        } else {
            // <+80>
            let metrics: NSAttributedString.EncodedFontMetrics
            if let storage {
                metrics = storage.maxFontMetrics
            } else {
                metrics = NSAttributedString.EncodedFontMetrics(
                    capHeight: 0,
                    ascender: 0,
                    descender: 0,
                    leading: 0,
                    outsets: .zero
                )
            }
            
            self._computedMaxFontMetrics = metrics
            d4 = metrics.ascender
            d3 = metrics.descender
        }
        
        // <+208>
        d3 = d4 - d3
        var d5: CGFloat
        
        if d8 != 0 {
            // <+300>
            d4 = d8 * d3
            d5 = d4
        } else {
            // <+220>
            d4 = d3
            d5 = d3
        }
        
        if d1 == 0 {
            // <+244>
        } else {
            // <+236>
            d5 = d4
            d4 = d1
            // <+244>
        }
        
        // <+244>
        d1 = (d2 <= d5) ? d5 : d2
        d1 = (d4 < d1) ? d4 : d1
        
        if !(d1 < d3) {
        } else {
            d0 = d3 - d1
        }
        
        return d0
    }
    
    var majorAxis: Axis {
        fatalError("Abstract")
    }
    
    func drawingScale(size: CGSize) -> CGFloat {
        assertUnimplemented()
    }
    
    func spacing() -> Spacing {
        assertUnimplemented()
    }
    
    func sizeThatFits(_ size: _ProposedSize) -> CGSize {
        assertUnimplemented()
    }
    
    func size(in size: CGSize) -> CGSize {
        assertUnimplemented()
    }
    
    func frameSize(in size: CGSize) -> CGSize {
        assertUnimplemented()
    }
    
    func truncates(in size: _ProposedSize) -> Bool {
        assertUnimplemented()
    }
    
    func metrics(in size: CGSize, layoutMargins: EdgeInsets?) -> NSAttributedString.Metrics {
        assertUnimplemented()
    }
    
    func size(in size: CGSize, context: TextDrawingContext) -> CGSize {
        assertUnimplemented()
    }
    
    func explicitAlignment(_ key: AlignmentKey, at size: CGSize) -> CGFloat? {
        assertUnimplemented()
    }
    
    func linkURL(at location: CGPoint, in size: CGSize) -> URL? {
        assertUnimplemented()
    }
    
    func linksHoverEffectViewConfiguration() -> TextLinksHoverEffectViewConfiguration? {
        assertUnimplemented()
    }
    
    func draw(in rect: CGRect, with size: CGSize, applyingMarginOffsets: Bool, containsResolvable: Bool, context: TextDrawingContext, renderer: TextRendererBoxBase?) {
        assertUnimplemented()
    }
    
    func layoutValue(in rect: CGRect, with size: CGSize, applyingMarginOffsets: Bool = true) -> Text.Layout? {
        assertUnimplemented()
    }
    
    final var needsDynamicRenderingInArchive: Bool {
        assertUnimplemented()
    }
    
    final var needsStyledRendering: Bool {
        if self.features.contains(.keyColor) {
            return true
        }
        
        if !self.features.contains(.attachments) {
            return false
        }
        
        if self.archiveOptions.flags.contains(.isArchived) {
            if let storage {
                return !storage.isDynamic
            } else {
                return true
            }
        } else {
            return false
        }
    }
    
    final func draw(
        in rect: CGRect,
        with size: CGSize,
        applyingMarginOffsets: Bool = true,
        context: TextDrawingContext = .shared,
        renderer: TextRendererBoxBase?
    ) {
        let isDynamic: Bool
        if let storage = self.storage {
            isDynamic = storage.isDynamic
        } else {
            isDynamic = false
        }
        
        self.draw(
            in: rect,
            with: size,
            applyingMarginOffsets: applyingMarginOffsets,
            containsResolvable: isDynamic,
            context: context,
            renderer: renderer
        )
    }
    
    package final var isDynamic: Bool {
        if let storage {
            return storage.isDynamic
        } else {
            return false
        }
    }
    
    package final var isEmpty: Bool {
        if let storage {
            return storage.length == 0
        } else {
            return true
        }
    }
    
    final func makeRBDisplayList(
        for size: CGSize,
        renderer: TextRendererBoxBase?
        , deviceScale: CGFloat
    ) -> RBDisplayListContents {
        let list = RBDisplayList()
        list.defaultColorSpace = .unknown1
        list.deviceScale = deviceScale
        
        let cgContext = unsafe list.beginCGContext(withAlpha: 1)
            .takeUnretainedValue()
        let context = CoreGraphicsContext(cgContext: cgContext)
        
        context.push()
        
        let textContext = TextDrawingContext.shared
        let containsResolvable: Bool
        if let storage {
            containsResolvable = storage.isDynamic
        } else {
            containsResolvable = false
        }
        
        self.draw(
            in: CGRect(origin: .zero, size: size),
            with: size,
            applyingMarginOffsets: true,
            containsResolvable: containsResolvable,
            context: textContext,
            renderer: renderer
        )
        
        context.pop()
        list.endCGContext()
        
        return list.moveContents()
    }
}

extension ResolvedStyledText : InterpolatableContent {
    static var defaultTransition: ContentTransition {
        if isLinkedOnOrAfter(.v4) {
            return ContentTransition(
                storage: .named(
                    ContentTransition.NamedTransition(
                        name: .text(different: false),
                        layoutDirection: nil,
                        style: nil
                    )
                )
            )
        } else {
            return .identity
        }
    }
    
    final func requiresTransition(to other: ResolvedStyledText) -> Bool {
        guard self !== other else {
            return false
        }
        
        guard
            self.features.contains(.checkInterpolationStrategy),
            let storage_1 = self.storage, // x22
            let storage_2 = other.storage // x23
        else {
            return true
        }
        
        var sp0x38 = 0
        
        unsafe storage_1.enumerateAttributes(
            in: NSRange(location: 0, length: storage_1.length),
            options: []
        ) { attributes_1, range, stop in
            // $s7SwiftUI18ResolvedStyledTextC18requiresTransition2toSbAC_tFySDySo21NSAttributedStringKeyaypG_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA
            /*
             attributes_1 -> x0 -> x20
             range.location -> x1 -> x25
             range.length -> x2 -> x29 - 0xa0
             stop -> x3 -> x23
             sp0x38 -> x4 -> x19
             storage_2 -> x5 -> x22
             storage_1 -> x6 -> x29 - 0x98
             */
            if sp0x38 >= storage_2.length {
                unsafe stop.pointee = true
                return
            }
            
            // stop -> x23 -> x29 - 0xa8
            // x29 - 0x88
            var effectiveRange = NSRange(location: 0, length: 0)
            let attributes_2 = unsafe storage_2.attributes(at: sp0x38, effectiveRange: &effectiveRange)
            // x28
            let container_2 = AttributeContainer(attributes_2)
            // x27
            let container_1 = AttributeContainer(attributes_1)
            
            guard container_2 == container_1 else {
                unsafe stop.pointee = true
                return
            }
            
            if
                let value = attributes_1[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.InterpolationStrategy.name)],
                let casted = value as? AttributeScopes.MySwiftUIAttributes.InterpolationStrategy,
                casted == .unanimated
            {
                // <+720>
                sp0x38 += effectiveRange.length
                return
            }
            
            // <+508>
            let string_1 = storage_1.attributedSubstring(from: range).string
            let string_2 = storage_2.attributedSubstring(from: effectiveRange).string
            
            if string_1 == string_2 {
                sp0x38 += effectiveRange.length
            } else {
                unsafe stop.pointee = true
            }
        }
        
        return sp0x38 != storage_2.length
    }
    
    final var appliesTransitionsForSizeChanges: Bool {
        assertUnimplemented()
    }
    
    final var addsDrawingGroup: Bool {
        return self.features.contains(.customRenderer)
    }
    
    final func modifyTransition(state: inout ContentTransition.State, to other: ResolvedStyledText) {
        if state.options.contains(.animatesDifferentContent) {
            // <+264>
        } else {
            let string_1: String?
            if let storage {
                string_1 = storage.string
            } else {
                string_1 = nil
            }
            
            let string_2: String?
            if let storage = other.storage {
                string_2 = storage.string
            } else {
                string_2 = nil
            }
            
            if string_1 == string_2 {
                // <+264>
            } else {
                // <+208>
                switch state.transition.storage {
                case .named(var transition):
                    // <+404>
                    switch transition.name {
                    case .text(let different):
                        // <+420>
                        transition.name = .text(different: true)
                        state.transition.storage = .named(transition)
                        // <+264>
                    case .numericText(_):
                        // <+264>
                        break
                    case .default, .diff, .fadeIfDifferent:
                        // <+232>
                        state.transition.storage = .named(
                            ContentTransition.NamedTransition(
                                name: .fadeIfDifferent,
                                layoutDirection: nil,
                                style: nil
                            )
                        )
                        // <+264>
                    case .identity, .opacity:
                        // <+264>
                        break
                    }
                default:
                    // <+232>
                    state.transition.storage = .named(
                        ContentTransition.NamedTransition(
                            name: .fadeIfDifferent,
                            layoutDirection: nil,
                            style: nil
                        )
                    )
                    // <+264>
                }
                
                // <+264>
            }
            
            // <+264>
        }
        
        // <+264>
        guard
            case .named(var transition) = state.transition.storage,
            case .numericText(var configuration) = transition.name,
            configuration.axis == nil
        else {
            return
        }
        
        // <+292>
        let majorAxis = self.majorAxis
        configuration.axis = majorAxis.otherAxis
        transition.name = .numericText(configuration)
        state.transition.storage = .named(transition)
    }
    
    final func defaultAnimation(to other: ResolvedStyledText) -> Animation? {
        assertUnimplemented()
    }
}

extension ResolvedStyledText : CustomStringConvertible {
    package var description: String {
        assertUnimplemented()
    }
}

extension ResolvedStyledText {
    // nominal type descriptor가 없음
    struct Layers {
        let unknown0: RBDisplayListContents?
        let unknown1: [(Int, RBDisplayListContents)]
        let unknown2: RBDisplayListContents?
    }
}

enum ResolvedTextSuffix {
    case truncated(Text.Layout.Line, [_ShapeStyle_Pack.Style])
    case alwaysVisible(Text.Layout.Line, [_ShapeStyle_Pack.Style])
    case none
}

extension ResolvedStyledText {
    final class TextLayoutManager : ResolvedStyledText {
        private let suffix: ResolvedTextSuffix // 0x168
        private let attachments: Text.ResolvedProperties.CustomAttachments // 0x1a0
        private var cache: ResolvedStyledText.TextLayoutManager.Cache // 0x1a8
        private var layoutManager: ResolvedStyledText.TextLayoutManager.LayoutManager // 0x1f8
        private let delegate: ResolvedStyledText.TextLayoutManager.Delegate // 0x248
        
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
            self.cache = ResolvedStyledText.TextLayoutManager.Cache(entries: [], ideal: nil)
            
            var string = storage
            if
                layoutProperties.lineLimit != 1,
                let _string = string
            {
                string = _string.replacingLineBreakModes(.byWordWrapping)
            }
            
            let textLayoutManager = NSTextLayoutManager()
            let delegate = ResolvedStyledText.TextLayoutManager.Delegate()
            
            textLayoutManager.delegate = delegate
            textLayoutManager.usesFontLeading = false
            
            let contentStorage = NSTextContentStorage()
            
            self.layoutManager = ResolvedStyledText.TextLayoutManager.LayoutManager(
                textStorage: contentStorage,
                layoutManager: textLayoutManager,
                scale: nil,
                layoutManagerIsScaled: false,
                layoutShape: TextShape.Resolved()
            )
            
            if let string {
                autoreleasepool { 
                    contentStorage.attributedString = string
                    textLayoutManager.replace(contentStorage)
                }
            }
            
            self.delegate = delegate
            self.suffix = suffix
            self.attachments = attachments
            
            super.init(
                storage: string,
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
            
            // <+1172>
            let textContainer = _TextContainer(self.layoutProperties.writingMode == .verticalRightToLeft)
            textContainer.lineFragmentPadding = 0
            textLayoutManager.textContainer = textContainer
            
            if !self.features.contains(.produceTextLayout) {
                // <+1252>
                switch suffix {
                case .truncated, .alwaysVisible:
                    _NSTextLayoutManagerRequiresCTLine(textLayoutManager)
                case .none:
                    if self.features.contains(.checkInterpolationStrategy) || !attachments.characterIndices.isEmpty {
                        _NSTextLayoutManagerRequiresCTLine(textLayoutManager)
                    }
                }
            } else {
                // <+1356>
                _NSTextLayoutManagerRequiresCTLine(textLayoutManager)
            }
        }
        
        override var majorAxis: Axis {
            assertUnimplemented()
        }
        
        override var drawingMargins: EdgeInsets {
            assertUnimplemented()
        }
        
        override func sizeThatFits(_ size: _ProposedSize) -> CGSize {
            assertUnimplemented()
        }
        
        override func drawingScale(size: CGSize) -> CGFloat {
            assertUnimplemented()
        }
        
        override func metrics(in size: CGSize, layoutMargins: EdgeInsets?) -> NSAttributedString.Metrics {
            assertUnimplemented()
        }
        
        fileprivate func computeMetrics(scale: CGFloat, requestedSize: ResolvedStyledText.TextLayoutManager.Size, minorAxisIsFlexible: Bool) -> ResolvedStyledText.TextLayoutManager.Metrics {
            assertUnimplemented()
        }
        
        fileprivate func layout(
            with: ResolvedStyledText.TextLayoutManager.LayoutConfiguration,
            in: ResolvedStyledText.TextLayoutManager.Size,
            at: CGFloat,
            shape: TextShape.Resolved
        ) -> ResolvedStyledText.TextLayoutManager.Size {
            assertUnimplemented()
        }
        
        override func spacing() -> Spacing {
            assertUnimplemented()
        }
        
        override func size(in size: CGSize, context: TextDrawingContext) -> CGSize {
            assertUnimplemented()
        }
        
        override func frameSize(in size: CGSize) -> CGSize {
            assertUnimplemented()
        }
        
        override func explicitAlignment(_ key: AlignmentKey, at size: CGSize) -> CGFloat? {
            assertUnimplemented()
        }
        
        fileprivate func prepareLayoutManager(in: CGRect, with: CGSize, applyingMarginOffsets: Bool) -> (CGPoint, ResolvedStyledText.TextLayoutManager.Metrics)? {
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
        
        override func layoutValue(in rect: CGRect, with size: CGSize, applyingMarginOffsets: Bool = true) -> Text.Layout? {
            assertUnimplemented()
        }
    }
}

extension ResolvedStyledText.TextLayoutManager {
    final class Delegate : NSObject, NSTextLayoutManagerDelegate {
        override init() {
            super.init()
        }
        
        func textLayoutManager(_ textLayoutManager: NSTextLayoutManager, renderingAttributesForLink link: Any, at location: any NSTextLocation, defaultAttributes renderingAttributes: [NSAttributedString.Key : Any] = [:]) -> [NSAttributedString.Key : Any]? {
            assertUnimplemented()
        }
    }
    
    fileprivate struct LayoutManager {
        let textStorage: NSTextContentStorage
        let layoutManager: NSTextLayoutManager
        private(set) var scale: (factor: CGFloat, cache: NSMutableAttributedString)?
        private(set) var layoutManagerIsScaled: Bool
        private(set) var layoutShape: TextShape.Resolved
        
        func layoutManager(for: CGFloat, original: NSAttributedString?) -> NSTextLayoutManager {
            assertUnimplemented()
        }
    }
    
    struct Cache {
        fileprivate private(set) var entries: [ResolvedStyledText.TextLayoutManager.Cache.Entry]
        fileprivate private(set) var ideal: NSAttributedString.Metrics?
    }
    
    fileprivate struct Metrics {
        private var requestedSize: ResolvedStyledText.TextLayoutManager.Size
        private var base: NSAttributedString.Metrics
        private var flags: ResolvedStyledText.TextLayoutManager.Metrics.Flags
        private var layout: Text.Layout?
    }
    
    fileprivate struct Flags {
        var rawValue: UInt8
    }
    
    fileprivate struct Size {
        private var layoutWidth: CGFloat
        private var layoutHeight: CGFloat
        private var majorAxis: Axis
        private var flags: ResolvedStyledText.TextLayoutManager.Size.Flags
    }
    
    // nominal type descriptor가 없음
    fileprivate struct LayoutConfiguration {
        // TODO
    }
}

extension ResolvedStyledText.TextLayoutManager.Cache {
    struct Entry {
        private var request: CGSize
        private var metrics: NSAttributedString.Metrics
    }
}

extension ResolvedStyledText.TextLayoutManager.Metrics {
    struct Flags {
        var rawValue: UInt8
    }
}

extension ResolvedStyledText.TextLayoutManager.Size {
    struct Flags {
        let rawValue: UInt8
    }
}
