#import <CoreText/CoreText.h>

CF_IMPLICIT_BRIDGING_ENABLED
CF_EXTERN_C_BEGIN
CF_ASSUME_NONNULL_BEGIN

CT_EXPORT CGFloat CTFontGetWeight(CTFontRef font);
CT_EXPORT CFStringRef _Nullable CTFontCopyTallestTextStyleLanguageForString(CFStringRef);
CT_EXPORT BOOL CTFontGetLanguageAwareOutsets(CTFontRef font, CGFloat * _Nullable, CGFloat * _Nullable, CGFloat * _Nullable, CGFloat * _Nullable);
CT_EXPORT BOOL CTFontIsSystemUIFont(CTFontRef font);
CT_EXPORT BOOL CTFontGetClippingMetrics(CTFontRef font, CGFloat * _Nullable, CGFloat * _Nullable);
CT_EXPORT NSCharacterSet * _Nullable CTFontCopySystemUIFontExcessiveLineHeightCharacterSet(void) NS_RETURNS_RETAINED;
CT_EXPORT CGFloat CTFontGetAccessibilityBoldWeightOfWeight(CGFloat);

CF_ASSUME_NONNULL_END
CF_EXTERN_C_END
CF_IMPLICIT_BRIDGING_DISABLED
