#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SFSSymbolAssetInfo : NSObject
+ (SFSSymbolAssetInfo * _Nullable)infoForName:(NSString *)name allowsPrivate:(BOOL)allowsPrivate locale:(NSLocale * _Nullable)locale;
@property (readonly) NSBundle *bundle;
@end

NS_ASSUME_NONNULL_END
