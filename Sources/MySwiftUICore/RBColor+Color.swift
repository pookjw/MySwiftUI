internal import RenderBox

extension RBColor {
    static let foregroundKeyColorAnyAlpha = RBColor(
        red: -1,
        green: -1,
        blue: -1,
        alpha: RBColor.invalidComponent
    )
    
    static let keyColorAnyAlpha = RBColor(
        red: -1,
        green: -1,
        blue: RBColor.invalidComponent,
        alpha: RBColor.invalidComponent
    )
}
