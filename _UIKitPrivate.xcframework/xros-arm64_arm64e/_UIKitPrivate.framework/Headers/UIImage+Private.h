#import <UIKit/UIKit.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

@interface UIImage (Private)
@property (readonly, nonatomic) BOOL _hasImageAsset;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
