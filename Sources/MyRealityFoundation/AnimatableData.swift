@available(macOS 12.0, iOS 15.0, macCatalyst 15.0, tvOS 26.0, *)
public protocol AnimatableData {
    @_spi(Internal) var __rk_animationIdentity: Self { get }
    @_spi(Internal) var __rk_animationInverse: Self { get }
    @_spi(Internal) func __rk_combineForAnimation(with other: Self) -> Self
    @_spi(Internal) func __rk_animationInterpolation(towards other: Self, t: Double) -> Self
    @_spi(Internal) func __rk_invertAndCombineForAnimation(with other: Self) -> Self
}
