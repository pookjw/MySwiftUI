#import <UIKit/UIKit.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

UIKIT_EXTERN const UIApplication * _Nullable UIApp NS_SWIFT_UI_ACTOR;
UIKIT_EXTERN UIContentSizeCategory _UIApplicationDefaultContentSizeCategory(void);

@interface UIApplication (Private)
- (void)_performBlockAfterCATransactionCommits:(void (^)(void))block NS_SWIFT_NAME(_performBlockAfterCATransactionCommits(_:));
- (id _Nullable)_extendLaunchTest;
- (UISceneSessionRole _Nullable)_preferredDefaultSceneSessionRole;
- (void)_setupDefaultEnvironmentWithScreen:(id)screen;
- (void)_saveRestorationUserActivityStateForScene:(UIScene *)scene;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
