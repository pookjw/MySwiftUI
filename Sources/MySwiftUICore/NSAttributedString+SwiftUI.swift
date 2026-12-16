// 68D51D45BC7225E72FB030F887E5A492
internal import UIKit
private import CoreGraphics
private import _CoreTextPrivate
private import UIFoundation
private import _MySwiftUICoreShims
private import RenderBox

extension NSAttributedString {
    static let oversizedScalarsWithoutEmoji = NSAttributedString.oversizedScalars.subtracting(NSCharacterSet.mySwiftUI_ic_emoji() as CharacterSet)
    static let oversizedScalars: CharacterSet = (CTFontCopySystemUIFontExcessiveLineHeightCharacterSet() as CharacterSet?) ?? CharacterSet()
    
    @safe fileprivate static nonisolated(unsafe) let emptyString = NSAttributedString()
    
    final var isDynamic: Bool {
        if self.length < 1 {
            return false
        } else {
            _ = self.length
            return unsafe self.attribute(.updateSchedule, at: 0, effectiveRange: nil) != nil
        }
    }
    
    final var updateSchedule: any TimelineSchedule {
        assertUnimplemented()
    }
    
    final func replacingLineBreakModes(_: NSLineBreakMode) -> NSAttributedString {
        assertUnimplemented()
    }
    
    final func naturalWritingDirection(in: NSRange) -> AttributedString.WritingDirection? {
        assertUnimplemented()
    }
    
    final var maxFontMetrics: NSAttributedString.EncodedFontMetrics {
        let range = self.string.rangeOfCharacter(
            from: NSAttributedString.oversizedScalars,
            options: [],
            range: nil
        )
        
        var x290x78: CGFloat = 0
        var x290x80: CGFloat = 0
        var x290x88: CGFloat = 0
        var x290x98: CGFloat? = nil
        let w25 = (range != nil)
        let w24 = isLinkedOnOrAfter(.v5)
        var x26 = EdgeInsets.zero
        
        unsafe self.enumerateAttribute(
            .kitFont,
            in: NSRange(location: 0, length: self.length),
            options: .longestEffectiveRangeNotRequired
        ) { attribute, _, _ in
            // $sSo18NSAttributedStringC7SwiftUIE14maxFontMetricsAbCE07EncodedfG0VvgyypSg_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA
            /*
             attribute -> x0
             x290x78 -> x4 -> x23
             x290x80 -> x5 -> x22
             x290x88 -> x6 -> x21
             x290x98 -> x7 -> x20
             w25 -> w8 -> x29 + 0x10 -> w25
             w24 -> w9 -> x29 + 0x11
             x26 -> x10 -> x29 + 0x18 -> x24
             */
            guard let attribute else {
                return
            }
            
            let ctFont = attribute as! CTFont
            let d9 = CTFontGetAscent(ctFont)
            let d8 = CTFontGetDescent(ctFont)
            var d10 = x290x78
            var d0 = CTFontGetCapHeight(ctFont)
            d0 = (d10 <= d0) ? d0 : d10
            x290x78 = d0
            d0 = x290x80
            d0 = (d0 <= d9) ? d9 : d0
            x290x80 = d0
            d0 = x290x88
            d0 = (d0 <= d8) ? d8 : d0
            x290x88 = d0
            
            if let x290x98 {
                d10 = x290x98
                d0 = CTFontGetLeading(ctFont)
                d0 = (d10 <= d0) ? d0 : d10
            } else {
                d0 = CTFontGetLeading(ctFont)
            }
            
            // <+336>
            x290x98 = d0
            
            var sp0x20: CGFloat = 0
            var sp0x28: CGFloat = 0
            var sp0x10: CGFloat = 0
            var sp0x18: CGFloat = 0
            
            let flag: Bool
            if !w25 {
                let traits = CTFontGetSymbolicTraits(ctFont)
                
                if traits.contains(.italicTrait) {
                    // <+428>
                    flag = true
                } else {
                    d0 = CTFontGetWeight(ctFont)
                    let d1 = CGFloat(bitPattern: 0x3fe1eb8520000000)
                    
                    if d1 < d0 {
                        // <+428>
                        flag = true
                    } else {
                        let w8 = (traits.rawValue & 0xf0000000)
                        if w8 == 0xa0000000 {
                            // <+428>
                            flag = true
                        } else if w8 == 0x90000000 {
                            // <+428>
                            flag = true
                        } else {
                            // <+540>
                            flag = false
                        }
                    }
                }
            } else {
                // <+428>
                flag = true
            }
            
            if flag {
                // <+428>
                let result = unsafe CTFontGetLanguageAwareOutsets(
                    ctFont,
                    &sp0x20,
                    &sp0x28,
                    &sp0x10,
                    &sp0x18
                )
                
                if result {
                    // <+456>
                    d0 = sp0x20
                    var d2 = x26.top
                    var d1 = x26.leading
                    d0 = (d1 <= d0) ? d0 : d1
                    d1 = sp0x10
                    let d4 = x26.bottom
                    var d3 = x26.trailing
                    d1 = (d3 <= d1) ? d1 : d3
                    d3 = sp0x28
                    d2 = (d2 <= d3) ? d3 : d2
                    x26.top = d2
                    x26.leading = d0
                    d0 = sp0x18
                    d0 = (d4 <= d0) ? d0 : d4
                    x26.trailing = d1
                    x26.bottom = d0
                    return
                } else {
                    // <+540>
                }
            } else {
                // <+540>
            }
            
            // <+540>
            guard w24 && !CTFontIsSystemUIFont(ctFont) else {
                return
            }
            
            var sp = d8
            var sp0x8 = d9
            let result = unsafe CTFontGetClippingMetrics(ctFont, &sp0x8, &sp)
            
            guard result else {
                return
            }
            
            d0 = x26.top
            var d1 = sp0x8
            d1 = d1 - d9
            let d2: CGFloat = 0
            d1 = (d1 >= 0) ? d1 : d2
            d0 = (d0 <= d1) ? d1 : d0
            x26.top = d0
            d0 = x26.bottom
            d1 = sp
            d1 = d1 - d8
            d1 = (d1 >= 0) ? d1 : d2
            d0 = (d0 <= d1) ? d1 : d0
            x26.bottom = d0
        }
        
        // <+732>
        let d9 = x290x80
        let d8 = x290x78
        let d10 = x290x88
        let d11 = x290x98
        
        return NSAttributedString.EncodedFontMetrics(
            capHeight: d8,
            ascender: d9,
            descender: -d10,
            leading: d11 ?? 0,
            outsets: x26
        )
    }
    
    final func oversizedDrawingMargin(from: CharacterSet) -> EdgeInsets {
        assertUnimplemented()
    }
    
    final func limitedFontHeight(by: Int) -> CGFloat? {
        assertUnimplemented()
    }
    
    struct Metrics {
        fileprivate private(set) var size: CGSize // 0x0
        fileprivate let scale: CGFloat // 0x10
        fileprivate private(set) var firstBaseline: CGFloat // 0x18
        fileprivate private(set) var lastBaseline: CGFloat // 0x20
        fileprivate private(set) var baselineAdjustment: CGFloat // 0x28
        fileprivate private(set) var requestedWidth: CGFloat // 0x30
        fileprivate private(set) var numberOfLines: UInt? // 0x38
        fileprivate private(set) var hasTruncatedRanges: Bool // 0x41
        
        mutating func update(layoutMargins: EdgeInsets, pixelLength: CGFloat) {
            assertUnimplemented()
        }
    }
    
    struct EncodedFontMetrics {
        private(set) var capHeight: CGFloat // 0x0
        private(set) var ascender: CGFloat // 0x8
        private(set) var descender: CGFloat // 0x10
        private(set) var leading: CGFloat // 0x18
        private(set) var outsets: EdgeInsets // 0x20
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
        
        mutating func metrics(
            requestedSize: CGSize,
            layoutMargins: EdgeInsets,
            wantsNumberOfLineFragments: Bool,
            context: TextDrawingContext
        ) -> NSAttributedString.Metrics {
            /*
             wantsNumberOfLineFragments -> w0 -> w28
             context -> x1 -> x19 + 0x80
             */
            var d10 = layoutMargins.trailing
            var d8 = layoutMargins.bottom
            var d11 = layoutMargins.leading
            var d13 = layoutMargins.top
            var d15 = requestedSize.height
            var d12 = requestedSize.width
            // x29 - 0xf0
            let copy_1 = self
            
            // x19 + 0xf8
            if let metrics = copy_1.findMetrics(
                requestedSize: CGSize(width: d12, height: d15),
                wantsNumberOfLineFragments: wantsNumberOfLineFragments
            ) {
                if let recorder = unsafe LayoutTrace.recorder {
                    recorder.cacheLookup = (
                        proposal: _ProposedSize(width: d12, height: d15),
                        hit: true
                    )
                }
                
                return metrics
            }
            
            // <+228>
            if let recorder = unsafe LayoutTrace.recorder {
                recorder.cacheLookup = (
                    proposal: _ProposedSize(width: d12, height: d15),
                    hit: false
                )
            }
            
            // <+296>
            var d14 = d11 + d10
            var d0 = d12 - d14
            var d1: CGFloat = 0
            var d9 = (d0 >= 0) ? d0 : d1
            d11 = d13 + d8
            d0 = d15 - d11
            d0 = (d0 >= 0) ? d0 : d1
            let x190x78 = d0
            d8 = copy_1.minScaleFactor
            d0 = copy_1.bodyHeadOutdent
            let x190x88 = d0
            
            var x190xc7 = false
            
            unsafe copy_1.string.enumerateAttribute(
                .kitLink,
                in: NSRange(location: 0, length: copy_1.string.length),
                options: []
            ) { value, range, stop in
                // $sSo18NSAttributedStringC7SwiftUIE17hasLinkAttributesSbvgyypSg_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA.18
                guard URL(urlValue: value) != nil else {
                    return
                }
                
                // <+732>
                x190xc7 = true
                unsafe stop.pointee = true
            }
            
            let x190x20 = d11
            
            // <+692>
            var x190x18: CGFloat!
            var x190x28: CGFloat!
            var x190x30: CGFloat!
            var x190x38: CGFloat!
            var x190x80: CGFloat!
            
            let (numberOfLines, hasTruncatedRanges): (UInt?, Bool) = context.$ctx.access { ctx in
                d0 = 1
                var flag = (d8 >= d0)
                d0 = 0
                d0 = flag ? d0 : d8
                d1 = CGFloat.leastNonzeroMagnitude
                d0 = !(d8 > 0) ? d1 : d0
                ctx.minimumScaleFactor = d0
                d0 = 0
                ctx.scaledLineHeight = d0
                d0 = 0
                ctx.scaledBaselineOffset = d0
                
                if let lineLimit = copy_1.lineLimit {
                    ctx.maximumNumberOfLines = UInt((lineLimit > 1) ? lineLimit : 1)
                } else {
                    ctx.maximumNumberOfLines = 0
                }
                
                ctx.cachesLayout = true
                ctx.layout = copy_1.kitCache
                ctx.wantsNumberOfLineFragments = false
                ctx.activeRenderers = x190xc7 ? 8 : 0
                
                ctx.linkTextAttributesProvider = { attributes, _ in
                    // $s7SwiftUI18TextDrawingContextC010withStringdE014minScaleFactor9lineLimit8kitCache18useNSLayoutManager2dox12CoreGraphics7CGFloatV_SiSgyXlSgSbxSo08NSStringdE0CXEtlFxAPzXEfU_SDySo012NSAttributedG3KeyaypGSgAT_SitcfU0_
                    var attributes = attributes ?? [:]
                    attributes.removeValue(forKey: .kitBackgroundColor)
                    return attributes
                }
                
                d0 = x190x88
                
                if wantsNumberOfLineFragments || !(d0 <= 0) {
                    ctx.wantsNumberOfLineFragments = true
                }
                
                // <+988>
                d0 = x190x88
                var d3 = d9 + d0
                d11 = 0
                x190x80 = d3
                x190x30 = d12
                x190x38 = d15
                x190x28 = d14
                x190x18 = d13
                
                if
                    let lowerLineLimit = copy_1.lowerLineLimit,
                    !(lowerLineLimit < 1)
                {
                    // <+1044>
                    let length = copy_1.string.length
                    
                    if length < 1 {
                        // <+1100>
                    } else {
                        if let height = copy_1.string.limitedFontHeight(by: length) {
                            d11 = height
                        } else {
                            d11 = 0
                        }
                        
                        // <+1100>
                    }
                } else {
                    // <+1100>
                }
                
                // <+1100>
                d0 = .infinity
                d1 = .greatestFiniteMagnitude
                var d2 = (d3 == d0) ? d1 : d3
                flag = !(d3 > 0)
                d3 = .leastNonzeroMagnitude
                d10 = flag ? d3 : d2
                d2 = x190x78
                d0 = (d2 == d0) ? d1 : d2
                d0 = !(d2 > 0) ? d3 : d0
                d1 = !(d11 > d0) ? d0 : d11
                d0 = d10
                
                let rect = copy_1.string.boundingRect(
                    with: CGSize(width: d0, height: d1),
                    context: ctx
                )
                
                d8 = rect.origin.x
                d13 = rect.origin.y
                d15 = rect.size.width
                d14 = rect.size.height
                
                self.kitCache = ctx.layout as AnyObject
                ctx.layout = nil
                
                d0 = ctx.scaledLineHeight
                d12 = d0
                
                if d0 != 0 {
                    // <+1404>
                    d9 = d8
                    d0 = ctx.scaledLineHeight
                    // <+1416>
                } else {
                    d9 = d8
                    d0 = d8
                    d1 = d13
                    d2 = d15
                    d3 = d14
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).height
                    // <+1416>
                }
                
                // <+1416>
                d8 = d0
                d0 = x190x88
                
                if d0 <= 0 {
                    // <+1700>
                } else {
                    // <+1432>
                    let flag: Bool
                    
                    if ctx.numberOfLineFragments == 1 {
                        // <+1664>
                        flag = true
                    } else {
                        // <+1448>
                        let components = copy_1.string.string
                            .components(separatedBy: CharacterSet.newlines)
                        
                        let count: Int
                        if let last = components.last {
                            count = last.isEmpty ? (components.count &- 1) : components.count
                        } else {
                            count = 0
                        }
                        
                        // <+1620>
                        let limit: Int
                        if let lowerLineLimit = copy_1.lowerLineLimit {
                            limit = (count < lowerLineLimit) ? count : lowerLineLimit
                        } else {
                            limit = count
                        }
                        
                        if limit != ctx.numberOfLineFragments {
                            // <+1700>
                            flag = false
                        } else {
                            // <+1664>
                            flag = true
                        }
                    }
                    
                    if flag {
                        // <+1664>
                        d0 = d9
                        d1 = d13
                        d2 = d15
                        d3 = d14
                        d0 = CGRect(x: d0, y: d1, width: d2, height: d3).width
                        d1 = x190x88
                        d0 = d1 + d0
                        d15 = d10 < d0 ? d10 : d0
                    }
                    
                    // <+1700>
                }
                
                // <+1700>
                d1 = x190x80
                d0 = CGFloat.leastNonzeroMagnitude
                d10 = 0
                d8 = (d8 == d0) ? d10 : d8
                d0 = d1
                
                if copy_1.widthIsFlexible {
                    // <+1796>
                } else {
                    // <+1736>
                    d0 = d9
                    d1 = d13
                    d2 = d15
                    d3 = d14
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).width
                    d1 = CGFloat.leastNonzeroMagnitude
                    let flag = d0 == d1
                    d0 = 0
                    
                    if flag {
                        // <+1796>
                    } else {
                        // <+1776>
                        d0 = d9
                        d1 = d13
                        d2 = d15
                        d3 = d14
                        d0 = CGRect(x: d0, y: d1, width: d2, height: d3).width
                        // <+1796>
                    }
                    
                    // <+1796>
                }
                
                // <+1796>
                let w8 = copy_1.isCollapsible
                d1 = x190x78
                let w9 = (d1 < d8)
                d14 = (w8 && w9) ? d10 : d0
                d0 = (w8 && w9) ? d10 : d8
                d13 = !(d0 > d11) ? d11 : d0
                
                let hasTruncatedRanges = ctx.hasTruncatedRanges
                d0 = ctx.actualScaleFactor
                d11 = d0
                d0 = ctx.firstBaselineOffset
                d8 = d0
                
                if d12 != 0 {
                    d0 = ctx.scaledBaselineOffset
                } else {
                    d0 = ctx.baselineOffset
                }
                d10 = d0
                
                // <+1896>
                d15 = x190x38
                
                let numberOfLines: UInt?
                if !ctx.wantsNumberOfLineFragments {
                    // <+1936>
                    numberOfLines = nil
                } else {
                    let numberOfLineFragments = ctx.numberOfLineFragments
                    assert(numberOfLineFragments <= UInt(Int.max))
                    numberOfLines = numberOfLineFragments
                }
                
                d12 = copy_1.pixelLength
                return (numberOfLines, hasTruncatedRanges)
            }
            
            // <+1984>
            d0 = 1
            
            var d2: CGFloat
            
            if d12 != d0 {
                // <+2040>
                d0 = d14 / d12
                d0.round(.up)
                d0 = d12 * d0
                d1 = d13 / d12
                d1.round(.up)
                d13 = d12 * d1
                d9 = x190x18
                d1 = d9 + d8
                d2 = d1 / d12
                d2.round(.toNearestOrAwayFromZero)
                d8 = d12 * d2
                d2 = d9 + d10
                d10 = d8 - d1
                d1 = d2 + d10
                d1 = d1 / d12
                d1.round(.up)
                d9 = d12 * d1
                // <+2112>
            } else {
                // <+1996>
                d0 = d14.rounded(.up)
                d13.round(.up)
                d9 = x190x18
                d1 = d9 + d8
                d8 = d1.rounded(.toNearestOrAwayFromZero)
                d2 = d9 + d10
                d10 = d8 - d1
                d1 = d10 + d2
                d9 = d1.rounded(.up)
                // <+2112>
            }
            
            // <+2112>
            d1 = x190x88
            d14 = d0 - d1
            
            d1 = x190x20
            d0 = x190x28
            d13 = d1 + d13
            d14 = d0 + d14
            d0 = x190x30
            d1 = x190x80
            
            let metrics = NSAttributedString.Metrics(
                size: CGSize(width: d14, height: d13),
                scale: d11,
                firstBaseline: d8,
                lastBaseline: d9,
                baselineAdjustment: d10,
                requestedWidth: d1,
                numberOfLines: numberOfLines,
                hasTruncatedRanges: hasTruncatedRanges
            )
            
            self.entries.append((CGSize(width: d0, height: d15), metrics))
            return metrics
        }
        
        fileprivate func findMetrics(requestedSize: CGSize, wantsNumberOfLineFragments: Bool) -> NSAttributedString.Metrics? {
            let d0 = requestedSize.width
            let d1 = requestedSize.height
            
            for entry in self.entries {
                var d4 = entry.0.width
                let v3_0 = entry.1.size.width
                let v3_1 = entry.1.size.height
                
                if wantsNumberOfLineFragments && (entry.1.numberOfLines == nil) {
                    continue
                }
                
                var d5 = (v3_0 < d4) ? v3_0 : d4
                if !(d5 <= d0) {
                    continue
                }
                
                d5 = entry.0.height
                let d6 = v3_1
                let d7 = (d5 <= d6) ? d6 : d5
                d5 = (d6 < d5) ? d6 : d5
                d4 = (d4 <= v3_0) ? v3_0 : d4
                
                if d0 <= d4 {
                    if d5 <= d1 {
                        if !(d1 <= d7) {
                            continue
                        } else {
                            return entry.1
                        }
                    } else {
                        continue
                    }
                } else {
                    continue
                }
            }
            
            return nil
        }
    }
}

extension NSMutableAttributedString {
    final func setUpdateSchedule(_ schedule: (any TimelineSchedule)?) {
        if let schedule {
            self.addAttribute(.updateSchedule, value: schedule, range: NSRange(location: 0, length: self.length))
        } else {
            self.removeAttribute(.updateSchedule, range: NSRange(location: 0, length: self.length))
        }
    }
}

extension NSAttributedString.Key {
    static let coreAXAttachment = NSAttributedString.Key(rawValue: "UIAccessibilityTokenAttachment")
    static let coreAXForegroundColor = NSAttributedString.Key(rawValue: "UIAccessibilityTokenForegroundColor")
    static let coreAXFontName = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontName")
    static let coreAXFontSize = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontSize")
    static let coreAXFontFamily = NSAttributedString.Key(rawValue: "UIAccessibilityTokenFontFamily")
    static let coreAXSecureToken = NSAttributedString.Key(rawValue: "UIAccessibilityTokenSecure")
    static let coreAXStrikethrough = NSAttributedString.Key(rawValue: "UIAccessibilityTokenStrikethrough")
    static let coreAXUnderline = NSAttributedString.Key(rawValue: "UIAccessibilityTokenUnderline")
    static let coreAXAlignment = NSAttributedString.Key(rawValue: "UIAccessibilityTokenParagraphAlignment")
    static let coreAXLink = NSAttributedString.Key(rawValue: "UIAccessibilityTokenLink")
    static let coreAXTextHeadingLevel = NSAttributedString.Key(rawValue: "UIAccessibilityTextAttributeHeadingLevel")
    static let coreAXSpeechPitch = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributePitch")
    static let coreAXSpeechPunctuation = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributePunctuation")
    static let coreAXSpeechSpellOut = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeSpellOut")
    static let coreAXSpeechIPANotation = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeIPANotation")
    static let coreAXTextualContext = NSAttributedString.Key(rawValue: "UIAccessibilityTextAttributeContext")
    static let coreAXSpeechAnnouncementPriority = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeAnnouncementPriority")
    static let coreAXSpeechLanguage = NSAttributedString.Key(rawValue: "UIAccessibilitySpeechAttributeLanguage")
    
//    static let coreAXLabel = NSAttributedString.Key(rawValue: "SwiftUI.accessibilityLabel")
    static let coreAXLabel = NSAttributedString.Key(rawValue: "MySwiftUI.accessibilityLabel")
    
    static let coreAXDurationTimeMMSS = NSAttributedString.Key(rawValue: "UIAccessibilityTokenDurationTimeMMSS")
    
//    static let resolvableAttributeConfiguration = NSAttributedString.Key(rawValue: "SwiftUI.resolvableAttributeConfiguration")
    static let resolvableAttributeConfiguration = NSAttributedString.Key(rawValue: "MySwiftUI.resolvableAttributeConfiguration")
    
    static let _textScaleRatio = NSAttributedString.Key(rawValue: "NSTextScaleRatio")
    static let _textScaleStaticWeightMatching = NSAttributedString.Key(rawValue: "NSTextScaleStaticWeightMatching")
    static let kitFont = NSAttributedString.Key(rawValue: "NSFont")
    static let kitParagraphStyle = NSAttributedString.Key(rawValue: "NSParagraphStyle")
    static let kitForegroundColor = NSAttributedString.Key(rawValue: "NSColor")
    static let kitBackgroundColor = NSAttributedString.Key(rawValue: "NSBackgroundColor")
    static let kitLigature = NSAttributedString.Key(rawValue: "NSLigature")
    static let kitKern = NSAttributedString.Key(rawValue: "NSKern")
    static let kitTracking = NSAttributedString.Key(rawValue: "CTTracking")
    static let kitStrikethroughStyle = NSAttributedString.Key(rawValue: "NSStrikethrough")
    static let kitUnderlineStyle = NSAttributedString.Key(rawValue: "NSUnderline")
    static let kitStrokeColor = NSAttributedString.Key(rawValue: "NSStrokeColor")
    static let kitStrokeWidth = NSAttributedString.Key(rawValue: "NSStrokeWidth")
    static let kitShadow = NSAttributedString.Key(rawValue: "NSShadow")
    static let kitTextEffect = NSAttributedString.Key(rawValue: "NSTextEffect")
    static let kitAttachment = NSAttributedString.Key(rawValue: "NSAttachment")
    static let kitLink = NSAttributedString.Key(rawValue: "NSLink")
    static let kitBaselineOffset = NSAttributedString.Key(rawValue: "NSBaselineOffset")
    static let kitUnderlineColor = NSAttributedString.Key(rawValue: "NSUnderlineColor")
    static let kitStrikethroughColor = NSAttributedString.Key(rawValue: "NSStrikethroughColor")
    static let kitWritingDirection = NSAttributedString.Key(rawValue: "NSWritingDirection")
    static let kitGlyphInfo = NSAttributedString.Key(rawValue: "NSGlyphInfo")
    
//    static let updateSchedule = NSAttributedString.Key(rawValue: "SwiftUI.updateSchedule")
    static let updateSchedule = NSAttributedString.Key(rawValue: "MySwiftUI.updateSchedule")
    
    static let coreTextRunDelegate = NSAttributedString.Key(rawValue: "CTRunDelegate")
    
//    static let customAttachment = NSAttributedString.Key(rawValue: "SwiftUI.CustomAttachment")
    static let customAttachment = NSAttributedString.Key(rawValue: "MySwiftUI.CustomAttachment")
    
//    static let resolvableTextSegment = NSAttributedString.Key(rawValue: "SwiftUI.resolvableTextSegment")
    static let resolvableTextSegment = NSAttributedString.Key(rawValue: "MySwiftUI.resolvableTextSegment")
    
//    static let customAttributes = NSAttributedString.Key(rawValue: "SwiftUI.CustomAttributes")
    static let customAttributes = NSAttributedString.Key(rawValue: "MySwiftUI.CustomAttributes")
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
            let outsets: EdgeInsets
            
            if let _computedMaxFontMetrics {
                outsets = _computedMaxFontMetrics.outsets
            } else if let storage {
                let metrics = storage.maxFontMetrics
                self._computedMaxFontMetrics = metrics
                outsets = metrics.outsets
            } else {
                let metrics = NSAttributedString.EncodedFontMetrics(
                    capHeight: 0,
                    ascender: 0,
                    descender: 0,
                    leading: 0,
                    outsets: .zero
                )
                self._computedMaxFontMetrics = metrics
                outsets = metrics.outsets
            }
            
            var v0_0 = self.lineHeightScalingAdjustment(
                lineHeightMultiple: self.layoutProperties.lineHeightMultiple,
                maximumLineHeight: self.layoutProperties.maximumLineHeight,
                minimumLineHeight: self.layoutProperties.minimumLineHeight
            )
            
            var v2_0 = outsets.top
            var v2_1 = outsets.leading
            v0_0 = v2_0 + v0_0
            v2_0 = v0_0
            var v1_0 = self.stylePadding.top
            var v1_1 = self.stylePadding.leading
            v0_0 = self.stylePadding.bottom
            var v0_1 = self.stylePadding.trailing
            v1_0 = v2_0 + v1_0
            v1_1 = v2_1 + v1_1
            v2_0 = outsets.bottom
            v2_1 = outsets.trailing
            v2_0 = v2_0 + v0_0
            v2_1 = v2_1 + v0_1
            v0_0 = self.layoutProperties.pixelLength
            var v3_0: CGFloat = 1
            
            if v0_0 != v3_0 {
                // <+196>
                v3_0 = v0_0
                let v3_1 = v0_0
                v2_0 = v2_0 / v3_0
                v2_1 = v2_1 / v3_1
                v1_0 = v1_0 / v3_0
                v1_1 = v1_1 / v3_1
                v1_0.round(.up)
                v1_1.round(.up)
                v2_0.round(.up)
                v2_1.round(.up)
                v2_0 = v2_0 * v0_0
                v2_1 = v2_1 * v0_0
                v0_1 = v1_1 * v0_0
                v0_0 = v1_0 * v0_0
            } else {
                // <+184>
                v0_0 = v1_0.rounded(.up)
                v0_1 = v1_1.rounded(.up)
                v2_0.round(.up)
                v2_1.round(.up)
            }
            
            // <+224>
            return EdgeInsets(top: v0_0, leading: v0_1, bottom: v2_0, trailing: v2_1)
        }
        
        override func sizeThatFits(_ size: _ProposedSize) -> CGSize {
            let metrics = self.cache.metrics(
                requestedSize: size.fixingUnspecifiedDimensions(
                    at: CGSize(width: CGFloat.infinity, height: CGFloat.infinity)
                ),
                layoutMargins: self.layoutMargins,
                wantsNumberOfLineFragments: false,
                context: .shared
            )
            
            return metrics.size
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
            if key == VerticalAlignment.lastTextBaseline.key {
                // <+76>
                let metrics = self.cache.metrics(
                    requestedSize: size,
                    layoutMargins: self.layoutMargins,
                    wantsNumberOfLineFragments: false,
                    context: .shared
                )
                
                return metrics.lastBaseline
            }
            
            // <+208>
            if key == VerticalAlignment.firstTextBaseline.key {
                let metrics = self.cache.metrics(
                    requestedSize: size,
                    layoutMargins: self.layoutMargins,
                    wantsNumberOfLineFragments: false,
                    context: .shared
                )
                
                return metrics.firstBaseline
            }
            
            // <+372>
            if key == VerticalAlignment._firstTextLineCenter.key {
                let metrics = self.cache.metrics(
                    requestedSize: size,
                    layoutMargins: self.layoutMargins,
                    wantsNumberOfLineFragments: false,
                    context: .shared
                )
                
                var d0: CGFloat
                if let _computedMaxFontMetrics {
                    // <+640>
                    d0 = _computedMaxFontMetrics.capHeight
                } else if let storage {
                    let maxFontMetrics = storage.maxFontMetrics
                    d0 = maxFontMetrics.capHeight
                    self._computedMaxFontMetrics = maxFontMetrics
                } else {
                     d0 = 0
                    
                    self._computedMaxFontMetrics = NSAttributedString.EncodedFontMetrics(
                        capHeight: 0,
                        ascender: 0,
                        descender: 0,
                        leading: 0,
                        outsets: .zero
                    )
                }
                
                // <+716>
                let d1 = metrics.firstBaseline
                let d2: CGFloat = -0.5
                d0 = d0 * d2
                d0 = d1 + d0
                return d0
            }
            
            // <+576>
            if key == HorizontalAlignment.leadingText.key {
                return self.layoutMargins.leading
            }
            
            // <+648>
            return nil
        }
        
        override func draw(
            in rect: CGRect,
            with size: CGSize,
            applyingMarginOffsets: Bool,
            containsResolvable: Bool,
            context: TextDrawingContext,
            renderer: TextRendererBoxBase?
        ) {
            guard let storage else {
                return
            }
            
            var d9 = size.height
            var d10 = size.width
            var d11 = rect.origin.y
            var d8 = rect.origin.x
            
            var d13 = self.layoutMargins.top
            let d14 = self.layoutMargins.leading
            let d15 = self.layoutMargins.bottom
            var d12 = self.layoutMargins.trailing
            
            // sp + 0xd0
            let metrics = self.cache.metrics(
                requestedSize: CGSize(width: d10, height: d9),
                layoutMargins: EdgeInsets(
                    top: d13,
                    leading: d14,
                    bottom: d15,
                    trailing: d12
                ),
                wantsNumberOfLineFragments: false,
                context: .shared
            )
            
            if let scaleFactorOverride {
                d9 = scaleFactorOverride
            } else {
                let d0 = self.layoutProperties.minScaleFactor
                d9 = 1
                
                if !(d0 == d9) {
                    d9 = metrics.scale
                }
            }
            
            // <+296>
            var d0: CGFloat = 1
            var kitCache: AnyObject? = nil
            
            if !(d9 != d0) && !containsResolvable {
                // <+316>
                kitCache = self.cache.kitCache
            }
            
            d12 = metrics.size.width
            d10 = metrics.size.height
            d0 = metrics.baselineAdjustment
            d11 = d11 + d0
            
            d0 = self.layoutProperties.bodyHeadOutdent
            d13 = d12 + d0
            
            if applyingMarginOffsets {
                let rect = CGRect(x: d8, y: d11, width: d13, height: d10)
                    .inset(by: self.layoutMargins)
                d8 = rect.origin.x
                d11 = rect.origin.y
                d13 = rect.size.width
                d10 = rect.size.height
                var d1 = self.drawingMargins.leading
                d0 = self.layoutMargins.leading
                d0 = d1 - d0
                d8 = d8 + d0
                d0 = self.drawingMargins.top
                d1 = self.layoutMargins.top
                d0 = d0 - d1
                d11 = d11 + d0
            }
            
            // <+452>
            if !self.cache.drawWithRequestedWidth || !(metrics.requestedWidth != .infinity) {
                // <+484>
                d12 = d13
                // <+488>
            } else {
                d12 = metrics.requestedWidth
                
                // <+1540>
                let w9 = self.layoutProperties.multilineTextAlignment
                let w8 = self.layoutProperties.layoutDirection
                
                if w9 == .leading {
                    // <+1588>
                    d0 = 0
                    
                    if w8 != .rightToLeft {
                        // <+1604>
                    } else {
                        d0 = d13 - d12
                    }
                    
                    // <+1604>
                } else if w9 != .center {
                    // <+1612>
                    d0 = 0
                    if w8 != .leftToRight {
                        // <+1604>
                    } else {
                        d0 = d13 - d12
                    }
                    
                    // <+1604>
                } else {
                    d0 = d13 - d12
                    let d1: CGFloat = 0.5
                    d0 = d0 * d1
                    // <+1604>
                }
                
                // <+1604>
                d8 = d8 + d0
                // <+488>
            }
            
            let displayList: RBDisplayList?
            let handler: ((RBDrawingState, Int) -> Void)?
            if
                let context = CoreGraphicsContext.current(),
                let cgContext = context.cgContext,
                let drawingState = unsafe RBDrawingState.fromCGContext(cgContext, nil, nil),
                let _displayList = drawingState.displayList
            {
                // <+608>
                handler = _displayList.cgStyleHandler
                displayList = _displayList
                
                // <+1628>
                let transitions = self.transitions
                if !transitions.isEmpty {
                    let layoutDirection = self.layoutProperties.layoutDirection
                    let transitionStyle = self.layoutProperties.transitionStyle
                    
                    let handler: (RBDrawingState, Int) -> Void = { drawingState, index in
                        // $s7SwiftUI18ResolvedStyledTextC14cgStyleHandlerySo14RBDrawingStatea_SitcSgvgyAF_SitcfU_TA
                        guard transitions.indices.contains(index) else {
                            return
                        }
                        
                        var transition = transitions[index].transition
                        
                        transition.applyEnvironmentValues(
                            style: transitionStyle,
                            layoutDirection: layoutDirection
                        )
                        
                        let rbTransition = transition.rbTransition
                        RBDrawingStateSetTransition(drawingState, rbTransition)
                        
                        // <+192>
                        if
                            case .named(let namedTransition) = transition.storage,
                            case .numericText(let configuration) = namedTransition.name,
                            case .automatic(let value) = configuration.direction
                        {
                            drawingState.setAttribute(value: value as NSNumber, type: .unknown0)
                        }
                    }
                    
                    _displayList.cgStyleHandler = handler
                } else {
                    _displayList.cgStyleHandler = nil
                }
                
                // <+684>
            } else {
                displayList = nil
                handler = nil
                // <+684>
            }
            
            // <+684>
            let lineLimit = self.layoutProperties.lineLimit
            var sp0x6f = false
            
            unsafe storage.enumerateAttribute(
                .kitLink,
                in: NSRange(location: 0, length: storage.length),
                options: []
            ) { attribute, _, stop in
                // $sSo18NSAttributedStringC7SwiftUIE17hasLinkAttributesSbvgyypSg_So8_NSRangeVSpy10ObjectiveC8ObjCBoolVGtXEfU_TA
                /*
                 attribute -> x0 -> x28
                 sp0x6f -> x29 - 0x80
                 stop -> x29 - 0x78
                 */
                // <+308>
                if URL(urlValue: attribute) != nil {
                    sp0x6f = true
                    unsafe stop.pointee = true
                }
            }
            
            // <+984>
            context.$ctx.access { ctx in
                ctx.minimumScaleFactor = 0
                ctx.scaledLineHeight = 0
                ctx.scaledBaselineOffset = 0
                
                if let lineLimit {
                    ctx.maximumNumberOfLines = UInt((lineLimit > 1) ? lineLimit : 1)
                } else {
                    ctx.maximumNumberOfLines = 0
                }
                
                ctx.cachesLayout = true
                ctx.layout = kitCache
                ctx.wantsNumberOfLineFragments = false
                ctx.activeRenderers = sp0x6f ? 8 : 0
                
                ctx.linkTextAttributesProvider = { attributes, index in
                    // $s7SwiftUI18TextDrawingContextC010withStringdE014minScaleFactor9lineLimit8kitCache18useNSLayoutManager2dox12CoreGraphics7CGFloatV_SiSgyXlSgSbxSo08NSStringdE0CXEtlFxAPzXEfU_SDySo012NSAttributedG3KeyaypGSgAT_SitcfU0_
                    var attributes = attributes ?? [:]
                    attributes.removeValue(forKey: .kitForegroundColor)
                    return attributes
                }
                
                d0 = 1
                
                let _stroage: NSAttributedString
                if d9 == d0 {
                    _stroage = storage
                } else {
                    // <+1220>
                    _stroage = storage._ui_attributedSubstring(
                        from: NSRange(location: 0, length: storage.length),
                        scaledByScaleFactor: d9
                    )
                }
                
                // <+1264>
                _stroage.draw(
                    with: CGRect(x: d8, y: d11, width: d12, height: d10),
                    options: NSStringDrawingOptions(rawValue: 0x00100001),
                    context: ctx
                )
            }
            
            if let displayList {
                displayList.cgStyleHandler = handler
            }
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
        /*
         self -> x20 -> x25
         style -> x0 -> x19 + 0xf8
         */
        // <+552>
        if
            let font = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontAttribute.name)],
            let casted = font as? Font
        {
            style.baseFont = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontAttribute.name)] = nil
        }
        
        if
            let foregroundColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.name)],
            let casted = foregroundColor as? Color
        {
            style.color = .explicit(AnyShapeStyle(casted))
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.ForegroundColorAttribute.name)] = nil
        }
        
        if
            let backgroundColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute.name)],
            let casted = backgroundColor as? Color
        {
            style.backgroundColor = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BackgroundColorAttribute.name)] = nil
        }
        
        if
            let strikethroughStyle = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute.name)],
            let casted = strikethroughStyle as? Text.LineStyle
        {
            style.strikethrough = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.StrikethroughStyleAttribute.name)] = nil
        }
        
        if
            let strikethroughColor = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.PrivateStrikethroughColorAttribute.name)],
            let casted = strikethroughColor as? Color
        {
            switch style.strikethrough {
            case .explicit:
                break
            case .implicit, .default:
                var lineStyle = Text.LineStyle.single
                lineStyle.color = casted
                style.strikethrough = .explicit(lineStyle)
            }
            
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.PrivateStrikethroughColorAttribute.name)] = nil
        }
        
        if
            let underlineStyle = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute.name)],
            let casted = underlineStyle as? Text.LineStyle
        {
            style.underline = .explicit(casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.UnderlineStyleAttribute.name)] = nil
        }
        
        if
            let encapsulation = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.EncapsulationAttribute.name)],
            let casted = encapsulation as? Text.Encapsulation
        {
            style.encapsulation = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.EncapsulationAttribute.name)] = nil
        }
        
        if
            let kern = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.KerningAttribute.name)],
            let casted = kern as? CGFloat
        {
            style.kerning = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.KerningAttribute.name)] = nil
        }
        
        if
            let tracking = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TrackingAttribute.name)],
            let casted = tracking as? CGFloat
        {
            style.tracking = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TrackingAttribute.name)] = nil
        }
        
        if
            let baselineOffset = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute.name)],
            let casted = baselineOffset as? CGFloat
        {
            style.baselineOffset = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.BaselineOffsetAttribute.name)] = nil
        }
        
        if let glyphInfo = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.GlyphInfoAttribute.name)] {
            style.glyphInfo = (glyphInfo as! CTGlyphInfo)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.GlyphInfoAttribute.name)] = nil
        }
        
        if
            let textScale = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TextScaleAttribute.name)],
            let casted = textScale as? Text.Scale
        {
            style.scale = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.TextScaleAttribute.name)] = nil
        }
        
        if
            let superscript = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.SuperscriptAttribute.name)],
            let casted = superscript as? Text.Superscript
        {
            style.superscript = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.SuperscriptAttribute.name)] = nil
        }
        
        if
            let customAttributes = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute.name)],
            let casted = customAttributes as? Text.CustomAttributes
        {
            style.customAttributes.insert(contentsOf: casted.attributes, at: 0)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.CustomContainerAttribute.name)] = nil
        }
        
        if
            let fontModifiers = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontModifiersAttribute.name)],
            let casted = fontModifiers as? [AnyFontModifier]
        {
            style.fontModifiers.append(contentsOf: casted)
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.FontModifiersAttribute.name)] = nil
        }
        
        // <+3020>
        if
            let intent = self[NSAttributedString.Key.inlinePresentationIntent],
            let rawValue = intent as? UInt
        {
            let intent = InlinePresentationIntent(rawValue: rawValue)

            if intent.contains(.emphasized) {
                // <+4668>
                style.fontModifiers.append(.static(Font.ItalicModifier.self))
            }
            
            if intent.contains(.stronglyEmphasized) {
                // <+4728>
                style.fontModifiers.append(.static(Font.BoldModifier.self))
            }
            
            if intent.contains(.code) {
                style.fontModifiers.append(.static(Font.MonospacedModifier.self))
                // <+4788>
            }
            
            if intent.contains(.strikethrough) {
                // <+4788>
                style.strikethrough = .explicit(.single)
            }
            
            // <+3160>
            self[NSAttributedString.Key.inlinePresentationIntent] = nil
            // <+3196>
        } else {
            // <+3192>
            // <+3196>
        }
        
        // <+3196>
        if
            style.typesettingConfiguration.language == .automatic,
            let languageIdentifier = self[NSAttributedString.Key.languageIdentifier],
            let casted = languageIdentifier as? String
        {
            style.typesettingConfiguration.language = .explicit(from: casted)
        }
        
        // <+3500>
        if
            let adaptiveImageGlyph = self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute.name)],
            let casted = adaptiveImageGlyph as? AttributedString.AdaptiveImageGlyph
        {
            style.adaptiveImageGlyph = casted
            self[NSAttributedString.Key(rawValue: AttributeScopes.MySwiftUIAttributes.AdaptiveImageGlyphAttribute.name)] = nil
        }
        
        // <+3872>
        if
            let textAlignment = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.CoreTextAttributes.TextAlignmentAttribute.name)),
            let casted = textAlignment as? AttributedString.TextAlignment
        {
            style.alignment = casted
        }
        
        // <+4168>
        if
            let writingDirection = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.FoundationAttributes.WritingDirectionAttribute.name)),
            let casted = writingDirection as? AttributedString.WritingDirection
        {
            style.writingDirection = casted
        }
        
        if
            let lineHeight = self.removeValue(forKey: NSAttributedString.Key(rawValue: AttributeScopes.CoreTextAttributes.LineHeightAttribute.name)),
            let casted = lineHeight as? AttributedString.LineHeight
        {
            style.lineHeight = casted
        }
        
        // <+4636>
    }
    
    mutating func setShadow(shadowStyle: ResolvedShadowStyle) {
        assertUnimplemented()
    }
}

extension Text.ResolvedProperties.Paragraph {
    mutating func style(
        environment: EnvironmentValues,
        alignment: AttributedString.TextAlignment?,
        writingDirection: AttributedString.WritingDirection?,
        lineHeight: AttributedString.LineHeight?
    ) -> NSParagraphStyle {
        if let cachedStyle {
            return cachedStyle
        }
        
        let paragraphStyle = makeParagraphStyle(
            environment: environment,
            alignment: alignment,
            fallbackAlignment: .layoutBased,
            writingDirection: writingDirection,
            fallbackWritingDirection: .contentBased,
            lineHeight: lineHeight
        )
        
        paragraphStyle.setCompositionLanguage(self.compositionLanguage)
        
        if environment.shouldRedactContent {
            // <+316>
            paragraphStyle.setFullyJustified(true)
            
            if paragraphStyle.baseWritingDirection == .natural {
                paragraphStyle.baseWritingDirection = (environment.layoutDirection == .rightToLeft) ? .rightToLeft : .leftToRight
            }
            
            // <+436>
            paragraphStyle.lineBreakMode = .byCharWrapping
        }
        
        self.cachedStyle = paragraphStyle
        return paragraphStyle
    }
}

extension Text.Style {
    func resolveAccessibilitySpeechAttributes(into: inout [NSAttributedString.Key: Any], environment: EnvironmentValues, options: AccessibilityCore.TextResolutionOptions) {
        assertUnimplemented()
    }
    
    func resolveAccessibilityTextAttributes(into: inout [NSAttributedString.Key: Any], environment: EnvironmentValues) {
        assertUnimplemented()
    }
}
