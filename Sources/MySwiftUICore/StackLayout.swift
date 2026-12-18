// 00690F480F8D293143B214DBE6D72CD0
public import CoreGraphics

@frozen public struct _VStackLayout {
    public var alignment: HorizontalAlignment
    public var spacing: CGFloat?
    
    @inlinable public init(alignment: HorizontalAlignment = .center, spacing: CGFloat? = nil) {
        self.alignment = alignment
        self.spacing = spacing
    }
}

extension _VStackLayout {
    public typealias Body = Never
}

extension _VStackLayout : BitwiseCopyable {}
extension _VStackLayout : _VariadicView_UnaryViewRoot {}
extension _VStackLayout : _VariadicView_ViewRoot {}

extension _VStackLayout : _VariadicView_ImplicitRoot {
    nonisolated static var implicitRoot: _VStackLayout {
        return _VStackLayout(alignment: .center, spacing: nil)
    }
}

extension _VStackLayout : Layout, HVStack {
    public typealias Cache = _StackLayoutCache
    public typealias AnimatableData = EmptyAnimatableData
    
    static var majorAxis: Axis {
        return .vertical
    }
    
    public static var layoutProperties: LayoutProperties {
        var properties = LayoutProperties()
        properties.stackOrientation = .vertical
        properties.isIdentityUnaryLayout = true
        return properties
    }
}

extension _VStackLayout : DepthAlignmentWritable {
    func withDepthAlignment(_ alignment: DepthAlignment) -> DepthAlignedLayout<_VStackLayout> {
        _assertUnimplemented()
    }
}

@frozen public struct _HStackLayout {
  public var alignment: VerticalAlignment
  public var spacing: CGFloat?
    
  @inlinable public init(alignment: VerticalAlignment = .center, spacing: CGFloat? = nil) {
        self.alignment = alignment
        self.spacing = spacing
    }
}

extension _HStackLayout {
    public typealias Body = Never
}

extension _HStackLayout : BitwiseCopyable {}
extension _HStackLayout : _VariadicView_UnaryViewRoot {}
extension _HStackLayout : _VariadicView_ViewRoot {}

extension _HStackLayout : _VariadicView_ImplicitRoot {
    static var implicitRoot: _HStackLayout {
        return _HStackLayout(alignment: .center, spacing: nil)
    }
}

extension _HStackLayout : Layout, HVStack {
    public typealias Cache = _StackLayoutCache
    public typealias AnimatableData = EmptyAnimatableData
    
    static var majorAxis: Axis {
        return .horizontal
    }
    
    public static var layoutProperties: LayoutProperties {
        var properties = LayoutProperties()
        properties.stackOrientation = .horizontal
        properties.isIdentityUnaryLayout = true
        return properties
    }
}

extension _HStackLayout : DepthAlignmentWritable {
    func withDepthAlignment(_ alignment: DepthAlignment) -> DepthAlignedLayout<_HStackLayout> {
        _assertUnimplemented()
    }
}

protocol HVStack : Layout, _VariadicView_UnaryViewRoot {
    associatedtype MinorAxisAlignment : AlignmentGuide
    
    var spacing: CGFloat? { get }
    var alignment: Self.MinorAxisAlignment { get }
    static var majorAxis: Axis { get }
    static var resizeChildrenWithTrailingOverflow: Bool { get }
}

extension HVStack {
    static var resizeChildrenWithTrailingOverflow: Bool {
        return false
    }
    
    nonisolated public static func _makeView(root: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs {
        return Self.makeLayoutView(root: root, inputs: inputs, body: body)
    }
    
    nonisolated public static var layoutProperties: LayoutProperties {
        var properties = LayoutProperties()
        properties.stackOrientation = majorAxis
        properties.isIdentityUnaryLayout = true
        return properties
    }
    
    nonisolated public func makeCache(subviews: LayoutSubviews) -> _StackLayoutCache {
        let majorAxis = Self.majorAxis
        let alignment = alignment
        let alignmentKey = alignment.key
        let spacing = spacing
        let resizeChildrenWithTrailingOverflow = Self.resizeChildrenWithTrailingOverflow
        
        let header = StackLayout.Header(
            minorAxisAlignment: alignmentKey,
            uniformSpacing: spacing,
            majorAxis: majorAxis,
            internalSpacing: 0,
            lastProposedSize: ProposedViewSize(width: -.infinity, height: -.infinity),
            stackSize: .zero,
            proxies: subviews,
            resizeChildrenWithTrailingOverflow: resizeChildrenWithTrailingOverflow
        )
        
        var stack = StackLayout(
            header: header,
            children: []
        )
        
        stack.makeChildren()
        
        let cache = _StackLayoutCache(stack: stack)
        return cache
    }
    
    nonisolated public func updateCache(_ cache: inout _StackLayoutCache, subviews: LayoutSubviews) {
        /*
         self -> x23
         cache -> x19
         subviews -> x20
         */
        // x28
        let majorAxis = Self.majorAxis
        // x27
        let alignment = alignment
        // x25
        let key = alignment.key
        // x20
        let spacing = spacing
        
        cache.stack.header = StackLayout.Header(
            minorAxisAlignment: key,
            uniformSpacing: spacing,
            majorAxis: majorAxis,
            internalSpacing: 0,
            lastProposedSize: ProposedViewSize(width: -.infinity, height: -.infinity),
            stackSize: .zero,
            proxies: subviews,
            resizeChildrenWithTrailingOverflow: cache.stack.header.resizeChildrenWithTrailingOverflow
        )
        
        cache.stack.children.removeAll(keepingCapacity: true)
        cache.stack.makeChildren()
    }
    
    nonisolated public func spacing(subviews: LayoutSubviews, cache: inout _StackLayoutCache) -> ViewSpacing {
        return cache.stack.withUnmanagedImplementation { unmanaged in
            let spacing = unmanaged.spacing()
            let layoutDirection = unmanaged.header.pointee.proxies.layoutDirection
            return ViewSpacing(spacing, layoutDirection: layoutDirection)
        }
    }
    
    nonisolated public func sizeThatFits(proposal: ProposedViewSize, subviews: LayoutSubviews, cache: inout _StackLayoutCache) -> CGSize {
        return cache.stack.withUnmanagedImplementation { unmanaged in
            return unmanaged.sizeThatFits(proposal: proposal)
        }
    }
    
    nonisolated public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: LayoutSubviews, cache: inout _StackLayoutCache) {
        /*
         rect -> d11, d10, d9, d8
         proposal -> x22
         subviews -> x24, x20, x23
         cache -> x19
         */
        cache.stack.withUnmanagedImplementation { unmanaged in
            unmanaged.commitPlacements(in: bounds, proposedSize: proposal)
        }
    }
    
    nonisolated public func explicitAlignment(
        of alignment: HorizontalAlignment,
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: LayoutSubviews,
        cache: inout _StackLayoutCache
    ) -> CGFloat? {
        return cache.stack.explicitAlignment(alignment.key, in: bounds, proposal: proposal)
    }
    
    nonisolated public func explicitAlignment(
        of alignment: VerticalAlignment,
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: LayoutSubviews,
        cache: inout _StackLayoutCache
    ) -> CGFloat? {
        return cache.stack.explicitAlignment(alignment.key, in: bounds, proposal: proposal)
    }
}

public struct _StackLayoutCache {
    fileprivate var stack: StackLayout
}

@available(*, unavailable)
extension _StackLayoutCache : Sendable {
}

struct StackLayout {
    fileprivate var header: StackLayout.Header
    fileprivate var children: [StackLayout.Child]
    
    mutating func explicitAlignment(
        _ key: AlignmentKey,
        in bounds: CGRect,
        proposal: ProposedViewSize
    ) -> CGFloat? {
        let size = ViewSize(
            bounds.size,
            proposal: _ProposedSize(width: proposal.width, height: proposal.height)
        )
        
        return withUnmanagedImplementation { unmanaged in
            return unmanaged.explicitAlignment(key, at: size).map {
                $0 + (key.axis == .horizontal ? bounds.origin.x : bounds.origin.y)
            }
        }
    }
    
    fileprivate mutating func makeChildren() {
        // self = x19
        children.reserveCapacity(max(header.proxies.count, children.count))
        header.internalSpacing = 0
        
        // AGAttributeNil -> sp + 0x3c
        var d9: CGFloat = 0
        for index in header.proxies.indices {
            let d10: CGFloat
            if index == 0 {
                d10 = 0
            } else {
                if let uniformSpacing = header.uniformSpacing {
                    d10 = uniformSpacing
                } else {
                    let prevSpacing = header.proxies[index &- 1].spacing
                    let currentSpacing = header.proxies[index].spacing
                    d10 = prevSpacing.distance(to: currentSpacing, along: header.majorAxis)
                }
                
                d9 += d10
                header.internalSpacing = d9
            }
            
            let child = unsafe StackLayout.Child(
                layoutPriority: header.proxies[index].priority,
                majorAxisRangeCache: MajorAxisRangeCache(min: nil, max: nil),
                distanceToPrevious: d10,
                fittingOrder: index,
                geometry: .invalidValue
            )
            
            children.append(child)
        }
    }
    
    @inline(always)
    fileprivate mutating func withUnmanagedImplementation<T>(body: (StackLayout.UnmanagedImplementation) throws -> T) rethrows -> T {
        return unsafe try children.withUnsafeMutableBufferPointer { children in
            return unsafe try body(StackLayout.UnmanagedImplementation(header: &header, children: children))
        }
    }
}

extension StackLayout {
    fileprivate struct Header {
        fileprivate let minorAxisAlignment: AlignmentKey // 0x0
        fileprivate let uniformSpacing: CGFloat? // 0x8
        fileprivate let majorAxis: Axis // 0x11
        fileprivate var internalSpacing: CGFloat // 0x18
        fileprivate var lastProposedSize: ProposedViewSize // 0x20
        fileprivate var stackSize: CGSize // 0x40
        fileprivate let proxies: LayoutSubviews // 0x50
        fileprivate let resizeChildrenWithTrailingOverflow: Bool // 0x62
    }
    
    fileprivate struct Child {
        fileprivate var layoutPriority: Double // 0x0
        fileprivate var majorAxisRangeCache: StackLayout.MajorAxisRangeCache // 0x8
        fileprivate let distanceToPrevious: CGFloat // 0x28
        fileprivate var fittingOrder: Int // 0x30
        fileprivate var geometry: ViewGeometry // 0x38
    }
    
    fileprivate struct MajorAxisRangeCache {
        var min: CGFloat?
        var max: CGFloat?
    }
    
    @unsafe fileprivate struct UnmanagedImplementation {
        let header: UnsafeMutablePointer<StackLayout.Header>
        let children: UnsafeMutableBufferPointer<StackLayout.Child>
        
        func sizeThatFits(proposal: ProposedViewSize) -> CGSize {
            // $s7SwiftUI12VStackLayoutVAA0D0A2aDP12sizeThatFits8proposal8subviews5cacheSo6CGSizeVAA16ProposedViewSizeV_AA0D8SubviewsV5CacheQzztFTWTm
            placeChildren(in: proposal)
            return unsafe header.pointee.stackSize
        }
        
        func prioritize(_ children: UnsafeMutableBufferPointer<StackLayout.Child>, proposedSize: ProposedViewSize) {
            // $s7SwiftUI11StackLayoutV23UnmanagedImplementation33_00690F480F8D293143B214DBE6D72CD0LLV10prioritize_12proposedSizeySryAC5ChildAELLVG_AA012ProposedViewP0VtF
            /*
             children (arg) -> x0
             header -> x6 -> x19
             */
            let majorAxis = unsafe header.pointee.majorAxis
            guard
                unsafe header.pointee.lastProposedSize[majorAxis.otherAxis] != proposedSize[majorAxis.otherAxis] ||
                header.pointee.lastProposedSize[majorAxis] == nil
            else {
                return
            }
            
            for index in children.indices.reversed() {
                unsafe children[index].majorAxisRangeCache = StackLayout.MajorAxisRangeCache(min: nil, max: nil)
            }
            
            // <+224>
            // x28
            let layoutPriorityBuffer = unsafe UnsafeMutableBufferProjectionPointer(children, \.layoutPriority)
            // x21
            var majorAxisRangeCacheBuffer = unsafe UnsafeMutableBufferProjectionPointer(children, \.majorAxisRangeCache)
            // x23 -> sp + 0xb8
            var fittingOrderBuffer = unsafe UnsafeMutableBufferProjectionPointer(children, \.fittingOrder)
            /*
             count -> sp + 0xc0
             AGAttributeNil -> sp + 0x4c
             fittingOrderBuffer -> sp + 0x50
             layoutPriorityBuffer -> sp + 0x58
             x21 -> sp + 0x38
             */
            
            
            /*
             lengthThatFits
             */
            // <+2504>에서 fittingOrderBuffer로 slowPath하고 있기에 fittingOrderBuffer임
            unsafe fittingOrderBuffer.sort { lhs, rhs in
                // inlined
                // <+460>
                // d1
                let lhsLayoutPriority = unsafe layoutPriorityBuffer[lhs]
                // d0
                let rhsLayoutPriority = unsafe layoutPriorityBuffer[rhs]
                
                if (lhsLayoutPriority > rhsLayoutPriority) {
                    return true
                } else if (rhsLayoutPriority > lhsLayoutPriority) {
                    return false
                }
                
                // <+632>
                // d8
                let lhsRangeMin: CGFloat
                if let min = unsafe majorAxisRangeCacheBuffer[lhs].min {
                    lhsRangeMin = min
                } else {
                    let min = unsafe header.pointee.proxies[lhs].lengthThatFits(
                        ProposedViewSize(
                            0,
                            in: header.pointee.majorAxis,
                            by: proposedSize[header.pointee.majorAxis == .horizontal ? .vertical : .horizontal]
                        ),
                        in: header.pointee.majorAxis
                    )
                    unsafe majorAxisRangeCacheBuffer[lhs].min = min
                    lhsRangeMin = min
                }
                
                // <+980>
                // d9
                let lhsRangeMax: CGFloat
                if let max = unsafe majorAxisRangeCacheBuffer[lhs].max {
                    lhsRangeMax = max
                } else {
                    let max = unsafe header.pointee.proxies[lhs].lengthThatFits(
                        ProposedViewSize(.infinity, in: header.pointee.majorAxis, by: proposedSize[header.pointee.majorAxis == .horizontal ? .vertical : .horizontal]),
                        in: header.pointee.majorAxis
                    )
                    unsafe majorAxisRangeCacheBuffer[lhs].max = max
                    lhsRangeMax = max
                }
                
                // <+1188>
                // d10
                let rhsRangeMin: CGFloat
                if let min = unsafe majorAxisRangeCacheBuffer[rhs].min {
                    rhsRangeMin = min
                } else {
                    let min = unsafe header.pointee.proxies[rhs].lengthThatFits(
                        ProposedViewSize(0, in: header.pointee.majorAxis, by: proposedSize[header.pointee.majorAxis == .horizontal ? .vertical : .horizontal]),
                        in: header.pointee.majorAxis
                    )
                    unsafe majorAxisRangeCacheBuffer[rhs].min = min
                    rhsRangeMin = min
                }
                
                // <+1712>
                // d11
                let rhsRangeMax: CGFloat
                if let max = unsafe majorAxisRangeCacheBuffer[rhs].max {
                    rhsRangeMax = max
                } else {
                    let max = unsafe header.pointee.proxies[rhs].lengthThatFits(
                        ProposedViewSize(.infinity, in: header.pointee.majorAxis, by: proposedSize[header.pointee.majorAxis == .horizontal ? .vertical : .horizontal]),
                        in: header.pointee.majorAxis
                    )
                    unsafe majorAxisRangeCacheBuffer[rhs].max = max
                    rhsRangeMax = max
                }
                
                // <+1920>
                let rhsEstimate = _LayoutTraits.FlexibilityEstimate(minLength: rhsRangeMin, maxLength: rhsRangeMax)
                let lhsEstimate = _LayoutTraits.FlexibilityEstimate(minLength: lhsRangeMin, maxLength: lhsRangeMax)
                if lhsEstimate < rhsEstimate {
                    return true
                } else if rhsEstimate < lhsEstimate {
                    return false
                }
                return lhs < rhs
            }
            
            // <+2508>
            // d9
            let firstLayoutPriority = unsafe layoutPriorityBuffer[fittingOrderBuffer[0]]
            for index in unsafe fittingOrderBuffer.indices.reversed() {
                let fittingOrder = unsafe fittingOrderBuffer[index]
                // d0
                let layoutPriority = unsafe layoutPriorityBuffer[fittingOrder]
                guard layoutPriority != firstLayoutPriority else {
                    return
                }
                
                let majorAxisRangeCache = unsafe majorAxisRangeCacheBuffer[fittingOrder]
                guard majorAxisRangeCache.min == nil else {
                    continue
                }
                
                // <+2776>
                let min = unsafe header.pointee.proxies[fittingOrder].lengthThatFits(
                    ProposedViewSize(
                        0,
                        in: header.pointee.majorAxis,
                        by: proposedSize[header.pointee.majorAxis == .horizontal ? .vertical : .horizontal]
                    ),
                    in: header.pointee.majorAxis
                )
                
                unsafe majorAxisRangeCacheBuffer[fittingOrder].min = min
            }
        }
        
        func commitPlacements(in bounds: CGRect, proposedSize: ProposedViewSize) {
            /*
             bounds -> d0, d1, d2, d3 -> d13, d10, d15, d11
             proposedSize -> x0
             header -> x4 -> x21
             children -> x5, x6 -> x27, x20
             */
            var d0 = bounds.origin.x
            var d1 = bounds.origin.y
            var d2 = bounds.size.width
            var d3 = bounds.size.height
            var d13 = d0
            var d10 = d1
            let d15 = d2
            let d11 = d3
            
            let proposal = proposalWhenPlacing(
                in: ViewSize(
                    bounds.size,
                    proposal: _ProposedSize(width: proposedSize.width, height: proposedSize.height)
                )
            )
            
            placeChildren(in: proposal)
            
            // w23
            let layoutDirection = unsafe header.pointee.proxies.layoutDirection
            /*
             bounds.size.width -> sp + 0x30
             bounds.origin.y -> sp + 0x40
             bounds.origin.x -> sp + 0x48
             */
            
            switch unsafe header.pointee.majorAxis {
            case .vertical:
                d13 = bounds.minY
                
                // sp + 0x250
                let copy_1 = unsafe header.pointee
                // sp + 0x1d0
                let _ = copy_1
                
                // children -> x26
                // x28(index), x26, x25
                for (child, proxy) in unsafe zip(children, copy_1.proxies) {
                    // <+536>
                    // sp + 0x1d0
                    let copy_3 = child
                    
                    // <+640>
                    // sp + 0x50
                    let dimensions = child.geometry.dimensions
                    var d14 = copy_3.geometry.origin.x
                    d0 = copy_3.distanceToPrevious
                    let d8 = d13 + d0
                    
                    // <+672>
                    d0 = copy_3.geometry.origin.y
                    d13 = copy_3.geometry.dimensions.size.height
                    
                    var d12: CGFloat
                    if d8.isNaN  {
                        d12 = d0
                    } else {
                        d12 = d8
                    }
                    
                    // <+704>
                    // inlined
                    
                    switch layoutDirection {
                    case .rightToLeft:
                        // <+708>
                        d10 = copy_3.geometry.dimensions.size.value.width
                        d0 = d14
                        d1 = d12
                        d2 = d10
                        d10 = bounds.origin.y
                        var d3 = d13
                        d0 = CGRect(x: d0, y: d1, width: d2, height: d3).maxX
                        d14 = d15 - d0
                        // <+792>
                    case .leftToRight:
                        // <+768>
                        // <+792>
                        break
                    }
                    d0 = bounds.origin.x
                    d1 = d10
                    d2 = d15
                    d3 = d11
                    
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).minX
                    let d9 = d14 + d0
                    proxy.place(
                        in: ViewGeometry(
                            origin: CGPoint(x: d9, y: d12),
                            dimensions: dimensions
                        ),
                        layoutDirection: layoutDirection
                    )
                    
                    // <+476>
                    d13 += d8
                }
            case .horizontal:
                // <+1040>
                d0 = d13
                d1 = d10
                d2 = d15
                d3 = d11
                
                switch layoutDirection {
                case .leftToRight:
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).minX
                case .rightToLeft:
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).maxX
                }
                
                var d12 = d0
                
                // sp + 0x250
                let copy_1 = unsafe header.pointee
                
                // <+1108>
                // sp + 0x1d0
                let _ = copy_1
                
                guard unsafe !children.isEmpty else {
                    return
                }
                
                /*
                 copy_1.proxies -> sp + 0x38
                 children -> x19
                 */
                // (x19, x26)
                for (child, proxy) in unsafe zip(children, copy_1.proxies) {
                    // <+1356>
                    // sp + 0x1d0
                    let copy_3 = child
                    
                    var d8 = copy_3.geometry.origin.x
                    var d9 = copy_3.geometry.origin.y
                    // sp + 0x90..<0xc0
                    let dimensions = child.geometry.dimensions
                    
                    // sp + 0x158
                    let _ = copy_3
                    
                    d0 = d13
                    d1 = d10
                    d2 = d15
                    d3 = d11
                    
                    d0 = CGRect(x: d0, y: d1, width: d2, height: d3).minY
                    d1 = copy_3.distanceToPrevious
                    
                    switch layoutDirection {
                    case .rightToLeft:
                        // <+1540>
                        d1 = d12 - d1
                        d2 = copy_3.geometry.dimensions.size.value.width
                        d12 = d1 - d2
                        // <+1552>
                        
                        if !d12.isNaN {
                            d8 = d12
                        }
                        // <+1616>
                    case .leftToRight:
                        // <+1580>
                        d1 = d12 + d1
                        
                        if !d1.isNaN {
                            d8 = d1
                        }
                        
                        d2 = dimensions.size.value.width
                        d12 = d1 + d2
                        // <+1616>
                    }
                    
                    // <+1616>
                    d9 += d0
                    
                    // inlined
                    proxy.place(
                        in: ViewGeometry(
                            origin: CGPoint(x: d8, y: d9),
                            dimensions: dimensions
                        ),
                        layoutDirection: layoutDirection
                    )
                }
            }
        }
        
        func spacing() -> Spacing {
            let w20 = unsafe self.header.pointee.majorAxis
            var spacing = unsafe self.header.pointee.proxies.isEmpty ? .zero : Spacing(minima: [:])
            
            // <+100>
            for (index, subview) in unsafe self.header.pointee.proxies.enumerated() {
                var w8: Edge.Set = (w20 != .horizontal) ? .trailing : .bottom
                var w9: Edge.Set = (w20 != .horizontal) ? .leading : .top
                let w28 = w9.union(w8)
                
                if index == 0 {
                    let axis = unsafe self.header.pointee.majorAxis
                    w8 = (axis != .vertical) ? .leading : .top
                } else {
                    w8 = []
                }
                
                if unsafe index != self.header.pointee.proxies.count &- 1 {
                    w9 = []
                } else {
                    let axis = unsafe self.header.pointee.majorAxis
                    w9 = (axis == .vertical) ? .bottom : .trailing
                }
                
                let edge = unsafe AbsoluteEdge.Set(
                    w8.union(w28).union(w9),
                    layoutDirection: self.header.pointee.proxies.layoutDirection
                )
                
                let _spacing = subview.spacing
                spacing.incorporate(edge, of: _spacing.spacing)
            }
            
            return spacing
        }
        
        func explicitAlignment(_ key: AlignmentKey, at size: ViewSize) -> CGFloat? {
            /*
             key -> x0 -> x21
             size -> x1 -> sp + 0xb0
             header -> x2 -> x22
             children -> x3/x4 -> x19/x20
             */
            let proposal = self.proposalWhenPlacing(in: size)
            self.placeChildren(in: proposal)
            
            var result: CGFloat? = nil
            var x22 = 0
            
            for child in self.children {
                // <+172>
                guard let value: CGFloat = child.geometry[key] else {
                    continue
                }
                
                let d8: CGFloat
                switch key.axis {
                case .horizontal:
                    d8 = child.geometry.origin.x
                case .vertical:
                    d8 = child.geometry.origin.y
                }
                
                key.id._combineExplicit(childValue: d8 + value, x22, into: &result)
                x22 += 1
            }
            
            return result
        }
        
        func placeChildren(in size: ProposedViewSize) {
            /*
             header -> x4
             children -> x5, x6 -> x25, x24
             */
            guard unsafe size != header.pointee.lastProposedSize else {
                return
            }
            guard unsafe !children.isEmpty else {
                return
            }
            
            let minorProposal: CGFloat?
            switch unsafe header.pointee.majorAxis {
            case .horizontal:
                minorProposal = size[.vertical]
            case .vertical:
                minorProposal = size[.horizontal]
            }
            placeChildren1(in: size) { _ in
                return minorProposal
            }
            
            if unsafe header.pointee.resizeChildrenWithTrailingOverflow {
                resizeAnyChildrenWithTrailingOverflow(in: size)
            }
            unsafe header.pointee.lastProposedSize = size
        }
        
        func proposalWhenPlacing(in size: ViewSize) -> ProposedViewSize {
            // x11/w8/x12/w10
            let proposal = size.proposal
            let majorAxis = self.header.pointee.majorAxis
            let w13 = (majorAxis == .horizontal) ? (proposal.height == nil) : (proposal.width == nil)
            
            if w13 {
                // <+56>
                return ProposedViewSize(
                    width: (majorAxis != .horizontal) ? (proposal.width ?? size.width) : proposal.width,
                    height: (majorAxis == .horizontal) ? (proposal.height ?? size.height) : proposal.height
                )
            } else {
                // <+88>
                return ProposedViewSize(width: proposal.width, height: proposal.height)
            }
        }
        
        func resizeAnyChildrenWithTrailingOverflow(in size: ProposedViewSize) {
            assertUnimplemented()
        }
        
        func placeChildren1(in size: ProposedViewSize, minorProposalForChild: (StackLayout.Child) -> CGFloat?) {
            // $s7SwiftUI11StackLayoutV23UnmanagedImplementation33_00690F480F8D293143B214DBE6D72CD0LLV14placeChildren12in21minorProposalForChildyAA16ProposedViewSizeV_12CoreGraphics7CGFloatVSgAC0T0AELLVXEtF03$s7a4UI11cd3V23e22Implementation33_00690ghijklm26LLV13placeChildren2inyAA16uvw6V_tF12x9Graphics7z6VSgAC5T10AELLVXEfU_AOTf1ncn_n
            /*
             header -> x4
             children -> x5, x6 -> x21, x20
             minorProposalForChild의 결과값 -> x7
             */
            if unsafe size[header.pointee.majorAxis] == nil {
                sizeChildrenIdeally(in: size, minorProposalForChild: minorProposalForChild)
            } else {
                sizeChildrenGenerallyWithConcreteMajorProposal(in: size, minorProposalForChild: minorProposalForChild)
            }
            
            var d14: CGFloat = 0
            var d13: CGFloat = 0
            var d12: CGFloat = 0
            let d15: CGFloat = 0
            
            for unsafe child in unsafe children {
                // sp + 0x80
                let copy = child
                // w26
                let majorAxis = unsafe header.pointee.majorAxis
                // d8, d9, d10, d11
                let frame = copy.geometry.frame
                
                var d0: CGFloat = 0
                var d1: CGFloat = 0
                if !frame.isNull {
                    d0 = (majorAxis == .horizontal) ? frame.size.height : frame.size.width
                    d1 = (majorAxis == .horizontal) ? frame.origin.y : frame.origin.x
                    
                    d0 += d1
                    
                    let d2: CGFloat
                    if d0 < d1 {
                        d2 = d0
                    } else {
                        d2 = d1
                    }
                    
                    if !(d1 <= d0) {
                        d0 = d1
                    }
                    
                    if d2 <= d0 {
                        d1 = d2
                    } else {
                        d0 = d15
                        d1 = d15
                    }
                }
                
                // <+344>
                if d1 < d13 {
                    d13 = d1
                }
                
                if d12 <= d0 {
                    d12 = d0
                }
                
                assert(!(d13 > d12 || d13.isNaN || d12.isNaN))
            }
            
            // <+380>
            if unsafe !children.isEmpty {
                let majorAxis = unsafe header.pointee.majorAxis
                d14 = 0
                
                for index in unsafe children.indices {
                    var d0 = unsafe children[index].distanceToPrevious
                    d0 += d14
                    
                    if !d0.isNaN {
                        switch majorAxis {
                        case .horizontal:
                            unsafe children[index].geometry.origin.x = d0
                        case .vertical:
                            unsafe children[index].geometry.origin.y = d0
                        }
                    }
                    
                    var d1: CGFloat
                    switch majorAxis {
                    case .horizontal:
                        d1 = unsafe children[index].geometry.origin.y
                    case .vertical:
                        d1 = unsafe children[index].geometry.origin.x
                    }
                    
                    d1 -= d13
                    
                    if !d1.isNaN {
                        switch majorAxis {
                        case .horizontal:
                            unsafe children[index].geometry.origin.y = d1
                        case .vertical:
                            unsafe children[index].geometry.origin.x = d1
                        }
                    }
                    
                    // <+432>
                    switch majorAxis {
                    case .horizontal:
                        d1 = unsafe children[index].geometry.dimensions.size.width
                    case .vertical:
                        d1 = unsafe children[index].geometry.dimensions.size.height
                    }
                    
                    d14 = d0 + d1
                }
            }
            
            // <+536>
            var d0 = d12 - d13
            let d1: CGFloat
            switch unsafe header.pointee.majorAxis {
            case .horizontal:
                d1 = d14
            case .vertical:
                d1 = d0
                d0 = d14
            }
            
            unsafe header.pointee.stackSize = CGSize(width: d1, height: d0)
        }
        
        func sizeChildrenIdeally(in size: ProposedViewSize, minorProposalForChild: (StackLayout.Child) -> CGFloat?) {
            assertUnimplemented()
        }
        
        func sizeChildrenGenerallyWithConcreteMajorProposal(in size: ProposedViewSize, minorProposalForChild: (StackLayout.Child) -> CGFloat?) {
            /*
             size -> x0/w1/x2/w3 -> x24/_/x23/_
             header -> x4 -> x22
             children -> x5/x6 -> x21/x20
             result of minorProposalForChild -> x7 -> sp + 0x10
             */
            let count = unsafe self.children.count
            let w19 = unsafe self.header.pointee.majorAxis
            do {
                let w8 = (w19 == .horizontal) ? (size.width == nil) : (size.height == nil)
                assert(!w8)
            }
            
            // <+80>
            var d8 = unsafe self.header.pointee.internalSpacing
            unsafe self.prioritize(self.children, proposedSize: size)
            
            guard unsafe !self.children.isEmpty else {
                return
            }
            
            var d0 = (w19 == .horizontal) ? size.width! : size.height!
            d8 = d0 - d8
            let d9: CGFloat = 0
            var x26 = 0
            var flag = true
            var x9: Int!
            var x19: Int!
            var x28: Int!
            var d10: CGFloat!
            var d11: CGFloat!
            
            while true {
                if flag {
                    // <+216>
                    x9 = unsafe self.children[x26].fittingOrder
                    d10 = unsafe self.children[x9].layoutPriority
                    x28 = x26
                    
                    while true {
                        let x10 = unsafe self.children[x28].fittingOrder
                        d11 = unsafe self.children[x10].layoutPriority
                        
                        if d11 != d10 {
                            break
                        } else {
                            x28 &+= 1
                            if count != x28 {
                                continue
                            } else {
                                x28 = count
                                break
                            }
                        }
                    }
                    
                    // <+316>
                    assert(!(x28 < x26))
                    assert(!(count < x28))
                    
                    var x10 = unsafe self.children[0].fittingOrder
                    d0 = 0
                    
                    if x9 != x10 {
                        // <+436>
                        if x28 == x26 {
                            // <+508>
                        } else {
                            // <+444>
                            var x9 = x26
                            
                            while true {
                                x10 = unsafe self.children[x9].fittingOrder
                                let d1 = unsafe self.children[x10].majorAxisRangeCache.min!
                                x9 &+= 1
                                d0 = d0 + d1
                                
                                if x28 != x9 {
                                    continue
                                } else {
                                    break
                                }
                            }
                            
                            // <+508>
                        }
                        
                        // <+508>
                        d8 = d8 + d0
                        x19 = x28 &- x26
                        
                        if x28 == x26 {
                            // <+204>
                            x26 = x28
                            if d11 == d10 {
                                // <+896>
                                return
                            } else {
                                // <+216>
                                continue
                            }
                        } else {
                            // <+520>
                        }
                    } else if x28 == count {
                        // <+420>
                        d8 = d8 - d0
                        x19 = x28 &- x26
                        
                        if x28 == x26 {
                            // <+204>
                            x26 = x28
                            if d11 == d10 {
                                // <+896>
                                return
                            } else {
                                // <+216>
                                continue
                            }
                        } else {
                            // <+520>
                        }
                    } else {
                        // <+356>
                        x9 = x28
                        
                        while true {
                            x10 = unsafe self.children[x9].fittingOrder
                            x9 &+= 1
                            let d1 = unsafe self.children[x10].majorAxisRangeCache.min!
                            d0 = d0 + d1
                            
                            if count != x9 {
                                continue
                            } else {
                                break
                            }
                        }
                        
                        // <+420>
                        d8 = d8 - d0
                        x19 = x28 &- x26
                        
                        if x28 == x26 {
                            // <+204>
                            x26 = x28
                            if d11 == d10 {
                                // <+896>
                                return
                            } else {
                                // <+216>
                                continue
                            }
                        } else {
                            // <+520>
                        }
                    }
                    
                    // <+520>
                    assert(!(x28 <= x26))
                }
                
                // <+524>
                assert(!(count == x26))
                
                d0 = CGFloat(x19)
                d0 = d8 / d0
                d0 = (d0 <= 0) ? d9 : d0
                
                let x8_1 = unsafe self.children[x26].fittingOrder
                let proposal: ProposedViewSize
                switch unsafe self.header.pointee.majorAxis {
                case .horizontal:
                    // <+576>
                    proposal = unsafe ProposedViewSize(
                        width: d0,
                        height: minorProposalForChild(self.children[x8_1])
                    )
                case .vertical:
                    // <+560>
                    proposal = unsafe ProposedViewSize(
                        width: minorProposalForChild(self.children[x8_1]),
                        height: d0
                    )
                }
                
                // <+592>
                let subview = unsafe self.header.pointee.proxies[x8_1]
                unsafe self.resize(
                    &self.children[x8_1],
                    proposal: proposal,
                    proxy: subview
                )
                
                // <+828>
                let d12: CGFloat
                switch unsafe self.header.pointee.majorAxis {
                case .horizontal:
                    d12 = unsafe self.children[x8_1].geometry.dimensions.size.value.width
                case .vertical:
                    d12 = unsafe self.children[x8_1].geometry.dimensions.size.value.height
                }
                
                d0 = d8 - d12
                d8 = d0.isNaN ? d8 : d0
                
                x19 &-= 1
                if x19 == 0 {
                    // <+204>
                    flag = true
                    x26 = x28
                    if d11 == d10 {
                        break
                    } else {
                        continue
                    }
                } else {
                    x26 &+= 1
                    // <+524>
                    flag = false
                    continue
                }
            }
        }
        
        func resize(_ child: inout StackLayout.Child, proposal: ProposedViewSize, proxy: LayoutSubview) {
            /*
             child -> x0 -> x19
             proposal -> x1/w2/x3/w4
             proxy -> x5
             header -> x6 -> x21
             */
            let dimensions = proxy.dimensions(in: proposal)
            var d0 = unsafe dimensions[self.header.pointee.minorAxisAlignment]
            d0 = d0.isNaN ? .infinity : d0
            
            let w8 = unsafe self.header.pointee.majorAxis
            d0 = -d0
            let d1: CGFloat = 0
            let d12 = (w8 == .horizontal) ? d1 : d0
            let d13 = (w8 == .horizontal) ? d0 : d1
            
            child.geometry = ViewGeometry(
                origin: CGPoint(x: d12, y: d13),
                dimensions: dimensions
            )
        }
    }
}
