#import <UIFoundation/Defines.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSStringDrawingContext (Private)
@property (nonatomic) BOOL wantsNumberOfLineFragments;
@property (nonatomic) BOOL wrapsForTruncationMode;
@property (nonatomic) NSUInteger maximumNumberOfLines;
@property (nonatomic) BOOL wantsBaselineOffset;
@property (nonatomic) CGFloat scaledBaselineOffset;
@property (nonatomic) BOOL wantsScaledBaselineOffset;
@property (nonatomic) BOOL wantsScaledLineHeight;
@property (nonatomic) CGFloat scaledLineHeight;
@property (nonatomic) BOOL cachesLayout;
@property (retain, nonatomic, nullable) id layout;
@property (copy) NSDictionary<NSAttributedStringKey, id> * _Nullable (^linkTextAttributesProvider)(NSDictionary<NSAttributedStringKey, id> * _Nullable attributes, NSInteger idx);
@property BOOL hasTruncatedRanges;
@property (nonatomic) NSUInteger numberOfLineFragments;
@property (nonatomic) CGFloat baselineOffset;
@property (nonatomic) CGFloat firstBaselineOffset;
@property (nonatomic) NSUInteger activeRenderers;
@end

NS_ASSUME_NONNULL_END
