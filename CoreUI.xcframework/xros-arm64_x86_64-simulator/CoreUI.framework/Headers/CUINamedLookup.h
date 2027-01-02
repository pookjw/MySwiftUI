#import <CoreUI/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUINamedLookup : NSObject
@property (copy, nonatomic, nullable) NSString *name;
@property (nonatomic, readonly) CUIUserInterfaceLayoutDirection layoutDirection;
@property (nonatomic, readonly, nullable) NSString *appearance;
@end

NS_ASSUME_NONNULL_END
