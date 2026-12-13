#import "include/NSCharacterSet+SwiftUI.h"
@import CoreEmoji;

@implementation NSCharacterSet (IC)

+ (NSCharacterSet *)mySwiftUI_ic_emojiCharacterSet {
    return CEMGetSharedEmojiCharacterSet();
}

@end
