#import "include/UIContentSizeCategory+SwiftUI.h"
@import _UIKitPrivate;

UIContentSizeCategory _UIApplicationDefaultContentSizeCategory(void) {
    return [UIApplication _defaultContentSizeCategory];
}
