#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSAttributedString (SPI)
@property (nonatomic, readonly) BOOL mySwiftUI_isEmptyOrTerminatedByParagraphSeparator NS_SWIFT_NAME(isEmptyOrTerminatedByParagraphSeparator);
- (instancetype)initMySwiftUIAttributedStringWithFormat:(NSAttributedString *)format options:(NSAttributedStringFormattingOptions)options locale:(nullable NSLocale *)locale arguments:(va_list)arguments;
@end

NS_ASSUME_NONNULL_END
