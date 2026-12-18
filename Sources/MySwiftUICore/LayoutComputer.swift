// 91FCB5522C30220AE13689E45789FEF2
package import AttributeGraph
package import CoreGraphics
internal import Spatial
private import _MySwiftUICoreShims

package struct LayoutComputer : @unchecked Sendable {
    @safe package static let defaultValue = LayoutComputer(LayoutComputer.DefaultEngine())
    @safe static let defaultValue3D = LayoutComputer(LayoutComputer.DefaultEngine3D())
    
    private var box: AnyLayoutEngineBox
    fileprivate var seed: Int
    
    init<T : LayoutEngine>(_ engine: T) {
        if unsafe LayoutTrace.recorder != nil {
            self.box = TracingLayoutEngineBox(engine: engine)
        } else {
            self.box = LayoutEngineBox(engine: engine)
        }
        
        self.seed = 0
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        Update.assertIsLocked()
        return box.sizeThatFits(proposedSize)
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        Update.assertIsLocked()
        return box.explicitAlignment(alignmentKey, at: viewSize)
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        Update.assertIsLocked()
        
        if EnableLayoutDepthStashing.isEnabled {
            var data = LayoutDepthData(depthProposal: proposedSize.depth)
            // x19
            let old = unsafe _threadLayoutDepthData()
            
            // proposedSize -> sp + 0x28
            
            return withUnsafeMutablePointer(to: &data) { pointer in
                unsafe _setThreadLayoutDepthData(pointer)
                let depth = box.depthThatFits(proposedSize)
                unsafe _setThreadLayoutDepthData(old)
                return depth
            }
        } else {
            // <+232>
            // sp + 0x28
            _ = proposedSize
            return box.depthThatFits(proposedSize)
        }
    }
    
    func volumeThatFits(_ size: _ProposedSize3D) -> Size3D {
        Update.assertIsLocked()
        
        if EnableLayoutDepthStashing.isEnabled {
            // <+204>
            var data = LayoutDepthData(depthProposal: size.depth)
            
            return withUnsafeMutablePointer(to: &data) { pointer in
                let old = unsafe LayoutDepthData.current
                unsafe LayoutDepthData.current = unsafe pointer
                
                let size2D = self.sizeThatFits(
                    _ProposedSize(
                        width: size.width,
                        height: size.height
                    )
                )
                
                let depth = self.depthThatFits(size)
                
                let result = Size3D(
                    width: size2D.width,
                    height: size2D.height,
                    depth: depth
                )
                
                unsafe LayoutDepthData.current = old
                return result
            }
        } else {
            // <+396>
            let size2D = self.sizeThatFits(
                _ProposedSize(
                    width: size.width,
                    height: size.height
                )
            )
            
            let depth = self.depthThatFits(size)
            
            let result = Size3D(
                width: size2D.width,
                height: size2D.height,
                depth: depth
            )
            
            return result
        }
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        Update.assertIsLocked()
        return box.childGeometries(at: viewSize, origin: origin)
    }
    
    func withMutableEngine<T : LayoutEngine, U>(type: T.Type, do block: (inout T) -> U) -> U {
        Update.assertIsLocked()
        return box.mutateEngine(as: type, do: block)
    }
    
    func requiresTrueDepthLayout() -> Bool {
        return box.requiresTrueDepthLayout()
    }
    
    var layoutPriority: Double {
        Update.assertIsLocked()
        return box.layoutPriority()
    }
    
    func lengthThatFits(_ size: _ProposedSize, in axis: Axis) -> CGFloat {
        Update.assertIsLocked()
        return box.lengthThatFits(size, in: axis)
    }
    
    func explicitDepthAlignment(_ key: DepthAlignmentKey, at size: ViewSize3D) -> CGFloat? {
        Update.assertIsLocked()
        
        if EnableLayoutDepthStashing.isEnabled {
            var data = LayoutDepthData(depthProposal: size.proposal.depth)
            
            return withUnsafeMutablePointer(to: &data) { pointer in
                let old = unsafe LayoutDepthData.current
                unsafe LayoutDepthData.current = unsafe pointer
                
                let result = self.box.explicitDepthAlignment(key, at: size)
                
                unsafe LayoutDepthData.current = old
                return result
            }
        } else {
            let result = self.box.explicitDepthAlignment(key, at: size)
            return result
        }
    }
    
    func spacing() -> Spacing {
        Update.assertIsLocked()
        return box.spacing()
    }
    
    func childPlacement(at size: ViewSize) -> _Placement {
        Update.assertIsLocked()
        return box.childPlacement(at: size)
    }
    
    func childPlacement(at size: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        Update.assertIsLocked()
        return box.childPlacement(at: size, placementContext: placementContext)
    }
    
    func ignoresAutomaticPadding() -> Bool {
        Update.assertIsLocked()
        return box.ignoresAutomaticPadding()
    }
    
    func requiresSpacingProjection() -> Bool {
        Update.assertIsLocked()
        return box.requiresSpacingProjection()
    }
}

extension LayoutComputer : Equatable {
    package static func == (lhs: LayoutComputer, rhs: LayoutComputer) -> Bool {
        return lhs.seed == rhs.seed && lhs.box === rhs.box
    }
}

package protocol LayoutEngine {
    func layoutPriority() -> Double
    func ignoresAutomaticPadding() -> Bool
    func requiresSpacingProjection() -> Bool
    mutating func spacing() -> Spacing
    mutating func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize
    mutating func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat
    mutating func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry]
    mutating func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat?
    mutating func childPlacement(at viewSize: ViewSize) -> _Placement
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement
    mutating func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat?
    func requiresTrueDepthLayout() -> Bool
    var debugContentDescription: String? { get }
}

extension LayoutEngine {
    package func layoutPriority() -> Double {
        return 0
    }
    
    package func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    package func requiresSpacingProjection() -> Bool {
        return false
    }
    
    package func spacing() -> Spacing {
        return Spacing()
    }
    
    package  mutating func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat {
        return self.sizeThatFits(proposedSize)[axis]
    }
    
    package func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }
    
    package func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        return nil
    }
    
    package func childPlacement(at viewSize: ViewSize) -> _Placement {
        assertUnimplemented()
    }
    
    package func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    package func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        return 0
    }
    
    package func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        return nil
    }
    
    package func requiresTrueDepthLayout() -> Bool {
        return false
    }
    
    package var debugContentDescription: String? {
        assertUnimplemented()
    }
}

protocol DerivedLayoutEngine : LayoutEngine {
    var base: LayoutComputer { get }
}

extension DerivedLayoutEngine {
    func layoutPriority() -> Double {
        assertUnimplemented()
    }
    
    func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    func requiresSpacingProjection() -> Bool {
        assertUnimplemented()
    }
    
    func spacing() -> Spacing {
        assertUnimplemented()
    }
    
    func lengthThatFits(_ proposedSize: _ProposedSize, in axis: Axis) -> CGFloat {
        assertUnimplemented()
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        assertUnimplemented()
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize) -> _Placement {
        assertUnimplemented()
    }
    
    func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        assertUnimplemented()
    }
    
    func explicitDepthAlignment(_ alignmentKey: DepthAlignmentKey, at viewSize: ViewSize3D) -> CGFloat? {
        assertUnimplemented()
    }
    
    func requiresTrueDepthLayout() -> Bool {
        assertUnimplemented()
    }
}

extension LayoutComputer {
    struct DefaultEngine : LayoutEngine {
        func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
            return proposedSize.fixingUnspecifiedDimensions()
        }
        
        func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
            assertUnimplemented()
        }
        
        func requiresTrueDepthLayout() -> Bool {
            return false
        }
    }
    
    struct DefaultEngine3D : LayoutEngine {
        func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
            return proposedSize
                .fixingUnspecifiedDimensions()
                .depth
        }
        
        func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
            return proposedSize.fixingUnspecifiedDimensions()
        }
        
        func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
            assertUnimplemented()
        }
    }
}

fileprivate class AnyLayoutEngineBox {
    func mutateEngine<T : LayoutEngine, U>(as type: T.Type, do body: (inout T) -> U) -> U {
        fatalError("abstract")
    }
    
    func layoutPriority() -> Double {
        fatalError("abstract")
    }
    
    func ignoresAutomaticPadding() -> Bool {
        fatalError("abstract")
    }
    
    func requiresSpacingProjection() -> Bool {
        fatalError("abstract")
    }
    
    func spacing() -> Spacing {
        fatalError("abstract")
    }
    
    func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        fatalError("abstract")
    }
    
    func lengthThatFits(_ size: _ProposedSize, in axis: Axis) -> CGFloat {
        fatalError("abstract")
    }
    
    func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        fatalError("abstract")
    }
    
    func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        fatalError("abstract")
    }
    
    func childPlacement(at size: ViewSize) -> _Placement {
        fatalError("abstract")
    }
    
    func childPlacement(at size: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        fatalError("abstract")
    }
    
    func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        fatalError("abstract")
    }
    
    func explicitDepthAlignment(_ key: DepthAlignmentKey, at size: ViewSize3D) -> CGFloat? {
        fatalError("abstract")
    }
    
    func requiresTrueDepthLayout() -> Bool {
        fatalError("abstract")
    }
}

fileprivate class LayoutEngineBox<Engine : LayoutEngine>: AnyLayoutEngineBox {
    var engine: Engine
    
    init(engine: Engine) {
        self.engine = engine
    }
    
    override func mutateEngine<T, U>(as type: T.Type, do body: (inout T) -> U) -> U where T : LayoutEngine {
        guard type == Engine.self else {
            fatalError("Mismatched engine type")
        }
        
        return withUnsafePointer(to: &engine) { pointer in
            let pointer = unsafe UnsafeMutableRawPointer(mutating: pointer)
                .assumingMemoryBound(to: T.self)
            return unsafe body(&pointer.pointee)
        }
    }
    
    override func layoutPriority() -> Double {
        return engine.layoutPriority()
    }
    
    override func ignoresAutomaticPadding() -> Bool {
        assertUnimplemented()
    }
    
    override func requiresSpacingProjection() -> Bool {
        return engine.requiresSpacingProjection()
    }
    
    override func spacing() -> Spacing {
        return engine.spacing()
    }
    
    override func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        return engine.sizeThatFits(proposedSize)
    }
    
    override func lengthThatFits(_ size: _ProposedSize, in axis: Axis) -> CGFloat {
        return engine.lengthThatFits(size, in: axis)
    }
    
    override func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        return engine.childGeometries(at: viewSize, origin: origin)
    }
    
    override func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        return engine.explicitAlignment(alignmentKey, at: viewSize)
    }
    
    override func childPlacement(at size: ViewSize) -> _Placement {
        return engine.childPlacement(at: size)
    }
    
    override func childPlacement(at size: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
        assertUnimplemented()
    }
    
    override func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
        return engine.depthThatFits(proposedSize)
    }
    
    override func explicitDepthAlignment(_ key: DepthAlignmentKey, at size: ViewSize3D) -> CGFloat? {
        return engine.explicitDepthAlignment(key, at: size)
    }
    
    override func requiresTrueDepthLayout() -> Bool {
        return engine.requiresTrueDepthLayout()
    }
}

fileprivate class TracingLayoutEngineBox<T : LayoutEngine>: LayoutEngineBox<T> {
    var attribute: AnyAttribute?

    override func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
        assertUnimplemented()
    }

    override func lengthThatFits(_ size: _ProposedSize, in axis: Axis) -> CGFloat {
        assertUnimplemented()
    }

    override func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
        assertUnimplemented()
    }

    override func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
        assertUnimplemented()
    }
    
    override init(engine: T) {
        assertUnimplemented()
    }
}

struct DepthStashingLayoutComputer : StatefulRule, AsyncAttribute {
    typealias Value = LayoutComputer
    
    @Attribute private var layoutComputer: LayoutComputer
    @Attribute private var depth: ViewDepth
    
    init(layoutComputer: Attribute<LayoutComputer>, depth: Attribute<ViewDepth>) {
        self._layoutComputer = layoutComputer
        self._depth = depth
    }
    
    func updateValue() {
        let layoutComputer = self.layoutComputer
        let depth = self.depth
        let depthProposal = depth.proposal
        
        self.update(
            modify: { engine in
                // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFyqd__zXEfU_AD013DepthStashinggH0V_AM0L0VTG5TA
                engine = DepthStashingLayoutComputer.Engine(base: layoutComputer, depthProposal: depthProposal)
            },
            create: {
                // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFqd__yXEfU0_AD013DepthStashinggH0V_AM0L0VTG5TA
                return DepthStashingLayoutComputer.Engine(base: layoutComputer, depthProposal: depthProposal)
            }
        )
    }
}

extension DepthStashingLayoutComputer {
    struct Engine : DerivedLayoutEngine {
        let base: LayoutComputer
        let depthProposal: CGFloat?
        
        // 원래 없음
        @inline(always)
        fileprivate init(base: LayoutComputer, depthProposal: CGFloat?) {
            self.base = base
            self.depthProposal = depthProposal
        }
        
        func sizeThatFits(_ proposedSize: _ProposedSize) -> CGSize {
            var data = LayoutDepthData(depthProposal: depthProposal)
            
            if EnableLayoutDepthStashing.isEnabled {
                // <+80>
                let old = unsafe _threadLayoutDepthData()
                return withUnsafeMutablePointer(to: &data) { pointer in
                    unsafe _setThreadLayoutDepthData(pointer)
                    let size = base.sizeThatFits(proposedSize)
                    unsafe _setThreadLayoutDepthData(old)
                    return size
                }
            } else {
                // <+240>
                let size = base.sizeThatFits(proposedSize)
                return size
            }
        }
        
        func depthThatFits(_ proposedSize: _ProposedSize3D) -> CGFloat {
            return base.depthThatFits(proposedSize)
        }
        
        func explicitAlignment(_ alignmentKey: AlignmentKey, at viewSize: ViewSize) -> CGFloat? {
            assertUnimplemented()
        }
        
        func childGeometries(at viewSize: ViewSize, origin: CGPoint) -> [ViewGeometry] {
            var data = LayoutDepthData(depthProposal: depthProposal)
            
            if EnableLayoutDepthStashing.isEnabled {
                let old = unsafe _threadLayoutDepthData()
                return withUnsafeMutablePointer(to: &data) { pointer in
                    unsafe _setThreadLayoutDepthData(pointer)
                    let size = base.childGeometries(at: viewSize, origin: origin)
                    unsafe _setThreadLayoutDepthData(old)
                    return size
                }
            } else {
                let size = base.childGeometries(at: viewSize, origin: origin)
                return size
            }
        }
        
        func childPlacement(at viewSize: ViewSize) -> _Placement {
            var data = LayoutDepthData(depthProposal: depthProposal)
            
            if EnableLayoutDepthStashing.isEnabled {
                // <+72>
                let old = unsafe _threadLayoutDepthData()
                return withUnsafeMutablePointer(to: &data) { pointer in
                    unsafe _setThreadLayoutDepthData(pointer)
                    let placement = base.childPlacement(at: viewSize)
                    unsafe _setThreadLayoutDepthData(old)
                    return placement
                }
            } else {
                // <+220>
                return base.childPlacement(at: viewSize)
            }
        }
        
        func childPlacement(at viewSize: ViewSize, placementContext: _PositionAwarePlacementContext) -> _Placement {
            assertUnimplemented()
        }
    }
}

struct EnableLayoutDepthStashing : UserDefaultKeyedFeature, PropertyKey {
    static var key: String {
        return "com.apple.SwiftUI.EnableLayoutDepthStashing"
    }
    
    @safe nonisolated(unsafe) static var cachedValue: Bool? = nil
    
    @safe nonisolated(unsafe) static var defaultFeatureValue: Bool = true
}

func withStashedDepthProposal<T>(execute: (CGFloat?) -> T) -> T {
    let depth: CGFloat?
    if let data = _threadLayoutDepthData() {
        depth = data.assumingMemoryBound(to: CGFloat?.self).pointee
    } else {
        depth = nil
    }
    
    return execute(depth)
}

func withDepthProposalStashing<T>(depth: CGFloat?, execute: () -> T) -> T {
    if EnableLayoutDepthStashing.isEnabled {
        var data = LayoutDepthData(depthProposal: depth)
        
        return withUnsafeMutablePointer(to: &data) { ptr in
            let old = unsafe LayoutDepthData.current
            unsafe LayoutDepthData.current = unsafe ptr
            let result = execute()
            unsafe LayoutDepthData.current = unsafe old
            return result
        }
    } else {
        return execute()
    }
}

extension StatefulRule where Value == LayoutComputer {
    mutating func updateLayoutComputer<T : Layout>(layout: T, environment: Attribute<EnvironmentValues>, attributes: [LayoutProxyAttributes]) {
        let currentAttribute = AnyAttribute.current!
        
        layout.updateLayoutComputer(
            rule: &self,
            layoutContext: SizeAndSpacingContext(
                context: AnyRuleContext(attribute: currentAttribute),
                owner: currentAttribute,
                environment: environment
            ),
            children: LayoutProxyCollection(
                context: AnyRuleContext(attribute: currentAttribute),
                attributes: attributes
            )
        )
    }
    
    mutating func updateLayoutComputer3D<T : Layout3D>(layout: T, environment: Attribute<EnvironmentValues>, attributes: [LayoutProxyAttributes]) {
        let currentAttribute = AnyAttribute.current!
        
        layout.updateLayoutComputer(
            rule: &self,
            layoutContext: SizeAndSpacingContext(
                context: AnyRuleContext(attribute: currentAttribute),
                owner: currentAttribute,
                environment: environment
            ),
            children: LayoutProxyCollection(
                context: AnyRuleContext(attribute: currentAttribute),
                attributes: attributes
            )
        )
    }
    
    mutating func updateSpatialLayoutComputer<L : SpatialLayout>(layout: L, environment: Attribute<EnvironmentValues>, attributes: [LayoutProxyAttributes]) {
        let currentAttribute = AnyAttribute.current!
        
        layout.updateSpatialLayoutComputer(
            rule: &self,
            layoutContext: SizeAndSpacingContext(
                context: AnyRuleContext(attribute: currentAttribute),
                owner: currentAttribute,
                environment: environment
            ),
            children: LayoutProxyCollection(
                context: AnyRuleContext(attribute: currentAttribute),
                attributes: attributes
            )
        )
    }
    
    func update<T : LayoutEngine>(modify: (inout T) -> Void, create: () -> T) {
        if let ptr = AGGraphGetOutputValue(TypeID(Value.self)) {
            var value = ptr.assumingMemoryBound(to: Value.self).pointee
            value.withMutableEngine(type: T.self, do: modify)
            value.seed &+= 1
            self.value = value
        } else {
            self.value = LayoutComputer(create())
        }
    }
    
    package func update<Engine : LayoutEngine>(to engine: Engine) {
        update(
            modify: { _engine in
                // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFyqd__zXEfU_TA
                // engine -> x0 -> x19
                _engine = engine
            },
            create: {
                // $s14AttributeGraph12StatefulRuleP7SwiftUIAD14LayoutComputerV5ValueRtzrlE6update2toyqd___tAD0G6EngineRd__lFqd__yXEfU0_TA
                return engine
            }
        )
    }
    
    package func updateIfNotEqual<Engine : LayoutEngine & Equatable>(to engine: Engine) {
        assertUnimplemented()
    }
}

@safe struct LayoutDepthData {
    var depthProposal: CGFloat?
    
    static var current: UnsafeMutablePointer<LayoutDepthData>? {
        get {
            if let ptr = unsafe _threadLayoutDepthData() {
                return unsafe ptr.assumingMemoryBound(to: LayoutDepthData.self)
            } else {
                return nil
            }
        }
        set {
            unsafe _setThreadLayoutDepthData(newValue)
        }
        _modify {
            var value = unsafe current
            yield unsafe &value
            unsafe current = unsafe value
        }
    }
    
    @inline(always) // 원래 없음
    static func withCurrent<T>(_ block: (CGFloat?) throws -> T) rethrows -> T {
        let value = unsafe LayoutDepthData.current?.pointee.depthProposal
        return try block(value)
    }
}
