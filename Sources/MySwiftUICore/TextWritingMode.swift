extension Text {
    struct WritingMode {
        private(set) var storage: Text.WritingMode.Storage
    }
}

extension Text.WritingMode {
    enum Storage {
        case horizontalTopToBottom
        case verticalRightToLeft
    }
}
