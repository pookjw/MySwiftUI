public import Foundation
public import MySwiftUICore

@MainActor @preconcurrency public struct DragGesture : Gesture {
    public struct Value : Equatable, Sendable {
        public var time: Date
        
        public var location: CGPoint
        
        public var startLocation: CGPoint
        
        public var translation: CGSize {
            assertUnimplemented()
        }
        
        @_alwaysEmitIntoClient public var velocity: CGSize {
            let predicted = predictedEndLocation
            return CGSize(
                width: 4.0 * (predicted.x - location.x),
                height: 4.0 * (predicted.y - location.y)
            )
        }
        
        public var predictedEndLocation: CGPoint {
            assertUnimplemented()
        }
        
        public var predictedEndTranslation: CGSize {
            assertUnimplemented()
        }
    }
    
    public var minimumDistance: CGFloat
    
    public var coordinateSpace: CoordinateSpace
    
    @_disfavoredOverload public init(minimumDistance: CGFloat = 10, coordinateSpace: CoordinateSpace = .local) {
        assertUnimplemented()
    }
    
    public init(minimumDistance: CGFloat = 10, coordinateSpace: some CoordinateSpaceProtocol = .local) {
        assertUnimplemented()
    }
    
    public typealias Body = Never
}

extension DragGesture {
    public init(minimumDistance: CGFloat = 10, coordinateSpace: some CoordinateSpaceProtocol = .local, inputKinds: GestureInputKinds = .all) {
        assertUnimplemented()
    }
}
