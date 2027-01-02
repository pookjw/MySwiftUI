#ifndef CUI_Defines_h
#define CUI_Defines_h

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, CUIColorName) {
    CUIColorNameRed = 0,
    CUIColorNameOrange = 1,
    CUIColorNameYellow = 2,
    CUIColorNameGreen = 3,
    CUIColorNameTeal = 4,
    CUIColorNameMint = 5,
    CUIColorNameCyan = 6,
    CUIColorNameBlue = 7,
    CUIColorNameIndigo = 8,
    CUIColorNamePurple = 9,
    CUIColorNamePink = 10,
    CUIColorNameBrown = 14,
    CUIColorNameGray = 13,
    CUIColorNamePrimary = 15,
    CUIColorNameSecondary = 16,
    CUIColorNameTertiary = 17,
    CUIColorNameQuaternary = 18,
    CUIColorNameQuinary = 19
};

typedef NS_ENUM(NSInteger, CUIDesignStyling) {
    CUIDesignStylingUnknown0 = 0,
    CUIDesignStylingUnknown1 = 1,
    CUIDesignStylingUnknown2 = 2
};

typedef NS_ENUM(NSInteger, CUIDisplayGamut) {
    CUIDisplayGamutSRGB = 0,
    CUIDisplayGamutDisplayP3 = 1
};

typedef NS_ENUM(NSInteger, CUIContrast) {
    CUIContrastStandard = 0,
    CUIContrastIncreased = 1
};

typedef NS_ENUM(NSInteger, CUIColorScheme) {
    CUIColorSchemeLight = 0,
    CUIColorSchemeDark = 1
};

typedef struct CUIDesignColorTraits {
    CUIColorName colorName;
    NSInteger value0;
    NSInteger value1;
    CUIColorScheme colorScheme;
    CUIContrast contrast;
    CUIDesignStyling styling;
    CUIDisplayGamut gamut;
    NSInteger value2;
} CUIDesignColorTraits;

typedef NS_ENUM(NSInteger, CUINamedImageDeviceClass) {
    CUINamedImageDeviceClassUnknown = 0,
    CUINamedImageDeviceClassPhone = 1,
    CUINamedImageDeviceClassPad = 2,
    CUINamedImageDeviceClassTV = 3,
    CUINamedImageDeviceClassCarPlay = 4,
    CUINamedImageDeviceClassWatch = 5,
    CUINamedImageDeviceClassMac = 7,
    CUINamedImageDeviceClassVision = 8
};

typedef NS_ENUM(NSInteger, CUIUserInterfaceLayoutDirection) {
    CUIUserInterfaceLayoutDirectionUnknown0 = 0,
    CUIUserInterfaceLayoutDirectionUnknown4 = 4,
    CUIUserInterfaceLayoutDirectionUnknown5 = 5
};

typedef NS_ENUM(NSInteger, CUIGlyphSize) {
    CUIGlyphSizeUnknown1 = 1,
    CUIGlyphSizeUnknown2 = 2,
    CUIGlyphSizeUnknown3 = 3
};

typedef NS_ENUM(NSInteger, _CUIThemeVectorGlyphWeight) {
    _CUIThemeVectorGlyphWeightUnknown0 = 0,
    _CUIThemeVectorGlyphWeightUnknown1 = 1,
    _CUIThemeVectorGlyphWeightUnknown2 = 2,
    _CUIThemeVectorGlyphWeightUnknown3 = 3,
    _CUIThemeVectorGlyphWeightUnknown4 = 4,
    _CUIThemeVectorGlyphWeightUnknown5 = 5,
    _CUIThemeVectorGlyphWeightUnknown6 = 6,
    _CUIThemeVectorGlyphWeightUnknown7 = 7,
    _CUIThemeVectorGlyphWeightUnknown8 = 8,
    _CUIThemeVectorGlyphWeightUnknown9 = 9
};

typedef CGFloat _CUIVectorGlyphContinuousWeight NS_TYPED_EXTENSIBLE_ENUM;

typedef NS_ENUM(NSInteger, CUIShape) {
    CUIShapeUnknown0 = 0,
    CUIShapeUnknown1 = 1
};

typedef NS_ENUM(NSInteger, CUIImageScaling) {
    CUIImageScalingUnknown1 = 1,
    CUIImageScalingUnknown3 = 3
};

typedef NS_ENUM(NSInteger, CUITemplateRenderingMode) {
    CUITemplateRenderingModeUnknown0 = 0,
    CUITemplateRenderingModeUnknown1 = 1
};

typedef struct CUIEdgeInsets {
    CGFloat top;
    CGFloat leading;
    CGFloat bottom;
    CGFloat trailing;
} CUIEdgeInsets;

typedef NS_ENUM(NSInteger, CUIResizingMode) {
    CUIResizingModeUnknown0 = 0
};

typedef NS_ENUM(NSInteger, CUIUserInterfaceSizeClass) {
    CUIUserInterfaceSizeClassUnknown0 = 0
};

NS_ASSUME_NONNULL_END

#endif
