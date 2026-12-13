#import "include/CoreGraphicsContext.h"
#include <objc/runtime.h>
#include "include/CoreTextGraphicsContextProvider.h"

static thread_local MySwiftUI_CoreGraphicsContext * _Nullable _current = nil;
static IMP _Nullable _pushContextIMP = NULL;
static IMP _Nullable _popContextIMP = NULL;

@implementation MySwiftUI_CoreGraphicsContext {
    MySwiftUI_CoreGraphicsContext * _Nullable _next;
    CGContextRef _Nullable _ctx;
}
@synthesize CGContext = _ctx;

+ (MySwiftUI_CoreGraphicsContext * _Nullable)current {
    return _current;
}

- (instancetype)initWithCGContext:(CGContextRef)context {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        Class rendererCls = NSClassFromString(@"UIGraphicsRenderer");
        if (rendererCls == Nil) {
            [MySwiftUI_CoreTextGraphicsContextProvider sharedProvider];
            return;
        }
        
        _pushContextIMP = [rendererCls instanceMethodForSelector:@selector(pushContext:)];
        _popContextIMP = [rendererCls instanceMethodForSelector:@selector(popContext:)];
    });
    
    if (self = [super init]) {
        self->_ctx = context;
    }
    
    return self;
}

- (BOOL)__createsImages {
    return NO;
}

- (void)pop {
    _current = self->_next;
    
    IMP _Nullable pushContextIMP = _pushContextIMP;
    IMP _Nullable popContextIMP = _popContextIMP;
    
    if ((pushContextIMP != NULL) && (popContextIMP != NULL)) {
        ((void (*)(id _Nullable, SEL, id))popContextIMP)(nil, @selector(popContext:), self);
    }
}

- (void)push {
    self->_next = _current;
    _current = self;
    
    IMP _Nullable pushContextIMP = _pushContextIMP;
    IMP _Nullable popContextIMP = _popContextIMP;
    
    if ((pushContextIMP != NULL) && (popContextIMP != NULL)) {
        ((void (*)(id _Nullable, SEL, id))pushContextIMP)(nil, @selector(pushContext:), self);
    }
}

@end
