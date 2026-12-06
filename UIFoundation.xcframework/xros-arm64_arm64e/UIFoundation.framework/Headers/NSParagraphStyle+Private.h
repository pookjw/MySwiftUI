#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSParagraphStyle (Private)
- (NSCompositionLanguage)compositionLanguage;
- (BOOL)isFullyJustified; 
@end

NS_ASSUME_NONNULL_END
