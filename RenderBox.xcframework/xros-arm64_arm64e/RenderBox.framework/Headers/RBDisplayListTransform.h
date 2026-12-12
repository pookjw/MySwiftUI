#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface RBDisplayListTransform : NSObject <NSCopying>
- (void)removeAll;
- (void) addColorReplacementFrom:(RBColor)fromColor to:(RBColor)toColor colorSpace:(RBColorSpace)colorSpace;
- (void)addConditionWithFillColor:(RBColor)color colorSpace:(RBColorSpace)colorSpace;
- (id<RBDisplayListContents>)copyApplyingToDisplayList:(id<RBDisplayListContents>)contents;
@end

NS_ASSUME_NONNULL_END
