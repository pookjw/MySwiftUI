#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSAttributedString (Private)
- (NSAttributedString *)_ui_attributedSubstringFromRange:(NSRange)range scaledByScaleFactor:(CGFloat)scaleFactor;
@end

NS_ASSUME_NONNULL_END
