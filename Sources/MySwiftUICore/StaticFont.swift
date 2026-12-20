// 8E1DB939D259D2398F9C69CD6CEBF23D
internal import CoreText

protocol StaticFontModifier {
    static var tag: Font.StaticModifierTag { get }
    static func modify(descriptor: inout CTFontDescriptor, in context: Font.Context)
    static func modify(traits: inout Font.ResolvedTraits)
}

final class AnyStaticFontModifier<T : StaticFontModifier> : AnyFontModifier, @unchecked Sendable {
    override func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
        T.modify(descriptor: &descriptor, in: context)
    }
    
    override func modify(traits: inout Font.ResolvedTraits) {
        T.modify(traits: &traits)
    }
    
    override func isEqual(to other: AnyFontModifier) -> Bool {
        return other is Self
    }
    
    override func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(T.self))
    }
    
    override var typeID: ObjectIdentifier {
        return ObjectIdentifier(T.self)
    }
}

extension Font {
    struct BoldModifier : UndoableStaticFontModifier {
        static var tag: Font.StaticModifierTag {
            assertUnimplemented()
        }
        
        static func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            assertUnimplemented()
        }
        
        static func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        static var undoableTag: Font.UndoableStaticModifierTag {
            assertUnimplemented()
        }
        
        static func undo(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            assertUnimplemented()
        }
        
        static func undo(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
    }
    
    enum StaticModifierTag : Codable {
        case monospacedDigit
        case undo(UndoableStaticModifierTag)
        case `do`(UndoableStaticModifierTag)
    }
    
    struct ItalicModifier: UndoableStaticFontModifier {
        static var tag: Font.StaticModifierTag {
            assertUnimplemented()
        }
        
        static func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            let _descriptor = CTFontDescriptorCreateCopyWithSymbolicTraits(
                descriptor,
                .traitItalic,
                .traitItalic
            ) ?? descriptor
            
            descriptor = _descriptor
        }
        
        static func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        static var undoableTag: Font.UndoableStaticModifierTag {
            assertUnimplemented()
        }
        
        static func undo(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            assertUnimplemented()
        }
        
        static func undo(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
    }
    
    struct MonospacedModifier: UndoableStaticFontModifier {
        static var tag: Font.StaticModifierTag {
            assertUnimplemented()
        }
        
        static func modify(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            assertUnimplemented()
        }
        
        static func modify(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
        
        static var undoableTag: Font.UndoableStaticModifierTag {
            assertUnimplemented()
        }
        
        static func undo(descriptor: inout CTFontDescriptor, in context: Font.Context) {
            assertUnimplemented()
        }
        
        static func undo(traits: inout Font.ResolvedTraits) {
            assertUnimplemented()
        }
    }
    
    enum UndoableStaticModifierTag : Codable, Hashable {
        case bold
        case italic
        case monospaced
    }
}

extension StaticFontModifier {
    static func modify(traits: inout Font.ResolvedTraits) {
        assertUnimplemented()
    }
}

protocol UndoableStaticFontModifier : StaticFontModifier {
    static var undoableTag: Font.UndoableStaticModifierTag { get }
    static func undo(descriptor: inout CTFontDescriptor, in context: Font.Context)
    static func undo(traits: inout Font.ResolvedTraits)
}

extension UndoableStaticFontModifier {
    static var tag: Font.StaticModifierTag {
        assertUnimplemented()
    }
    
    static func undo(traits: inout Font.ResolvedTraits) {
        assertUnimplemented()
    }
}
