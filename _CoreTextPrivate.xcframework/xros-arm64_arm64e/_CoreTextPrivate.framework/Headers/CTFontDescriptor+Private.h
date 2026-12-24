#import <CoreText/CoreText.h>
#import <_CoreTextPrivate/Defines.h>

CF_IMPLICIT_BRIDGING_ENABLED
CF_EXTERN_C_BEGIN
CF_ASSUME_NONNULL_BEGIN

CT_EXPORT CTFontDescriptorRef CTFontDescriptorCreateWithTextStyleAndAttributes(CFStringRef textStyle, CFStringRef textSize, CFDictionaryRef attributes);
CT_EXPORT CTFontDescriptorRef CTFontDescriptorCreateWithAttributesAndOptions(CFDictionaryRef attributes, CTFontDescriptorOptions options);
CT_EXPORT BOOL CTFontDescriptorIsSystemUIFont(CTFontDescriptorRef descriptor);
CT_EXPORT CGFloat CTFontDescriptorGetTextStyleSize(CFStringRef const _Nullable, void const * _Nullable, CTFontTextStylePlatform, CGFloat * _Nullable, CGFloat * _Nullable);

CF_ASSUME_NONNULL_END
CF_EXTERN_C_END
CF_IMPLICIT_BRIDGING_DISABLED
