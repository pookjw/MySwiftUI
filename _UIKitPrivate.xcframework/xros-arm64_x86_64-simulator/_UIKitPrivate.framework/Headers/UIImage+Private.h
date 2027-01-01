#import <UIKit/UIKit.h>
#import <_UIKitPrivate/_UIImageContent.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

@interface UIImage (Private)
@property (readonly, nonatomic) BOOL _hasImageAsset;
- (__kindof _UIImageContent *)content;
- (NSBundle * _Nullable)_bundle;
- (IOSurfaceRef _Nullable)ioSurface;
- (UIEdgeInsets)contentInsets; 
@end

NS_HEADER_AUDIT_END(nullability, sendability)
