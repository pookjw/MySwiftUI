// DC167C463E6601B3880A23A75ACAA63B
internal import AttributeGraph
private import os.log

public enum _VariadicView {
    public typealias Root = _VariadicView_Root
    public typealias ViewRoot = _VariadicView_ViewRoot
    public typealias Children = _VariadicView_Children
    public typealias UnaryViewRoot = _VariadicView_UnaryViewRoot
    public typealias MultiViewRoot = _VariadicView_MultiViewRoot
    
    @frozen public struct Tree<Root, Content> where Root : _VariadicView_Root {
        public var root: Root
        public var content: Content
        
        @inlinable package init(root: Root, content: Content) {
            self.root = root
            self.content = content
        }
        
        @inlinable public init(_ root: Root, @ViewBuilder content: () -> Content) {
            self.root = root
            self.content = content()
        }
    }
}

extension _VariadicView.Tree : View where Root : _VariadicView_ViewRoot, Content : View {
    public typealias Body = Never
    
    nonisolated public static func _makeView(view: _GraphValue<_VariadicView.Tree<Root, Content>>, inputs: _ViewInputs) -> _ViewOutputs {
        // sp + 0x260
        let copy_1 = inputs
        // view -> w28
        // sp + 0x200
        var copy_2 = inputs
        // sp + 0x1a0
        let _ = copy_1
        
        copy_2[ViewListOptionsInput.self] = Root.viewListOptions
        
        // <+188>
        // sp + 0xc8
        let root: _GraphValue<Root> = view[{ tree in
            return .of(&tree.root)
        }]
        
        // <+276>
        // sp + 0x70
        let copy_4 = copy_2
        return Root._makeView(root: root, inputs: copy_4) { [view] graph, inputs in
            // $s7SwiftUI13_VariadicViewO4TreeVA2A01_cd1_D4RootRzAA0D0R_rlE05_makeD04view6inputsAA01_D7OutputsVAA11_GraphValueVyAEy_xq_GG_AA01_D6InputsVtFZAA01_d4ListJ0VAA01_K0V_ARtXEfU0_TA
            let listOptions = inputs[ViewListOptionsInput.self]
            let content: _GraphValue<Content> = view[{ tree in
                return .of(&tree.content)
            }]
            
            return Content.makeDebuggableViewList(
                view: content,
                inputs: _ViewListInputs(
                    inputs.base,
                    options: listOptions
                )
            )
        }
    }
    
    nonisolated public static func _makeViewList(view: _GraphValue<_VariadicView.Tree<Root, Content>>, inputs: _ViewListInputs) -> _ViewListOutputs {
        /*
         view -> x0 -> w28
         */
        // sp + 0x50
        var copy_1 = inputs
        // x20
        let listOptions = Root.viewListOptions
        copy_1.base[ViewListOptionsInput.self] = listOptions
        
        // <+140>
        return Root._makeViewList(root: view[{ .of(&$0.root)} ], inputs: copy_1) { graph, inputs in
            // $s7SwiftUI13_VariadicViewO4TreeVA2A01_cd1_D4RootRzAA0D0R_rlE05_makeD4List4view6inputsAA01_dH7OutputsVAA11_GraphValueVyAEy_xq_GG_AA01_dH6InputsVtFZAlA01_L0V_ARtcfU0_TA
            /*
             inputs -> x1 -> x25
             */
            // x29 - 0xc8
            var copy_1 = inputs
            let listOptions = inputs.base[ViewListOptionsInput.self]
            copy_1.options.formUnion(listOptions)
            
            let content = view[{ .of(&$0.content) }]
            return Content.makeDebuggableViewList(view: content, inputs: copy_1)
        }
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
}

extension _VariadicView.Tree : PrimitiveView, UnaryView where Root : _VariadicView_ViewRoot, Content : View {}

@available(*, unavailable)
extension _VariadicView.Tree : Sendable {
}

@available(*, unavailable)
extension _VariadicView : Sendable {
}

public protocol _VariadicView_Root {
    static var _viewListOptions: Int { get }
}

extension _VariadicView_Root {
    public static var _viewListOptions: Int {
        return 0
    }
    
    static var viewListOptions: _ViewListInputs.Options {
        return _ViewListInputs.Options(rawValue: self._viewListOptions)
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs, body: (_ViewListCountInputs) -> Int?) -> Int? {
        assertUnimplemented()
    }
}

@preconcurrency @MainActor public protocol _VariadicView_ViewRoot : _VariadicView_Root {
    nonisolated static func _makeView(root: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs
    nonisolated static func _makeViewList(root: _GraphValue<Self>, inputs: _ViewListInputs, body: @escaping (_Graph, _ViewListInputs) -> _ViewListOutputs) -> _ViewListOutputs
    nonisolated static func _viewListCount(inputs: _ViewListCountInputs, body: (_ViewListCountInputs) -> Int?) -> Int?
    
    associatedtype Body : View
    @ViewBuilder @MainActor @preconcurrency func body(children: _VariadicView.Children) -> Self.Body
}

extension _VariadicView_ViewRoot where Self.Body == Never {
    @MainActor @preconcurrency public func body(children: _VariadicView.Children) -> Never {
        fatalError("body() should not be called on \(_typeName(Self.self, qualified: false)).")
    }
}

extension _VariadicView_ViewRoot {
    nonisolated public static func _makeView(root: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs {
        return self.makeView(root: root, inputs: inputs, body: body)
    }
    
    nonisolated public static func _makeViewList(root: _GraphValue<Self>, inputs: _ViewListInputs, body: @escaping (_Graph, _ViewListInputs) -> _ViewListOutputs) -> _ViewListOutputs {
        /*
         root -> x0 -> w28
         inputs -> x1 -> x27
         */
        // sp + 0xd8
        let outputs_1 = body(_Graph(), inputs)
        // x21
        let copy_1 = inputs
        // sp + 0x50
        var copy_2 = copy_1
        // w20
        let listAttribute = outputs_1.makeAttribute(inputs: _ViewListInputs(inputs.base))
        let fields = unsafe DynamicPropertyCache.fields(of: Self.self)
        let (body, buffer) = unsafe self.makeBody(root: root, list: listAttribute, inputs: &copy_2.base, fields: fields)
        let outputs_2 = Self.Body.makeDebuggableViewList(view: body, inputs: copy_2)
        
        if let buffer {
            unsafe buffer.traceMountedProperties(to: root, fields: fields)
        }
        
        return outputs_2
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs) -> Int? {
        assertUnimplemented()
    }
    
    nonisolated static func makeView(root: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs {
        /*
         root -> x0 -> w27
         inputs -> x1
         body -> x2/x3
         return pointer -> sp + 0x28
         */
        var copy = inputs
        // sp + 0x150
        let listOutputs = body(_Graph(), copy)
        
        // <+164>
        // sp + 0x1b0
        let listInputs = _ViewListInputs(
            copy.base,
            implicitID: 0,
            options: []
        )
        
        // w20
        let listAttribute = listOutputs.makeAttribute(inputs: listInputs)
        // sp + 0x1b0
        let fields = unsafe DynamicPropertyCache.fields(of: Self.self)
        let (body, buffer) = unsafe self.makeBody(root: root, list: listAttribute, inputs: &copy.base, fields: fields)
        let outputs = Self.Body.makeDebuggableView(view: body, inputs: copy)
        
        if let buffer {
            unsafe buffer.traceMountedProperties(to: root, fields: fields)
        }
        
        return outputs
    }
    
    nonisolated fileprivate static func makeBody(root: _GraphValue<Self>, list: Attribute<ViewList>, inputs: inout _GraphInputs, fields: DynamicPropertyCache.Fields) -> (_GraphValue<Self.Body>, _DynamicPropertyBuffer?) {
        precondition(
            TypeID(Self.self).isValueType,
            "view roots must be value types (either a struct or an enum); \(_typeName(Self.self, qualified: false)) is a class."
        )
        
        return unsafe ViewRootBodyAccessor<Self>(list: list, contentSubgraph: .current!).makeBody(container: root, inputs: &inputs, fields: fields)
    }
}

public protocol _VariadicView_UnaryViewRoot : _VariadicView_ViewRoot {
}

extension _VariadicView_UnaryViewRoot {
    nonisolated public static func _makeViewList(root: _GraphValue<Self>, inputs: _ViewListInputs, body: @escaping (_Graph, _ViewListInputs) -> _ViewListOutputs) -> _ViewListOutputs {
        assertUnimplemented()
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs, body: (_ViewListCountInputs) -> Int?) -> Int? {
        assertUnimplemented()
    }
}

public protocol _VariadicView_MultiViewRoot : _VariadicView_ViewRoot {
}

extension _VariadicView_MultiViewRoot {
    nonisolated public static func _makeView(root: _GraphValue<Self>, inputs: _ViewInputs, body: (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs {
        assertUnimplemented()
    }
    
    nonisolated public static func _viewListCount(inputs: _ViewListCountInputs, body: (_ViewListCountInputs) -> Int?) -> Int? {
        assertUnimplemented()
    }
}

public struct _VariadicView_Children : @unchecked Sendable {
    var list: any ViewList
    var contentSubgraph: Subgraph
    var transform: _ViewList_SublistTransform
    
    init(_ list: ViewList, contentSubgraph: Subgraph, transform: _ViewList_SublistTransform = _ViewList_SublistTransform()) {
        self.list = list
        self.contentSubgraph = contentSubgraph
        self.transform = transform
    }
}

extension _VariadicView_Children : RandomAccessCollection {
    public struct Element : View, UnaryView, PrimitiveView, Identifiable {
        @safe nonisolated(unsafe) var view: _ViewList_View
        @safe nonisolated(unsafe) var traits: ViewTraitCollection
        
        public var id: AnyHashable {
            return self.view.viewID
        }
        
        public func id<ID>(as _: ID.Type = ID.self) -> ID? where ID : Hashable {
            assertUnimplemented()
        }
        
        public subscript<Trait>(key: Trait.Type) -> Trait.Value where Trait : _ViewTraitKey {
            get {
                assertUnimplemented()
            }
            set {
                assertUnimplemented()
            }
        }
        
        nonisolated public static func _makeView(view: _GraphValue<_VariadicView_Children.Element>, inputs: _ViewInputs) -> _ViewOutputs {
            let view = view[{ .of(&$0.view) }]
            return _ViewList_View.makeDebuggableView(view: view, inputs: inputs)
        }
        
        public typealias Body = Never
        public typealias ID = AnyHashable
    }
    
    public var startIndex: Int {
        return 0
    }
    
    public var endIndex: Int {
        return Update.ensure {
            return self.list.count
        }
    }
    
    public subscript(index: Int) -> _VariadicView_Children.Element {
        var element: _VariadicView_Children.Element?
        
        Update.ensure {
            // $s7SwiftUI22_VariadicView_ChildrenVyAC7ElementVSicigyyXEfU_
            var transform = self.transform
            
            transform.withTemporaryTransform { transform in
                var index = index
                self.list.applySublists(from: &index, list: nil, transform: transform) { sublist in
                    // $s7SwiftUI22_VariadicView_ChildrenVyAC7ElementVSicigyyXEfU_SbAA01_D30List_TemporarySublistTransformVXEfU_SbAA01_dg1_I0VXEfU_TA
                    /*
                     sublist -> x0
                     self -> x1
                     element -> x2 -> x19
                     */
                    if sublist.start >= sublist.count {
                        return true
                    }
                    
                    let contentSubgraph = self.contentSubgraph
                    let elements = sublist.elements
                    
                    element = _VariadicView_Children.Element(
                        view: _ViewList_View(
                            elements: elements,
                            releaseElements: elements.subgraphs.retain(),
                            id: sublist.id,
                            index: sublist.start,
                            count: sublist.count,
                            contentSubgraph: contentSubgraph
                        ),
                        traits: sublist.traits
                    )
                    
                    return false
                }
            }
        }
        
        if let element {
            return element
        } else {
            unsafe os_log(.fault, log: Log.internalErrorsLog, "Accessing invalid variadic view child at index %d", index)
            return _VariadicView_Children.Element(
                view: _ViewList_View(
                    elements: _ViewList_SubgraphElements(
                        base: EmptyViewListElements(),
                        subgraphs: _ViewList_SublistSubgraphStorage(subgraphs: [])
                    ),
                    releaseElements: nil,
                    id: _ViewList_ID(implicitID: ~index),
                    index: 0,
                    count: 0,
                    contentSubgraph: nil
                ),
                traits: ViewTraitCollection()
            )
        }
    }
    
    public typealias Index = Int
    public typealias Indices = Range<Int>
    public typealias Iterator = IndexingIterator<_VariadicView_Children>
    public typealias SubSequence = Slice<_VariadicView_Children>
}

@available(*, unavailable)
extension _VariadicView_Children.Element : Sendable {
}

@available(*, unavailable)
extension _VariadicView_Children : Sendable {
}

protocol _VariadicView_ImplicitRootVisitor {
    mutating func visit<T : _VariadicView_ImplicitRoot>(type: T.Type)
}

protocol _VariadicView_ImplicitRoot : _VariadicView_ViewRoot, _VariadicView_AnyImplicitRoot {
    nonisolated static var implicitRoot: Self {
        get
    }
}

extension _VariadicView_ImplicitRoot {
    nonisolated static func visitType<T : _VariadicView_ImplicitRootVisitor>(visitor: inout T) {
        visitor.visit(type: Self.self)
    }
}

protocol _VariadicView_AnyImplicitRoot {
    nonisolated static func visitType<T : _VariadicView_ImplicitRootVisitor>(visitor: inout T)
}

extension View {
    nonisolated static func makeImplicitRoot(view: _GraphValue<Self>, inputs: _ViewInputs) -> _ViewOutputs {
        return _ViewOutputs.multiView(inputs: inputs) { [view] graph, inputs in
            // $s7SwiftUI4ViewPAAE16makeImplicitRoot4view6inputsAA01_C7OutputsVAA11_GraphValueVyxG_AA01_C6InputsVtFZAA01_c4ListI0VAA01_J0V_AMtcfU_
            let listInputs = inputs.implicitRootBodyInputs
            return Self.makeDebuggableViewList(view: view, inputs: listInputs)
        }
    }
}

extension _ViewOutputs {
    static func multiView(inputs: _ViewInputs, body: @escaping (_Graph, _ViewInputs) -> _ViewListOutputs) -> _ViewOutputs {
        var visitor = MakeViewRoot(
            inputs: inputs,
            body: body,
            outputs: nil
        )
        inputs.implicitRootType.visitType(visitor: &visitor)
        
        return visitor.outputs!
    }
}

fileprivate struct MakeViewRoot : _VariadicView_ImplicitRootVisitor {
    var inputs: _ViewInputs
    var body: (_Graph, _ViewInputs) -> _ViewListOutputs
    var outputs: _ViewOutputs?
    
    mutating func visit<T>(type: T.Type) where T : _VariadicView_ImplicitRoot {
        // sp + 0x220
        let copy_1 = inputs
        // sp + 0x2e0
        var copy_2 = inputs
        // sp + 0x280
        let copy_3 = copy_1
        // x25
        let implicitRoot = type.implicitRoot
        // x24
        let attribute = copy_2.intern(implicitRoot, id: .implicitViewRoot)
        _ = consume copy_3
        
        copy_2 = inputs
        // sp + 0x1c0
        let copy_4 = inputs
        // sp + 0x160
        let _ = copy_2
        copy_2[ViewListOptionsInput.self] = _ViewListInputs.Options(rawValue: T._viewListOptions)
        // sp + 0x7c
        let graphValue = _GraphValue<T>(attribute)
        
        // sp + 0x90
        let copy_6 = copy_4
        // sp + 0x20
        let _ = copy_4
        // sp + 0x160
        let _ = copy_6
        
        self.outputs = T._makeView(root: graphValue, inputs: copy_2, body: body)
    }
}

fileprivate struct ImplicitRootType : ViewInput {
    @safe static nonisolated(unsafe) let defaultValue: (any _VariadicView_AnyImplicitRoot.Type) = _VStackLayout.self
}

extension _ViewInputs {
    var implicitRootType: (any _VariadicView_AnyImplicitRoot.Type) {
        get {
            return self[ImplicitRootType.self]
        }
        set {
            self[ImplicitRootType.self] = newValue
        }
        _modify {
            assertUnimplemented()
        }
    }
}

struct ViewListOptionsInput : ViewInput {
    static var defaultValue: _ViewListInputs.Options {
        return []
    }
}

fileprivate struct ViewRootBodyAccessor<Root : _VariadicView_ViewRoot> : BodyAccessor {
    typealias Body = Root.Body
    typealias Container = Root
    
    @Attribute private(set) var list: ViewList
    private(set) var contentSubgraph: Subgraph
    
    func updateBody(of container: Root, changed: Bool) {
        /*
         container -> x0 -> x21
         changed -> w1 -> w23
         */
        // (x29 - 0x88, x25)
        let (list, listChanged) = self.$list.changedValue(options: [])
        
        guard changed || listChanged else {
            return
        }
        
        // <+428>
        let contentSubgraph = self.contentSubgraph
        let transform = _ViewList_SublistTransform()
        // x19 + 0x50
        let unchecked = UncheckedSendable(container)
        let children = _VariadicView_Children(list, contentSubgraph: contentSubgraph, transform: transform)
        
        setBody {
            // $s7SwiftUI20ViewRootBodyAccessor33_DC167C463E6601B3880A23A75ACAA63BLLV06updateE02of7changedyx_SbtF0E0QzyXEfU_
            let body = MainActor.assumeIsolated {
                // $s7SwiftUI20ViewRootBodyAccessor33_DC167C463E6601B3880A23A75ACAA63BLLV06updateE02of7changedyx_SbtF0E0QzyXEfU_AA17UncheckedSendableVyAIGyScMYcXEfU_
                let body = unchecked.value.body(children: children)
                return UncheckedSendable(body)
            }
            
            return body.value
        }
    }
}
