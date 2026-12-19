// 52803FDE2123C3846E0286DE7934BA01
public import CoreGraphics

extension View {
    @inlinable nonisolated public func minimumScaleFactor(_ factor: CGFloat) -> some View {
        environment(\.minimumScaleFactor, factor)
    }
}

extension Text {
    public enum TruncationMode : Sendable, Hashable {
        case head
        case tail
        case middle
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public enum Case : Sendable {
        case uppercase
        case lowercase
    }
}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension Text.Case : Hashable, CodableByProxy {
    package func serialize(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package static func deserialize(from decoder: Decoder) throws -> Text.Case {
        assertUnimplemented()
    }
    
    package var codingProxy: CodableTextCase {
        assertUnimplemented()
    }
    
    package static func unwrap(codingProxy: CodableTextCase) -> Text.Case {
        assertUnimplemented()
    }
}

extension Text.TruncationMode : ProtobufEnum {
    package var protobufValue: UInt {
        assertUnimplemented()
    }
    
    package init?(protobufValue: UInt) {
        assertUnimplemented()
    }
}

@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension View {
    @inlinable nonisolated public func textCase(_ textCase: Text.Case?) -> some View {
        environment(\.textCase, textCase)
    }
}

fileprivate struct TextCaseKey : EnvironmentKey {
    static var defaultValue: Text.Case? {
        return nil
    }
}

package enum CodableTextCase : Codable, Hashable {
    case uppercase
    case lowercase
    
    init(_ textCase: Text.Case) {
        assertUnimplemented()
    }
    
    var textCase: Text.Case {
        assertUnimplemented()
    }
    
    package func encode(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package init(from decoder: any Decoder) throws {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    public var multilineTextAlignment: TextAlignment {
        get {
            return self[TextAlignmentKey.self] ?? .leading
        }
        set {
            self[TextAlignmentKey.self] = newValue
        }
    }
    
    public var truncationMode: Text.TruncationMode {
        get {
            return self[TruncationModeKey.self] ?? .tail
        }
        set {
            self[TruncationModeKey.self] = newValue
        }
    }
    
    public var minimumScaleFactor: CGFloat {
        get {
            return self[MinimumScaleFactorKey.self]
        }
        set {
            let d0 = newValue
            let d1: CGFloat = 1
            let d2: CGFloat = 0
            
            let d8: CGFloat
            if !(d0 > d1) {
                if d0 <= d2 {
                    d8 = d1
                } else {
                    d8 = d0
                }
            } else {
                d8 = d1
            }
            
            self[MinimumScaleFactorKey.self] = d8
        }
    }
    
    @available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
    public var textCase: Text.Case? {
        get {
            return self[TextCaseKey.self]
        }
        set {
            self[TextCaseKey.self] = newValue
        }
    }
    
    var avoidsOrphans: Bool {
        get {
            return self[AvoidsOrphansKey.self]
        }
        set {
            self[AvoidsOrphansKey.self] = newValue
        }
    }
    
    var bodyHeadOutdent: CGFloat {
        get {
            return self[BodyHeadOutdentKey.self]
        }
        set {
            self[BodyHeadOutdentKey.self] = newValue
        }
    }
    
    public var allowsTightening: Bool {
        get {
            return self[AllowsTighteningKey.self]
        }
        set {
            self[AllowsTighteningKey.self] = newValue
        }
    }
    
    public var lineSpacing: CGFloat {
        get {
            return self[LineSpacingKey.self]
        }
        set {
            self[LineSpacingKey.self] = newValue
        }
    }
    
    @inline(always) // 원래 없음
    var lineHeightMultiple: CGFloat {
        get {
            return self[LineHeightMultipleKey.self]
        }
        set {
            self[LineHeightMultipleKey.self] = newValue
        }
    }
    
    var maximumLineHeight: CGFloat {
        get {
            return self[MaximumLineHeightKey.self]
        }
        set {
            self[MaximumLineHeightKey.self] = newValue
        }
    }
    
    var minimumLineHeight: CGFloat {
        get {
            return self[MinimumLineHeightKey.self]
        }
        set {
            self[MinimumLineHeightKey.self] = newValue
        }
    }
    
    var hyphenationFactor: CGFloat {
        get {
            return self[HyphenationFactorKey.self]
        }
        set {
            self[HyphenationFactorKey.self] = newValue
        }
    }
    
    var hyphenationDisabled: Bool {
        get {
            return self[HyphenationDisabledKey.self]
        }
        set {
            self[HyphenationDisabledKey.self] = newValue
        }
    }
}

fileprivate struct AvoidsOrphansKey : EnvironmentKey {
    static var defaultValue: Bool {
        return true
    }
}

fileprivate struct BodyHeadOutdentKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct AllowsTighteningKey : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}

fileprivate struct TruncationModeKey : EnvironmentKey {
    static var defaultValue: Text.TruncationMode? {
        return nil
    }
}

fileprivate struct LineSpacingKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct LineHeightMultipleKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

struct MaximumLineHeightKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

struct MinimumLineHeightKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct HyphenationFactorKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 0
    }
}

fileprivate struct HyphenationDisabledKey : EnvironmentKey {
    static var defaultValue: Bool {
        return false
    }
}

fileprivate struct TextAlignmentKey : EnvironmentKey {
    static var defaultValue: TextAlignment? {
        return nil
    }
}

struct MinimumScaleFactorKey : EnvironmentKey {
    static var defaultValue: CGFloat {
        return 1
    }
}
