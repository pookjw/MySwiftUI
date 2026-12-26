#import <Foundation/Foundation.h>
#import <CoreUI/CUINamedVectorGlyph.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

@interface RBSymbolAnimator : NSObject
@property (retain, nonatomic, nullable) CUINamedVectorGlyph *glyph;
@property (nonatomic) CGPoint anchorPoint;
@property (nonatomic) CGFloat variableValue;
@property (nonatomic) BOOL flipsRightToLeft;
@property (nonatomic, readonly) unsigned int styleMask;
@property (readonly, nonatomic) unsigned int version;
@property (readonly, nonatomic) CGRect alignmentRect;
@property (readonly, nonatomic) CGRect unroundedAlignmentRect;
@end

NS_ASSUME_NONNULL_END
