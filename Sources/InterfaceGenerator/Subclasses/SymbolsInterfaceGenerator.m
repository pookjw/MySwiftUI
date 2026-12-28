#import "SymbolsInterfaceGenerator.h"

@implementation SymbolsInterfaceGenerator

+ (NSString *)frameworkName {
    return @"_SymbolsPrivate";
}

+ (NSString *)originalFrameworkName {
    return @"Symbols";
}

@end
