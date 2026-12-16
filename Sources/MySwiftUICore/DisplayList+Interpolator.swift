// 25C7EE19F64B0E53EE4CB01B5E3710EB
internal import CoreGraphics
private import RenderBox

extension DisplayList {
    package struct InterpolatorAnimation {
        private(set) var value: StrongHash?
        private(set) var animation: Animation?
    }
    
    struct InterpolatorLayer {
        private var contents = DisplayList.InterpolatorLayer.Contents() // 0x0
        private var removed: [DisplayList.InterpolatorLayer.Removed] = [] // 0x38
        var time = Time.zero // 0x40
        private var renderer: DisplayList.GraphicsRenderer? = nil // 0x48
        private(set) var contentSeed = DisplayList.Seed() // 0x50
        private var supportsVFD: Bool = false // 0x52
        var needsUpdate: Bool = false // 0x53
        
        mutating func setDisplayList(_ list: DisplayList, origin: CGPoint) {
            guard (self.contents.origin != origin) || (self.contents.list != list) else {
                return
            }
            
            // <+100>
            self.contents = DisplayList.InterpolatorLayer.Contents(
                list: list,
                origin: origin,
                rbList: nil,
                nextTime: .infinity,
                numericValue: self.contents.numericValue
            )
            
            self.needsUpdate = true
            
            if let lastIndex = self.removed.indices.last {
                self.removed[lastIndex].interpolator = nil
            }
        }
        
        mutating func updateInterpolators(contentsScale: Float, maxDuration: Double) {
            assertUnimplemented()
        }
        
        mutating func invalidateContentsScale() {
            assertUnimplemented()
        }
        
        mutating func updateOutput(list: inout DisplayList, frame: CGRect, contentOffset: CGSize, version: DisplayList.Version, rasterizationOptions: RasterizationOptions) -> Bool {
            assertUnimplemented()
        }
        
        fileprivate mutating func remove(prefix: Int) {
            assertUnimplemented()
        }
        
        @inline(always) // 원래 없음
        mutating func apply(
            contentSeed: DisplayList.Seed,
            transition: ContentTransition,
            animation: Animation?,
            listener: AnimationListener?,
            supportsVFD: Bool
        ) {
            if
                self.contentSeed != contentSeed,
                let animation
            {
                if let last = self.removed.last {
                    if case .pending = last.phase {
                        if let listener = self.removed.removeLast().listener {
                            listener.animationWasRemoved()
                        }
                    } else if self.removed.count < 8 {
                    } else {
                        self.remove(prefix: 0)
                    }
                }
                
                let contents = self.contents
                let tbTransition = transition.rbTransition
                
                let rbAnimation = RBAnimation()
                animation.function.apply(to: rbAnimation)
                
                let removed = DisplayList.InterpolatorLayer.Removed(
                    contents: contents,
                    interpolator: nil,
                    transition: tbTransition,
                    animation: rbAnimation,
                    listener: listener,
                    begin: .zero,
                    duration: -.infinity,
                    phase: .pending
                )
                
                self.removed.append(removed)
                
                if let listener {
                    listener.animationWasAdded()
                }
                
                self.needsUpdate = true
            }
            
            self.contentSeed = contentSeed
            self.supportsVFD = supportsVFD
            self.contents.numericValue = transition.numericValue
        }
        
        @inline(always) // 원래 없음
        var isEmpty: Bool {
            return self.removed.isEmpty
        }
        
        @inline(always) // 원래 없음
        var features: DisplayList.Features {
            let features = self.contents.list.features
            
            return self.removed.reduce(features) { partialResult, incoming in
                return partialResult.union(incoming.contents.list.features)
            }
        }
        
        @inline(always) // 원래 없음
        var properties: DisplayList.Properties {
            let properties = self.contents.list.properties
            
            return self.removed.reduce(properties) { partialResult, incoming in
                return partialResult.union(incoming.contents.list.properties)
            }
        }
    }
}

extension DisplayList.InterpolatorLayer {
    fileprivate struct Removed {
        private(set) var contents: DisplayList.InterpolatorLayer.Contents // 0x0
        var interpolator: RBDisplayListInterpolator? // 0x38
        private(set) var transition: RBTransition? // 0x40
        private(set) var animation: RBAnimation // 0x48
        private(set) var listener: AnimationListener? // 0x50
        private(set) var begin: Time // 0x58
        private(set) var duration: Double // 0x60
        private(set) var phase: DisplayList.InterpolatorLayer.Phase // 0x68
    }
    
    fileprivate enum Phase : Hashable {
        case pending
        case first
        case second
        case running
    }
    
    fileprivate struct Contents {
        private(set) var list = DisplayList() // 0x0
        private(set) var origin = CGPoint.zero // 0x10
        private(set) var rbList: (any RBDisplayListContents)? = nil // 0x20
        private(set) var nextTime = Time.infinity // 0x28
        var numericValue: Float? = nil // 0x30
        
        func render(at time: Time, renderer: inout DisplayList.GraphicsRenderer?, storage: inout RBDisplayList?, contentsScale: Float) -> Bool {
            assertUnimplemented()
        }
    }
}
