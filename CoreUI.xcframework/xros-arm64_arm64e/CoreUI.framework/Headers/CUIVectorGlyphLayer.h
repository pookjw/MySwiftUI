#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUIVectorGlyphLayer : NSObject
@property (readonly, nonatomic) CGFloat opacity;
@property (readonly, retain, nonatomic, nullable) NSArray<NSString *> *tags;
- (CGPathRef _Nullable)shape;
@end

NS_ASSUME_NONNULL_END
