#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSMutableParagraphStyle (Private)
- (void)setCompositionLanguage:(NSCompositionLanguage)compositionLanguage;
- (void)setFullyJustified:(BOOL)fullyJustified;
@end

NS_ASSUME_NONNULL_END
