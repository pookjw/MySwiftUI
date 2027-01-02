#import <CoreUI/CUINamedVectorGlyph.h>
#import <CoreGraphics/CoreGraphics.h>
#import <CoreUI/CUINamedVectorImage.h>
#import <CoreUI/CUINamedImage.h>

NS_ASSUME_NONNULL_BEGIN

@interface CUICatalog : NSObject
+ (CUICatalog * _Nullable)defaultUICatalogForBundle:(NSBundle *)bundle;
- (nullable instancetype)initWithURL:(NSURL *)url error:(NSError * __autoreleasing _Nullable * _Nullable)error;
- (nullable instancetype)initWithName:(NSString *)name fromBundle:(NSBundle * _Nullable)bundle;
- (nullable instancetype)initWithName:(NSString *)name fromBundle:(NSBundle * _Nullable)bundle error:(NSError * __autoreleasing _Nullable * _Nullable)error;
- (CUINamedVectorGlyph * _Nullable)namedVectorGlyphWithName:(NSString *)name scaleFactor:(CGFloat)scaleFactor deviceIdiom:(NSInteger)deviceIdiom layoutDirection:(CUIUserInterfaceLayoutDirection)layoutDirection glyphSize:(CUIGlyphSize)glyphSize glyphWeight:(_CUIThemeVectorGlyphWeight)glyphWeight glyphPointSize:(CGFloat)glyphPointSize appearanceName:(NSString *)appearanceName locale:(NSLocale *)locale;
- (CUINamedVectorGlyph * _Nullable)namedVectorGlyphWithName:(NSString *)name scaleFactor:(CGFloat)scaleFactor deviceIdiom:(NSInteger)deviceIdiom layoutDirection:(CUIUserInterfaceLayoutDirection)layoutDirection glyphContinuousSize:(CGFloat)glyphContinuousSize glyphContinuousWeight:(_CUIVectorGlyphContinuousWeight)glyphContinuousWeight glyphPointSize:(CGFloat)glyphPointSize appearanceName:(NSString * _Nullable)appearanceName locale:(NSLocale *)locale;
- (CUINamedVectorImage * _Nullable)namedVectorImageWithName:(NSString *)name scaleFactor:(CGFloat)scaleFactor displayGamut:(NSInteger)displayGamut layoutDirection:(CUIUserInterfaceLayoutDirection)layoutDirection appearanceName:(NSString * _Nullable)appearanceName locale:(NSLocale *)locale; 
- (CUINamedImage * _Nullable)imageWithName:(NSString *)name scaleFactor:(CGFloat)scaleFactor deviceIdiom:(NSInteger)deviceIdiom deviceSubtype:(NSUInteger)deviceSubtype displayGamut:(CUIDisplayGamut)displayGamut layoutDirection:(CUIUserInterfaceLayoutDirection)layoutDirection sizeClassHorizontal:(CUIUserInterfaceSizeClass)sizeClassHorizontal sizeClassVertical:(CUIUserInterfaceSizeClass)sizeClassVertical appearanceName:(NSString * _Nullable)appearanceName locale:(NSLocale *)locale;
@end

NS_ASSUME_NONNULL_END
