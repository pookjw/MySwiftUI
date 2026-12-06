#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSMutableParagraphStyle (Private)
- (void)setCompositionLanguage:(NSCompositionLanguage)compositionLanguage;
- (void)setBaselineIntervalType:(NSBaselineIntervalType)baselineIntervalType;
- (void)setBaselineInterval:(CGFloat)baselineInterval;
- (void)setFullyJustified:(BOOL)fullyJustified;
- (void)setHorizontalAlignment:(NSTextHorizontalAlignment)horizontalAlignment;
- (void)setSecondaryLineBreakMode:(NSLineBreakMode)secondaryLineBreakMode; 
- (void)setSpansAllLines:(BOOL)spansAllLines;
@end

NS_ASSUME_NONNULL_END
