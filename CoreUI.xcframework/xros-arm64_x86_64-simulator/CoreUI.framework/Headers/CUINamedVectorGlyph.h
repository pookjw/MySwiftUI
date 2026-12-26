#import <CoreUI/CUINamedLookup.h>
#import <CoreUI/CUIVectorGlyphLayer.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreUI/CUIVectorGlyphGraphicVariantOptions.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUINamedVectorGlyph : CUINamedLookup
@property (readonly, nonatomic) CGFloat baselineOffset;
@property (readonly, nonatomic) CGFloat capHeight;
@property (readonly, nonatomic) CGRect alignmentRect;
@property (readonly, nonatomic) CGRect contentBounds;
@property (readonly, nonatomic) BOOL isFlippable;
@property (readonly, nonatomic) CGPoint metricCenter;
@property (readonly, nonatomic) CGRect interiorAlignmentRect;
- (NSArray<CUIVectorGlyphLayer *> * _Nullable)monochromeLayers;
- (CGFloat)scale;
- (__kindof CUINamedVectorGlyph * _Nullable)graphicVariantWithOptions:(CUIVectorGlyphGraphicVariantOptions *)options;
@end

NS_ASSUME_NONNULL_END
