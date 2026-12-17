#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

@protocol RBDisplayListContents <NSObject>
@property (readonly, nonatomic, getter=isEmpty) BOOL empty;
@property (readonly, nonatomic) CGRect boundingRect;
- (void)renderInContext:(CGContextRef)context options:(NSDictionary<RBDisplayListRenderKey, id> * _Nullable)options;
// TODO
@end

NS_ASSUME_NONNULL_END

@protocol _RBDisplayListContents <RBDisplayListContents>
// TODO
@end
