#import <UIKit/UIKit.h>
#import <CoreUI/CoreUI.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreSVG/CoreSVG.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

@interface _UIImageContent : NSObject
@property (readonly, nonatomic) CGSize size;
@property (nonatomic, readonly, nullable) CUINamedVectorGlyph *vectorGlyph;
@property (readonly, nonatomic) CGFloat variableValue;
- (CGPDFPageRef _Nullable)CGPDFPage;
- (BOOL)isCGPDFPage;
- (CGSVGDocumentRef _Nullable)CGSVGDocument;
- (BOOL)isCGSVGDocument;
@end

NS_HEADER_AUDIT_END(nullability, sendability)
