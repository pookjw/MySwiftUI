#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

NS_SWIFT_NAME(CoreGraphicsContext)
@interface MySwiftUI_CoreGraphicsContext : NSObject
+ (MySwiftUI_CoreGraphicsContext * _Nullable)current;
@property (nonatomic, readonly, nullable) CGContextRef CGContext;
- (instancetype)initWithCGContext:(CGContextRef)context;
- (BOOL)__createsImages;
- (void)pop;
- (void)push;
@end

NS_ASSUME_NONNULL_END
