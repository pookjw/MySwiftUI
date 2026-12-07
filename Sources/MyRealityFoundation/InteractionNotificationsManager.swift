// 4072644E22B94B93EBF2298410F7502A
private import Foundation

final class InteractionNotificationsManager {
    @safe static nonisolated(unsafe) let sharedManager = InteractionNotificationsManager()
    
    @inline(__always) // 원래 없음
    private init() {
        NotificationCenter
            .default
            .addObserver(
                self,
                selector: #selector(InteractionNotificationsManager.notificationTriggerDidPost(notification:)),
                name: __RKCustomTriggerNotification.name,
                object: nil
            )
    }
    
    deinit {
        NotificationCenter
            .default
            .removeObserver(self, name: __RKCustomTriggerNotification.name, object: nil)
    }
    
    @objc(notificationTriggerDidPostWithNotification:) fileprivate func notificationTriggerDidPost(notification: Notification) {
        assertUnimplemented()
    }
}
