@frozen public struct ForegroundStyle : ShapeStyle, PrimitiveShapeStyle {
    @inlinable public init() {}
    
    nonisolated public static func _makeView<S>(view: _GraphValue<_ShapeView<S, ForegroundStyle>>, inputs: _ViewInputs) -> _ViewOutputs where S : Shape {
        assertUnimplemented()
    }
    
    public typealias Resolved = Never
}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
extension ForegroundStyle {
    public func _apply(to shape: inout _ShapeStyle_Shape) {
        if shape.activeRecursiveStyles.contains(.foreground) {
            // <+56>
            LegacyContentStyle.sharedPrimary._apply(to: &shape)
            return
        }
        
        // <+32>
        shape.activeRecursiveStyles.formUnion(.foreground)
        
        let foregroundStyle: AnyShapeStyle
        if let style = shape.foregroundStyle {
            foregroundStyle = style
        } else {
            // <+100>
            if let style = shape.environment.currentForegroundStyle {
                foregroundStyle = style
            } else {
                foregroundStyle = HierarchicalShapeStyle.sharedPrimary
            }
        }
        
        foregroundStyle._apply(to: &shape)
        
        if shape.activeRecursiveStyles.contains(.foreground) {
            shape.activeRecursiveStyles.subtract(.foreground)
        }
    }
    
    public static func _apply(to type: inout _ShapeStyle_ShapeType) {
        assertUnimplemented()
    }
}

extension ForegroundStyle : BitwiseCopyable {}
