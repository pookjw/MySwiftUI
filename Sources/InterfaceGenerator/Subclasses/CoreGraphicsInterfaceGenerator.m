#import "CoreGraphicsInterfaceGenerator.h"

@implementation CoreGraphicsInterfaceGenerator

+ (NSString *)frameworkName {
    return @"_CoreGraphicsPrivate";
}

+ (NSString *)originalFrameworkName {
    return @"CoreGraphics";
}

@end
