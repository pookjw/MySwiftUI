#include <metal_stdlib>
#include <SwiftUI/SwiftUI.h>
using namespace metal;

[[ stitchable ]] half4 mergeBurst(float2 position, half4 color, float size, float t) {
    float2 p = position / max(size, 1.0f) - 1.0;
    float r = length(p);
    float travel = 1.0 - (1.0 - t) * (1.0 - t);
    float wave = abs(r - 0.74 * travel);
    float ring = 1.0 - smoothstep(0.008, 0.045, wave);
    float glow = exp(-14.0 * wave);

    // Each angular sector carries one spark with its own speed and direction.
    float sector = atan2(p.y, p.x + 0.00001) * (16.0 / (2.0 * M_PI_F));
    float seed = fract(sin(floor(sector) * 43.17 + 7.0) * 173.41);
    float across = (fract(sector) - 0.25 - seed * 0.5) * r;
    float along = r - (0.52 + 0.36 * seed) * travel;
    float spark = 1.0 - smoothstep(0.35, 1.0, length(float2(across * 24.0, along * 13.0)));

    float fade = 1.0 - smoothstep(0.25, 1.0, t);
    float intensity = saturate((ring + 0.38 * glow + spark) * fade);
    half3 tint = mix(half3(1.0h, 0.48h, 0.06h), half3(1.0h, 1.0h, 0.86h),
                     half(saturate(ring + spark)));
    half alpha = color.a * half(intensity);
    return half4(tint * alpha, alpha);
}
