#import <UIKit/UIKit.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

UIKIT_EXTERN float UIAnimationDragCoefficient(void);

typedef struct NS_SWIFT_SENDABLE API_AVAILABLE(watchos(2.0)) _UIEdgeInsets3D {
    CGFloat top, left, bottom, right, front, back;
} _UIEdgeInsets3D;

UIKIT_EXTERN const _UIEdgeInsets3D _UIEdgeInsets3DZero NS_SWIFT_NAME(_UIEdgeInsets3D.zero);

typedef NS_ENUM(NSInteger, _UIBreakthroughMode) {
    _UIBreakthroughModeNone = 0
};

typedef NS_ENUM(NSInteger, _UIUserInterfacePresentationSemanticContext) {
    _UIUserInterfacePresentationSemanticContextNone = 0,
    _UIUserInterfacePresentationSemanticContextUnspecified = 1,
    _UIUserInterfacePresentationSemanticContextSheet = 2,
    _UIUserInterfacePresentationSemanticContextPopover = 3
};

typedef NS_ENUM(NSInteger, _UIHDRHeadroomUsage) {
    _UIHDRHeadroomUsageUnknown0 = 0,
    _UIHDRHeadroomUsageUnknown1 = 1
};

NS_HEADER_AUDIT_END(nullability, sendability)
