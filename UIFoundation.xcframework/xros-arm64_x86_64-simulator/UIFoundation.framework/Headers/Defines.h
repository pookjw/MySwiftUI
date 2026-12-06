#ifndef UIF_Defines_h
#define UIF_Defines_h

#import <Foundation/Foundation.h>

#ifdef __cplusplus
#define UIF_EXTERN       extern "C"
#else
#define UIF_EXTERN           extern
#endif

typedef NS_ENUM(NSUInteger, NSTextEncapsulationScale) {
    NSTextEncapsulationScaleNone = 0
};

typedef NS_ENUM(NSUInteger, NSTextEncapsulationShape) {
    NSTextEncapsulationShapeNone = 0
};

typedef NS_ENUM(NSUInteger, NSTextEncapsulationStyle) {
    NSTextEncapsulationStyleNone = 0
};

typedef NS_ENUM(NSUInteger, NSTextEncapsulationPlatterSize) {
    NSTextEncapsulationPlatterSizeNone = 0
};

typedef NS_ENUM(NSInteger, NSCompositionLanguage) {
    NSCompositionLanguageNone = 0
};

typedef NS_ENUM(NSInteger, NSTextHorizontalAlignment) {
    NSTextHorizontalAlignmentLeading = 0,
    NSTextHorizontalAlignmentTrailing = 1,
    NSTextHorizontalAlignmentLeft = 2,
    NSTextHorizontalAlignmentRight = 3,
    NSTextHorizontalAlignmentCenter = 4
};

typedef NS_ENUM(NSUInteger, NSBaselineIntervalType) {
    NSBaselineIntervalTypeUnknown0 = 0
};

UIF_EXTERN const NSAttributedStringKey NSTextScaleAttributeName;

typedef NSString * NSTextScale NS_TYPED_EXTENSIBLE_ENUM;
UIF_EXTERN NSTextScale const NSTextScaleSecondary;

#endif
