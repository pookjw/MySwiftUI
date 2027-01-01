#import <UIKit/UIKit.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

@interface UIImageSymbolConfiguration (Private)
- (BOOL)_hasSpecifiedHierarchicalColors;
- (BOOL)_hasSpecifiedPaletteColors;
- (BOOL)_prefersMulticolor;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
