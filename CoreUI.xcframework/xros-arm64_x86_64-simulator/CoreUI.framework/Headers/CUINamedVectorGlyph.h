#import <CoreUI/CUINamedLookup.h>
#import <CoreUI/CUIVectorGlyphLayer.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUINamedVectorGlyph : CUINamedLookup
@property (readonly, nonatomic) BOOL isFlippable;
@property (readonly, nonatomic) CGPoint metricCenter;
- (NSArray<CUIVectorGlyphLayer *> * _Nullable)monochromeLayers;
- (CGFloat)scale;
@end

NS_ASSUME_NONNULL_END
