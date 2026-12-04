// 4330A474F53D66045762501ED6F8A749
internal import Foundation

extension Color.Resolved {
    var kitColor: NSObject {
        assertUnimplemented()
    }
}

extension Color.ResolvedHDR {
    var kitColor: NSObject {
        return self.base.kitColor
    }
}
