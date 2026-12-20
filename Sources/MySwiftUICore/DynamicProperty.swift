// 56D4CED87D5B226E2B40FB60C47D6F49
package import AttributeGraph

public protocol DynamicProperty {
    static func _makeProperty<T>(in buffer: inout _DynamicPropertyBuffer, container: _GraphValue<T>, fieldOffset: Int, inputs: inout _GraphInputs)
    static var _propertyBehaviors: UInt32 { get }
    func update()
}

extension DynamicProperty {
    public static func _makeProperty<T>(in buffer: inout _DynamicPropertyBuffer, container: _GraphValue<T>, fieldOffset: Int, inputs: inout _GraphInputs) {
        assertUnimplemented()
    }
    
    public static var _propertyBehaviors: UInt32 {
        return 0
    }
    
    public func update() {
        assertUnimplemented()
    }
    
    fileprivate var instrumentsLinkValueDescription: String {
        assertUnimplemented()
    }
}

func traceDynamicPropertyEvent(
    property: any DynamicProperty,
    elt: UnsafeRawPointer
) {
    Signpost.linkUpdate.traceEvent(
        type: .event,
        object: nil,
        "Updated: %{public}@ [ %p ] - %@",
        args: [
            String(describing: type(of: property)),
            UInt(bitPattern: elt),
            property.instrumentsLinkValueDescription
        ]
    )
}

protocol InstrumentsDescriptiveDynamicProperty : DynamicProperty {
    var _instrumentsLinkValue: Any { get }
}

extension InstrumentsDescriptiveDynamicProperty {
    fileprivate var instrumentsLinkValueDescription: String {
        let value = _instrumentsLinkValue
        
        if let value = value as? InstrumentsDescriptiveDynamicProperty {
            return value.instrumentsLinkValueDescription
        } else {
            return String(describing: _instrumentsLinkValue)
        }
    }
}

extension State : InstrumentsDescriptiveDynamicProperty {
    var _instrumentsLinkValue: Any {
        assertUnimplemented()
    }
}

extension Environment : InstrumentsDescriptiveDynamicProperty {
    var _instrumentsLinkValue: Any {
        assertUnimplemented()
    }
}

extension Binding : InstrumentsDescriptiveDynamicProperty {
    var _instrumentsLinkValue: Any {
        assertUnimplemented()
    }
}

extension DynamicProperty {
    package static func addTreeValue<T, U>(_ attribute: Attribute<T>, as firstType: U.Type, at fieldOffset: Int, in secondType: any Any.Type, flags: TreeValueFlags = []) {
        guard Subgraph.shouldRecordTree else {
            return
        }
        
        addTreeValueSlow(attribute.identifier, as: firstType, in: secondType, fieldOffset: fieldOffset, flags: flags)
    }
    
    static func addTreeValue<T>(_: Attribute<T>, at: Int, in: any Any.Type, flags: TreeValueFlags) {
        assertUnimplemented()
    }
    
    static func addTreeValueSlow<T>(_ attribute: AnyAttribute, as firstType: T.Type, in secondType: Any.Type, fieldOffset: Int, flags: TreeValueFlags = []) {
        let fields = unsafe DynamicPropertyCache.fields(of: secondType)
        
        // inlined
        if let name = unsafe fields._name(at: fieldOffset) {
            unsafe Subgraph.addTreeValue(
                Attribute<T>(identifier: attribute),
                forKey: name,
                flags: flags.rawValue
            )
        } else {
            unsafe Subgraph.addTreeValue(
                Attribute<T>(identifier: attribute),
                forKey: "<unknown>",
                flags: flags.rawValue
            )
        }
    }
}

@inline(always) // 원래 없음
func assertBodyType<T : BodyAccessor>(_ type: T.Type = T.self) {
    precondition(T.Body.self != Never.self, "\(T.Container.self) may not have Body == Never")
}
