#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSParagraphStyle (Private)
- (NSCompositionLanguage)compositionLanguage;
- (NSBaselineIntervalType)baselineIntervalType;
- (CGFloat)baselineInterval;
- (BOOL)isFullyJustified; 
- (NSTextHorizontalAlignment)horizontalAlignment;
- (NSLineBreakMode)secondaryLineBreakMode; 
- (BOOL)spansAllLines;
@end

NS_ASSUME_NONNULL_END
