#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSAttributedString (MySwiftUI)
@property (nonatomic, readonly) BOOL isEmptyOrTerminatedByParagraphSeparator;
- (instancetype)initSwiftUIAttributedStringWithFormat:(NSAttributedString *)format options:(NSAttributedStringFormattingOptions)options locale:(nullable NSLocale *)locale arguments:(va_list)arguments;
@end

NS_ASSUME_NONNULL_END
