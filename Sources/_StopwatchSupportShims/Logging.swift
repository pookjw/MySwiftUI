internal import os.log

extension OSLog {
    static let stopwatchSupport = OSLog(subsystem: "com.apple.StopwatchSupport", category: "StopwatchSupport")
    static let cadenza = OSLog(subsystem: "com.apple.StopwatchSupport", category: "Cadenza")
}
