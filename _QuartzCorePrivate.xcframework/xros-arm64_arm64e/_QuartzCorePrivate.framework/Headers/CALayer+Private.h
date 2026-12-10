#import <QuartzCore/QuartzCore.h>
#import <_QuartzCorePrivate/CAPresentationModifier.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

CG_EXTERN id _Nullable CALayerGetDelegate(CALayer *layer);
CG_EXTERN CALayer * _Nullable CALayerGetSuperlayer(CALayer *layer);
CG_EXTERN void CALayerMapGeometry(CALayer * _Nullable, CALayer *, void (*)(void * _Nullable, CATransform3D), void (*)(void * _Nullable, CATransform3D), void * _Nullable);

CA_EXTERN CALayerContentsFormat const kCAContentsFormatAutomaticSPI NS_SWIFT_NAME (automaticSPI);
CA_EXTERN CALayerContentsFormat const kCAContentsFormatA8 NS_SWIFT_NAME (a8);

@interface CALayer (Private)
@property BOOL allowsDisplayCompositing;
@property BOOL allowsGroupBlending;
@property BOOL allowsHitTesting;
@property (getter=isSeparated) BOOL separated;
@property (copy) NSArray<CAPresentationModifier *> *presentationModifiers;
@property BOOL allowsEdgeAntialiasing;
@property CGFloat contentsEDRStrength;
@property CGFloat contentsCDRStrength;
@property BOOL hitTestsAsOpaque;
@property unsigned int separatedState;
@property (nullable) CGColorRef contentsMultiplyColor;
@property unsigned int disableUpdateMask;
@property BOOL needsLayoutOnGeometryChange;
- (void)addPresentationModifier:(CAPresentationModifier *)modifier NS_SWIFT_NAME(addPresentationModifier(_:));
- (void)removePresentationModifier:(CAPresentationModifier *)modifier NS_SWIFT_NAME(removePresentationModifier(_:));
- (BOOL)hasBeenCommitted;
- (void)setCoordinatedAnimationDelegate;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
