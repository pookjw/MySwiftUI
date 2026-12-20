// 93D88693A30DD34F9C9D4BE382D691E3
internal import Foundation
private import Synchronization

extension AttributedString {
    struct AttributeDependencies {
        private var base: [AttributedString.AnyAttribute: AttributedString.Keys]
    }
    
    struct Keys : Hashable, SetAlgebra, Sequence {
        typealias Element = any AttributedStringKey.Type
        typealias ArrayLiteralElement = any AttributedStringKey.Type
        
        private var set: Set<AttributedString.AnyAttribute>
        
        fileprivate static let scopeCache = Mutex<[ObjectIdentifier : AttributedString.Keys]>([:])
        
        var isEmpty: Bool {
            assertUnimplemented()
        }
        
        func hash(into hasher: inout Hasher) {
            assertUnimplemented()
        }
        
        static func == (lhs: AttributedString.Keys, rhs: AttributedString.Keys) -> Bool {
            assertUnimplemented()
        }
        
        init() {
            self.set = Set()
        }
        
        func contains(_ member: any AttributedStringKey.Type) -> Bool {
            assertUnimplemented()
        }
        
        func union(_ other: AttributedString.Keys) -> AttributedString.Keys {
            assertUnimplemented()
        }
        
        func intersection(_ other: AttributedString.Keys) -> AttributedString.Keys {
            assertUnimplemented()
        }
        
        func symmetricDifference(_ other: AttributedString.Keys) -> AttributedString.Keys {
            assertUnimplemented()
        }
        
        func insert(_ newMember: any AttributedStringKey.Type) -> (inserted: Bool, memberAfterInsert: any AttributedStringKey.Type) {
            assertUnimplemented()
        }
        
        func remove(_ member: any AttributedStringKey.Type) -> (any AttributedStringKey.Type)? {
            assertUnimplemented()
        }
        
        func update(with newMember: any AttributedStringKey.Type) -> (any AttributedStringKey.Type)? {
            assertUnimplemented()
        }
        
        func formUnion(_ other: AttributedString.Keys) {
            assertUnimplemented()
        }
        
        func formIntersection(_ other: AttributedString.Keys) {
            assertUnimplemented()
        }
        
        func formSymmetricDifference(_ other: AttributedString.Keys) {
            assertUnimplemented()
        }
        
        func subtracting(_ other: AttributedString.Keys) -> AttributedString.Keys {
            assertUnimplemented()
        }
        
        func isSubset(of other: AttributedString.Keys) -> Bool {
            assertUnimplemented()
        }
        
        func isDisjoint(with other: AttributedString.Keys) -> Bool {
            assertUnimplemented()
        }
        
        func isSuperset(of other: AttributedString.Keys) -> Bool {
            assertUnimplemented()
        }
        
        init<S>(_ sequence: S) where S : Sequence, Element == S.Element {
            self.set = Set(sequence.map { AttributedString.AnyAttribute.swift($0) })
        }
        
        func subtract(_ other: AttributedString.Keys) {
            assertUnimplemented()
        }
        
        init(arrayLiteral elements: ArrayLiteralElement...) {
            assertUnimplemented()
        }
        
        func makeIterator() -> some IteratorProtocol<Element> {
            assertUnimplemented()
            return SetIterator(iterator: self.set.makeIterator()) // TODO
        }
    }
    
    fileprivate enum AnyAttribute : Hashable {
        static func == (lhs: AttributedString.AnyAttribute, rhs: AttributedString.AnyAttribute) -> Bool {
            switch (lhs, rhs) {
            case (.swift(let lhsKey), .swift(let rhsKey)):
                return lhsKey == rhsKey
            case (.ns(let lhsKey), .ns(let rhsKey)):
                return lhsKey.rawValue == rhsKey.rawValue
            case (.swift(let lhsKey), .ns(let rhsKey)):
                return lhsKey.name == rhsKey.rawValue
            case (.ns(let lhsKey), .swift(let rhsKey)):
                return lhsKey.rawValue == rhsKey.name
            }
        }
        
        case swift(any AttributedStringKey.Type)
        case ns(NSAttributedString.Key)
        
        func hash(into hasher: inout Hasher) {
            switch self {
            case .swift(let key):
                hasher.combine(key.name)
            case .ns(let key):
                hasher.combine(key.rawValue)
            }
        }
    }
    
}

extension AttributeScope {
    static var keys: AttributedString.Keys {
        if let cache = AttributedString.Keys.scopeCache.withLock({ $0[ObjectIdentifier(self)] }) {
            return cache
        }
        
        let keys = AttributedString.Keys(self.attributeKeys)
        AttributedString.Keys.scopeCache.withLock({ $0[ObjectIdentifier(self)] = keys })
        
        return keys
    }
}

extension AttributedString.AttributeDependencies {
    fileprivate struct PartialIterator {
        private var visitedAttributes: AttributedString.Keys
        private var attributesToVisit: AttributedString.Keys
        private let base: AttributedString.AttributeDependencies
    }
}

extension AttributedString.Keys {
    fileprivate struct SetIterator : IteratorProtocol {
        private(set) var iterator: Set<AttributedString.AnyAttribute>.Iterator
        
        mutating func next() -> Element? {
            assertUnimplemented()
        }
    }
}
