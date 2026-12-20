internal import UIKit

@MainActor
class PPTTestBridge {
    weak var host: (UIView & ViewRendererHost)?
    private(set) var shouldUpdateEnvironment: Bool
    private var testCase: PPTTestCase? {
        didSet {
            assertUnimplemented()
        }
    }
    
    init(host: (UIView & ViewRendererHost)?, shouldUpdateEnvironment: Bool, testCase: PPTTestCase?) {
        self.host = host
        self.shouldUpdateEnvironment = shouldUpdateEnvironment
        self.testCase = testCase
    }
    
    fileprivate func reset() {
        assertUnimplemented()
    }
    
    // TODO
}

struct PPTTestCase {
    // TODO
}
