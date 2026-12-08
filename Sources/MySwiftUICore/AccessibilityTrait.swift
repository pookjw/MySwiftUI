// 3F072AF2D37E4BBD060A42F9AFFB5042

package enum AccessibilityTrait : UInt64, Hashable, CaseIterable {
    case isButton
    case isHeader
    case isSelected
    case isLink
    case isSearchField
    case isImage
    case playsSound
    case isKeyboardKey
    case isStaticText
    case isSummaryElement
    case updatesFrequently
    case startsMediaSession
    case allowsDirectInteraction
    case causesPageTurn
    case isModal
    case isCheckbox
    case isSwitch
    case isRadioButton
    case isRadioGroup
    case isLabel
    case isSingleSiblingWithGesture
    case isInteractive
    case isTabBar
    case isTabButton
    case isBackButton
    case excludeFromItemChooser
    case isControlGroup
    case isPopupButton
    case isMenuButton
    case isToggle
    case isMathEquation
    case isAccessory
    
    var displayDescription: String? {
        assertUnimplemented()
    }
    
//    var uiTrait: AXSwiftUITraits? {
//        assertUnimplemented()
//    }
    
    var isElementUITrait: Bool {
        assertUnimplemented()
    }
    
    var isContainerUITrait: Bool {
        assertUnimplemented()
    }
    
    var isInteractionUITrait: Bool {
        assertUnimplemented()
    }
}

public struct AccessibilityTraits : SetAlgebra, Sendable {
    public static let isButton = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isButton))
    public static let isHeader = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isHeader))
    public static let isSelected = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isSelected))
    public static let isLink = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isLink))
    public static let isSearchField = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isSearchField))
    public static let isImage = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isImage))
    public static let playsSound = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .playsSound))
    public static let isKeyboardKey = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isKeyboardKey))
    public static let isStaticText = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isStaticText))
    public static let isSummaryElement = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isSummaryElement))
    public static let updatesFrequently = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .updatesFrequently))
    public static let startsMediaSession = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .startsMediaSession))
    public static let allowsDirectInteraction = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .allowsDirectInteraction))
    public static let causesPageTurn = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .causesPageTurn))
    public static let isModal = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isModal))
    @available(macOS 14.0, iOS 17.0, tvOS 17.0, watchOS 10.0, *)
    public static let isToggle = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isToggle))
    @available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
    public static let isTabBar = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isTabBar))
    static let isTabButton = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isTabButton))
    static let isBackButton = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isBackButton))
    static let excludeFromItemChooser = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .excludeFromItemChooser))
    static let isSwitch = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isSwitch))
    static let isMathEquation = AccessibilityTraits(traitSet: AccessibilityTraitSet(trait: .isMathEquation))
    
    fileprivate private(set) var traitSet: AccessibilityTraitSet
    
    public init() {
        self.traitSet = []
    }
    
    @inline(always)
    fileprivate init(traitSet: AccessibilityTraitSet) {
        self.traitSet = traitSet
    }
    
    public func union(_ other: AccessibilityTraits) -> AccessibilityTraits {
        return AccessibilityTraits(traitSet: self.traitSet.union(other.traitSet))
    }
    
    public mutating func formUnion(_ other: AccessibilityTraits) {
        self.traitSet.formUnion(other.traitSet)
    }
    
    public func intersection(_ other: AccessibilityTraits) -> AccessibilityTraits {
        return AccessibilityTraits(traitSet: self.traitSet.intersection(other.traitSet))
    }
    
    public mutating func formIntersection(_ other: AccessibilityTraits) {
        self.traitSet.formIntersection(other.traitSet)
    }
    
    public func symmetricDifference(_ other: AccessibilityTraits) -> AccessibilityTraits {
        return AccessibilityTraits(traitSet: self.traitSet.symmetricDifference(other.traitSet))
    }
    
    public mutating func formSymmetricDifference(_ other: AccessibilityTraits) {
        self.traitSet.formSymmetricDifference(other.traitSet)
    }
    
    public func contains(_ member: AccessibilityTraits) -> Bool {
        return self.traitSet.contains(member.traitSet)
    }
    
    public mutating func insert(_ newMember: AccessibilityTraits) -> (inserted: Bool, memberAfterInsert: AccessibilityTraits) {
        let inserted = !self.traitSet.contains(newMember.traitSet)
        
        if inserted {
            self.traitSet.formUnion(newMember.traitSet)
        }
        
        return (inserted: inserted, memberAfterInsert: self)
    }
    
    public mutating func remove(_ member: AccessibilityTraits) -> AccessibilityTraits? {
        self.traitSet.subtract(member.traitSet)
        return self
    }
    
    public mutating func update(with newMember: AccessibilityTraits) -> AccessibilityTraits? {
        self.traitSet.formIntersection(newMember.traitSet)
        return self.traitSet.isEmpty ? nil : self
    }
    
    public typealias ArrayLiteralElement = AccessibilityTraits
    public typealias Element = AccessibilityTraits
}

package struct AccessibilityTraitSet : OptionSet, Hashable, Codable {
    package let rawValue: UInt64
    
    package init(trait: AccessibilityTrait) {
        self.rawValue = 1 << trait.rawValue
    }
    
    package init(rawValue: UInt64) {
        self.rawValue = rawValue
    }
    
    init(traits: [AccessibilityTrait]) {
        var rawValue: UInt64 = 0
        
        for trait in traits {
            rawValue += 1 << trait.rawValue
        }
        
        self.rawValue = rawValue
    }
}

package struct AccessibilityNullableOptionSet<T : Codable & Hashable & OptionSet> : Hashable, Codable, CustomStringConvertible, CustomDebugStringConvertible, AccessibilityCombinable, ProtobufEncodableMessage, ProtobufDecodableMessage where T.RawValue : Codable & FixedWidthInteger & UnsignedInteger {
    private(set) var value: T
    private(set) var mask: T
    
    subscript(value: T.Element) -> Bool? {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
    
    init() {
        self.value = T()
        self.mask = T()
    }
    
    subscript(value: T.Element, default: Bool) -> Bool {
        assertUnimplemented()
    }
    
    init(implying: T.Element...) {
        let value = T(implying)
        self.value = value
        self.mask = T()
    }
    
    package init(adding: T.Element...) {
        let value = T(adding)
        self.value = value
        self.mask = value
    }
    
    package init(removing: T.Element...) {
        self.value = T()
        self.mask = T(removing)
    }
    
    init(adding: T.Element..., removing: T.Element...) {
        let value = T(adding)
        self.value = value
        self.mask = value
        self.mask.formUnion(T(removing))
    }
    
    var isDefault: Bool {
        assertUnimplemented()
    }
    
    func isSet(_ other: T.Element) -> Bool {
        assertUnimplemented()
    }
    
    @discardableResult
    package mutating func merge(with other: AccessibilityNullableOptionSet<T>) -> Bool {
        assertUnimplemented()
    }
    
    package init(from decoder: any Decoder) throws {
        assertUnimplemented()
    }
    
    package func encode(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
    
    package var description: String {
        assertUnimplemented()
    }
    
    package var debugDescription: String {
        assertUnimplemented()
    }
    
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
    
    package init(from decoder: inout ProtobufDecoder) throws {
        assertUnimplemented()
    }
}

extension AccessibilityNullableOptionSet {
    fileprivate enum CodingKeys : String, CodingKey {
        case value
        case mask
    }
}

extension AccessibilityNullableOptionSet where T == AccessibilityVisibility {
    var resolvesToHidden: Bool {
        assertUnimplemented()
    }
    
    var resolved: AccessibilityVisibility.Resolved? {
        assertUnimplemented()
    }
    
    var shouldApplyPlatformElementOverride: (isAXElement: Bool, isAXElementsHidden: Bool) {
        assertUnimplemented()
    }
}

extension AccessibilityNullableOptionSet where T == AccessibilityTraitSet {
    package init(adding: AccessibilityTraits) {
        self.value = adding.traitSet
        self.mask = adding.traitSet
    }
    
    init(removing: AccessibilityTraits) {
        assertUnimplemented()
    }
    
    init(adding: AccessibilityTrait) {
        assertUnimplemented()
    }
    
    init(adding: [AccessibilityTrait]) {
        assertUnimplemented()
    }
    
    init(removing: AccessibilityTrait) {
        assertUnimplemented()
    }
    
    init(removing: [AccessibilityTrait]) {
        assertUnimplemented()
    }
    
    func isSet(_: AccessibilityTrait) -> Bool {
        assertUnimplemented()
    }
    
    subscript(trait: AccessibilityTrait) -> Bool? {
        get {
            assertUnimplemented()
        }
        set {
            assertUnimplemented()
        }
    }
}

protocol AccessibilityCombinable {
    mutating func merge(with other: Self) -> Bool
}

extension AccessibilityCombinable {
    func combined(with other: Self) -> Self {
        assertUnimplemented()
    }
}
