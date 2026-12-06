#import "include/NSAttributedString+MySwiftUI.h"

@implementation NSAttributedString (SPI)

- (BOOL)mySwiftUI_isEmptyOrTerminatedByParagraphSeparator {
    NSUInteger length = self.length;
    if (length == 0) {
        return YES;
    }
    
    unichar w20 = [self.string characterAtIndex:length - 1];
    uint32_t w8 = (uint32_t)w20 - 0xeu;
    uint32_t w9 = 0x201b;
    uint32_t w11 = 0x2029;
    
    BOOL result = (w20 == w11);
    result = (w20 == 0xd) ? YES : result;
    result = (w20 == 0xa) ? YES : result;
    result = (w8 < w9) ? NO : result;
    
    return result;
}

- (instancetype)initMySwiftUIAttributedStringWithFormat:(NSAttributedString *)format options:(NSAttributedStringFormattingOptions)options locale:(nullable NSLocale *)locale arguments:(va_list)arguments {
    return [self initWithFormat:format options:options locale:locale arguments:arguments];
}

@end
