#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSStringDrawingContext (Private)
@property (nonatomic) BOOL wrapsForTruncationMode;
@property (nonatomic) BOOL wantsBaselineOffset;
@property (nonatomic) BOOL wantsScaledBaselineOffset;
@property (nonatomic) BOOL wantsScaledLineHeight;
@property (nonatomic) BOOL cachesLayout;
@end

NS_ASSUME_NONNULL_END
