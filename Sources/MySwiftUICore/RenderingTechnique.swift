private import Foundation

package enum RenderingTechnique : UInt8, Hashable, Codable {
    case texture
    case perspectiveCorrect
}

extension RenderingTechnique {
    package static let defaultTextValue: RenderingTechnique = {
        guard let defaults = UserDefaults(suiteName: "com.apple.UIKit") else {
            return .perspectiveCorrect
        }
        
        return defaults.bool(forKey: "SwiftUIPCTTextDisabled") ? .texture : .perspectiveCorrect
    }()
    
    static let defaultImageValue: RenderingTechnique = {
        guard let defaults = UserDefaults(suiteName: "com.apple.UIKit") else {
            return .perspectiveCorrect
        }
        
        return defaults.bool(forKey: "SwiftUIPCTImageDisabled") ? .texture : .perspectiveCorrect
    }()
}
