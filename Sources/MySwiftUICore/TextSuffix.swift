// 3A0E49913D84545BECD562BC22E4DF1C

extension EnvironmentValues {
    @inline(always) // 원래 없음
    var textSuffix: ResolvedTextSuffix {
        return self[TextSuffixKey.self]
    }
}

fileprivate struct TextSuffixKey : EnvironmentKey {
    static var defaultValue: ResolvedTextSuffix {
        return .none
    }
}
