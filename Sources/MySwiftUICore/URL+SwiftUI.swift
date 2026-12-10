internal import Foundation

extension URL {
    init?(urlValue: Any?) {
        if let casted = urlValue as? URL {
            self = casted
        } else if let casted = urlValue as? String {
            self.init(string: casted)
        } else {
            return nil
        }
    }
}
