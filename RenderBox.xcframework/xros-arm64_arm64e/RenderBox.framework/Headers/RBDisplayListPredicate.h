#import <Foundation/Foundation.h>
#import <RenderBox/Defines.h>
#import <RenderBox/RBDisplayListContents.h>

NS_ASSUME_NONNULL_BEGIN

@interface RBDisplayListPredicate : NSObject
@property (nonatomic) BOOL invertsResult;
- (void)removeAll;
- (void)addConditionWithFillColor:(RBColor)color colorSpace:(RBColorSpace)colorSpace;
- (id<RBDisplayListContents>)copyFilteredDisplayList:(id<RBDisplayListContents>)contents;
@end

NS_ASSUME_NONNULL_END
