#import <CoreUI/CUINamedLookup.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUINamedImage : CUINamedLookup
@property (nonatomic, readonly, nullable) CGImageRef image;
@property (nonatomic, readonly) CGSize size;
@property (nonatomic, readonly) CGFloat scale;
@property (nonatomic, readonly) BOOL preservedVectorRepresentation;
@property (nonatomic, readonly) CUITemplateRenderingMode templateRenderingMode;
@property (nonatomic, readonly) BOOL isStructured;
@property (nonatomic, readonly) BOOL isFlippable;
@property (nonatomic, readonly) BOOL hasSliceInformation;
@property (nonatomic, readonly) int exifOrientation;
@property (nonatomic, readonly) CUIEdgeInsets edgeInsets;
@property (readonly, nonatomic) CUIResizingMode resizingMode;
@end

NS_ASSUME_NONNULL_END
