// F6FDB4407D068E43B806AD0D17CCA5F8
internal import CoreGraphics

extension EnvironmentValues {
    var _visionOSGlyphOnlyButtonNudgingMetrics: [String: CGSize]? {
        get {
            return self[VisionOSGlyphOnlyButtonNudgingMetrics.self]
        }
        set {
            self[VisionOSGlyphOnlyButtonNudgingMetrics.self] = newValue
        }
    }
}

fileprivate struct VisionOSGlyphOnlyButtonNudgingMetrics : EnvironmentKey {
    static var defaultValue: [String: CGSize]? {
        return nil
    }
}
