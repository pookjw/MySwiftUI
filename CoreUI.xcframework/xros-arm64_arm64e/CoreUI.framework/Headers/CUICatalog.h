#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUICatalog : NSObject
- (nullable instancetype)initWithName:(NSString *)name fromBundle:(NSBundle * _Nullable)bundle;
- (nullable instancetype)initWithName:(NSString *)name fromBundle:(NSBundle * _Nullable)bundle error:(NSError * __autoreleasing _Nullable * _Nullable)error NS_SWIFT_NAME(CUICatalog.init(_name:from:error:));
@end

NS_ASSUME_NONNULL_END
