#import <UIKit/UIKit.h>
#import <BaseBoard/BaseBoard.h>
#import <_UIKitPrivate/UIKeyboardSceneDelegate.h>
#import <_UIKitPrivate/_UICornerInsets.h>
#import <_UIKitPrivate/_UIGestureRecognizerContainer.h>
#import <_UIKitPrivate/_UIBaselineOffsetPair.h>
#import <_UIKitPrivate/UIHitTestContext.h>
#import <_UIKitPrivate/UILayoutAxes.h>
#import <_UIKitPrivate/UITraitChangeObservableInternal.h>
#import <_UIKitPrivate/UIPlatterGroundingShadowVisibility.h>
#import <_UIKitPrivate/UIRealityCoordinateSpace.h>
#import <CoreRE/CoreRE.h>
#import <_QuartzCorePrivate/_QuartzCorePrivate.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

UIKIT_EXTERN BOOL _UIViewMaskingConfigurationSPIEnabled(void) API_DEPRECATED("No longer supported", ios(26.0, 26.4));

typedef NS_ENUM(NSInteger, _UIViewSeparatedState) {
    _UIViewSeparatedStateNone = 0,
    _UIViewSeparatedStateSeparated = 1,
    _UIViewSeparatedStateTracked = 2
};

typedef NSString * _UIViewSeparatedStateRequestReason NS_TYPED_EXTENSIBLE_ENUM;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonUnspecified;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonAudioSource;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonPlatter;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonPresentation;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonOffsetLayer;
UIKIT_EXTERN _UIViewSeparatedStateRequestReason const _UIViewSeparatedStateRequestReasonLookToScroll;

@interface UIView (Private) <UITraitChangeObservableInternal, _UIGestureRecognizerContainer, UIRealityCoordinateSpace>
+ (BOOL)_supportsInvalidatingFocusCache;
@property (nonatomic, readonly) BOOL _layoutHeightDependsOnWidth;
@property (nonatomic, readonly, nullable) UIKeyboardSceneDelegate *keyboardSceneDelegate;
@property (nonatomic, setter=_setSafeAreaCornerInsets:) _UICornerInsets _safeAreaCornerInsets;
@property (nonatomic, getter=_isFocusInteractionEnabled, setter=_setFocusInteractionEnabled:) BOOL focusInteractionEnabled;
@property (nonatomic) BOOL allowsGroupOpacity;
@property (nonatomic) BOOL allowsGroupBlending;
@property (nonatomic, setter=_setUsesPerspectiveCorrectRendering:) BOOL _usesPerspectiveCorrectRendering;
@property (nonatomic, setter=_setPreferredGroundingShadowVisibility:) _UIPlatterGroundingShadowVisibility _preferredGroundingShadowVisibility;
@property (nonatomic, setter=_setExternalHitTestingId:) REEntityID _externalHitTestingId;
@property (nonatomic, readonly, nullable) REEntity _reEntity;
@property (nonatomic, setter=_setClipsToREBounds:) BOOL _clipsToREBounds;
@property (nonatomic, readonly) UILayoutAxes _axesForDerivingIntrinsicContentSizeFromLayoutSize;
@property (readonly, nonatomic, nullable) id<_UIGestureRecognizerContainer> _parentGestureRecognizerContainer NS_SWIFT_NAME(_parentContainer);
@property (nonatomic, readonly) NSArray<id<_UIGestureRecognizerContainer>> *_childGestureRecognizerContainers NS_SWIFT_NAME(_childContainers);
@property (nonatomic, readonly) Class _intelligenceBaseClass;
@property (nonatomic, getter=safeAreaInsets, setter=setSafeAreaInsets:) UIEdgeInsets msui_safeAreaInsets;
@property (nonatomic, setter=_setViewDelegateContentOverlayInsetsAreClean:) BOOL _viewDelegateContentOverlayInsetsAreClean;
@property (readonly, nonatomic) BOOL _wantsConstraintBasedLayout;
+ (void)_animateWithAnimationSettings:(BSAnimationSettings * _Nullable)animationSettings animations:(void (^)(void))animations completion:(void (^)(UIViewAnimatingPosition position))completion;
+ (BOOL)_isInAnimationBlockWithAnimationsEnabled;
+ (CGFloat)_currentAnimationDuration;
+ (UIViewAnimationCurve)_currentAnimationCurve;
- (instancetype)_initWithLayer:(CALayer *)layer;
- (__kindof UIViewController * _Nullable)_viewControllerForAncestor;
- (BOOL)_ancestorHasInvertFilterApplied;
- (UIColor * _Nullable)_undimmedTintColor;
- (void)_invalidateSubviewCache;
- (void)_unregisterForGeometryChanges;
- (BOOL)_shouldAnimatePropertyWithKey:(NSString * _Nullable)key;
- (BOOL)_shouldNotifyGeometryObservers;
- (void)_registerForGeometryChanges;
- (_UIBaselineOffsetPair)_baselineOffsetsAtSize:(CGSize)size;
- (void)_didChangeToFirstResponder:(UIResponder * _Nullable)responder;
- (void)_geometryChanged:(const void *)context forAncestor:(UIView * _Nullable)ancestor;
- (UIResponder<_UIGestureRecognizerContainer> * _Nullable)_hitTestWithContext:(_UIHitTestContext * _Nullable)context;
- (void)_safeAreaCornerInsetsDidChange;
- (CGSize)_layoutSizeThatFits:(CGSize)size fixedAxes:(UIAxis)axes;
- (UILayoutPriority)_priorityForEngineHostConstraints;
- (void)_setHostsLayoutEngine:(BOOL)hostsLayoutEngine;
- (UITraitCollection *)_traitCollectionForChildEnvironment:(id<UITraitEnvironment>)environment;
- (void)_updateSafeAreaInsets;
- (id<UITraitChangeRegistration>)_registerForTraitTokenChanges:(NSArray<id<_UITraitTokenProtocol>> *)changes withHandler:(UITraitChangeHandler)handler;
- (id<UITraitChangeRegistration>)_registerForTraitTokenChanges:(NSArray<id<_UITraitTokenProtocol>> *)changes withTarget:(id)target action:(SEL)action;
- (void)_noteTraitsDidChangeRecursively;
- (CAPoint3D)convertPoint:(CAPoint3D)point fromRealityCoordinateSpace:(id<UIRealityCoordinateSpace> _Nullable)coordinateSpace;
- (CAPoint3D)convertPoint:(CAPoint3D)point toRealityCoordinateSpace:(id<UIRealityCoordinateSpace> _Nullable)coordinateSpace;
- (void)_requestSeparatedState:(_UIViewSeparatedState)state withReason:(_UIViewSeparatedStateRequestReason)reason;
- (void)_setSeparatedValue:(id _Nullable) value forKey:(NSString *)key;
- (void)_requestRemoteEffects:(NSArray<CARemoteEffect *> *)effects forKey:(NSString *)key;
- (void)_setHiddenForReuse:(BOOL)hiddenForReuse;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
