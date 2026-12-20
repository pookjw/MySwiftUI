// 0E31079E853BF37F2F0477B683D77398
internal import UIKit
@_spi(Internal) internal import MySwiftUICore
internal import Foundation
internal import MRUIKit
private import _UIKitPrivate
private import _MySwiftUICoreShims
private import AttributeGraph
private import Combine

@MainActor
enum Toolbar {}

extension Toolbar {
    struct UpdateContext {
        private(set) var overrides = HostingControllerOverrides() // 0x0
        private(set) weak var navigationController: UINavigationController? = nil // 0x38
        private(set) weak var targetController: UIViewController? = nil // 0x40
        private(set) weak var sceneSession: UISceneSession? = nil // 0x48
        var horizontalSizeClass: UserInterfaceSizeClass? = .regular // 0x20 (offset field)
        var verticalSizeClass: UserInterfaceSizeClass? = .regular // 0x24 (offset field)
        var accessoryBarLocations: [Toolbar.BarLocation] = [] // 0x28 (offset field)
        
        @MainActor
        init<Content : View>(hostingController: UIHostingController<Content>) {
            // <+280>
            // hostingController -> x20
            self.overrides = hostingController.overrides
            self.navigationController = hostingController.navigationController
            self.targetController = hostingController
            
            if
                let window = hostingController.host.window,
                let windowScene = window.windowScene
            {
                self.sceneSession = windowScene.session
            } else {
                self.sceneSession = nil
            }
        }
    }
    
    enum BarLocation : Hashable, CaseIterable, CustomStringConvertible {
        static var allCases: [Toolbar.BarLocation] {
            // $s7SwiftUI7ToolbarO11BarLocationO8allCasesSayAEGvgZTf4d_n
            // 아마 Platform 마다 다른 것 같음
            var results: [Toolbar.BarLocation] = []
            
            results.append(
                contentsOf: [
                    .navigationBarTitle,
                    .navigationBarTrailing,
                    .navigationBarLeading
                ]
            )
            
            results.append(
                contentsOf: [
                    .navigationBarLargeTitle,
                    .navigationBarCenter,
                    .navigationBarAccessory,
                    .navigationBarSubtitle,
                    .navigationBarLargeSubtitle,
                    .navigationSplitViewLeading,
                    .navigationSplitViewTrailing,
                    .bottomBar,
                    .keyboardBar,
                    ._tabViewSidebarOverflowMenu,
                    ._tabViewSidebarBottomBar
                ]
            )
            
            results.append(.search)
            results.append(.bottomOrnament)
            
            return results
        }
        
        case navigationBarTitle // 0
        case navigationBarLargeTitle // 1
        case navigationBarCenter // 2
        case navigationBarTrailing // 3
        case navigationBarSubtitle // 4
        case navigationBarLargeSubtitle // 5
        case navigationBarLeading // 6
        case navigationBarPalette // 7
        case navigationBarAccessory // 8
        case navigationSplitViewLeading // 9
        case navigationSplitViewTrailing // 10
        case tabBarLeading // 11
        case tabBarTrailing // 12
        case _tabViewSidebarOverflowMenu // 13
        case _tabViewSidebarBottomBar // 14
        case search // 15
        case bottomBar // 16
        case keyboardBar // 17
        case toolbar // 18
        case touchBar // 19
        case accessoryBar(AnyHashable)
        case bottomOrnament // 20
        
        var description: String {
            assertUnimplemented()
        }
    }
    
    struct Updates {
        var locations: Set<Toolbar.BarLocation>
        var flag1: Bool
        var flag2: Bool
        var navigationAdaptorChanged: Bool = false
        var navigationProperties: Toolbar.Updates.NavigationProperties
    }
    
    @MainActor
    struct PlatformVended {
        var platformDelegate: ToolbarPlatformDelegate? = nil // 0x0
        private(set) var uiNavigationItem: UINavigationItem = UINavigationItem() // 0x8
        var uiToolbarItems: [UIBarButtonItem] = [] // 0x10
        var uiToolbar: UIKitToolbar? = nil // 0x18
        var uiSearchController: SwiftUISearchController? = nil // 0x20
        private(set) lazy var uiSafeAreaTransitionState = ToolbarSafeAreaTransitionState() // 0x28
        var uiTabViewSidebarOverflowItems: [UIKitBarButtonItem] = [] // 0x30
        var uiTabViewSidebarBottomBarItem: ToolbarStorage.Item? = nil // 0x2c (offset field)
        var uiInputAccessoryGenerator: InputAccessoryGenerator? // 0x30 (offset field)
        private(set) var uiSplitControllerNavigationItem: UINavigationItem = UINavigationItem() // 0x34 (offset field)
        var ornamentItems: [ToolbarStorage.Item] = [] // 0x38 (offset field)
        var bottomOrnament: ToolbarOrnament? = nil // 0x3c (offset field)
        
        init() {}
    }
    
    struct BarContext {
        var isCustomizable: Bool // 0x0
        var hidesSystemItems: Bool // 0x1
        var hasSystemItems: Bool // 0x2
        var shouldOverrideDefaultPlacement: Bool // 0x3
        var horizontalSizeClass: UserInterfaceSizeClass? // 0x4
        var verticalSizeClass: UserInterfaceSizeClass? // 0x5
        var automaticShouldPreferOrnament: Bool // 0x6
    }
    
    struct LocationStorage {
        private(set) var entryIDs: [String]
        private(set) var entries: [String: ToolbarStorage.Entry]
        private(set) var vendedItems: [String: Toolbar.VendedItem]
    }
    
    enum VendedItem {
        case spacer(UIBarButtonItem)
        case barItem(UIKitBarButtonItem)
        case barItemGroup(UIKitBarButtonItemGroup)
        case hostView(UIKitBarItemHost<BarItemView>)
        case paletteView(UIKitBarPaletteHost)
    }
}

extension Toolbar.Updates {
    struct NavigationProperties : OptionSet {
        static var unknown0: Toolbar.Updates.NavigationProperties {
            return Toolbar.Updates.NavigationProperties(rawValue: 1 << 0)
        }
        
        static var unknown1: Toolbar.Updates.NavigationProperties {
            return Toolbar.Updates.NavigationProperties(rawValue: 1 << 1)
        }
        
        static var unknown2: Toolbar.Updates.NavigationProperties {
            return Toolbar.Updates.NavigationProperties(rawValue: 1 << 2)
        }
        
        let rawValue: UInt8
    }
}

extension EnvironmentValues {
    var toolbarUpdateContext: Toolbar.UpdateContext? {
        get {
            return self[ToolbarUpdateContextKey.self]
        }
        set {
            self[ToolbarUpdateContextKey.self] = newValue
        }
    }
}

fileprivate struct ToolbarUpdateContextKey : EnvironmentKey {
    nonisolated(unsafe) static let defaultValue: Toolbar.UpdateContext? = nil
}

@MainActor
class ToolbarPlatformDelegate : NSObject, UINavigationItemRenameDelegate {
    weak var provider: ToolbarBridgeProvider?
    
    override init() {
        assertUnimplemented()
    }
    
    // TODO
    
    func navigationItemShouldBeginRenaming(_ navigationItem: UINavigationItem) -> Bool {
        assertUnimplemented()
    }
    
    func navigationItem(_ navigationItem: UINavigationItem, willBeginRenamingWith suggestedText: String, selectedRange: Range<String.Index>) -> (String, Range<String.Index>) {
        assertUnimplemented()
    }
    
    func navigationItem(_ navigationItem: UINavigationItem, shouldEndRenamingWith title: String) -> Bool {
        assertUnimplemented()
    }
    
    func navigationItem(_ navigationItem: UINavigationItem, didEndRenamingWith title: String) {
        assertUnimplemented()
    }
}

protocol ToolbarBridgeProvider : AnyObject {
    var toolbarBridge: ToolbarBridge<UIKitToolbarStrategy> { get }
}

class UIKitToolbar : UIToolbar {
    // TODO
    
    override class func _isFromMySwiftUI() -> Bool {
        assertUnimplemented()
    }
    
    convenience init() {
        assertUnimplemented()
    }
    
    override init(frame: CGRect) {
        assertUnimplemented()
    }
    
    required init?(coder: NSCoder) {
        assertUnimplemented()
    }
}

class SwiftUISearchController : UISearchController {
    // TODO
    
    override class func _isFromMySwiftUI() -> Bool {
        assertUnimplemented()
    }
    
    convenience init() {
        assertUnimplemented()
    }
    
    override init(searchResultsController: UIViewController?) {
        assertUnimplemented()
    }
    
    required init?(coder: NSCoder) {
        assertUnimplemented()
    }
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        assertUnimplemented()
    }
    
    override func _canShowWhileLocked() -> Bool {
        assertUnimplemented()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        assertUnimplemented()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        assertUnimplemented()
    }
    
    override func viewDidLayoutSubviews() {
        assertUnimplemented()
    }
    
    override func viewIsAppearing(_ animated: Bool) {
        assertUnimplemented()
    }
}

struct ToolbarStorage {
    private(set) var identifier: String? // 0x8
    private(set) var selection: Binding<Int>? // 0x18
    private(set) var isAnimated: Bool // 0x28
    private(set) var entries: [ToolbarStorage.Entry] // 0x30
    private(set) var shouldPlaceDefaultNavigationItems: Bool // 0x38
    private(set) var requestedRemovedDefaultItems: Set<ToolbarDefaultItemKind.Kind> // 0x40
    
    var placements: Set<ToolbarItemPlacement.Role> {
        guard !entries.isEmpty else {
            return Set([])
        }
        
        assertUnimplemented()
    }
    
    func removeRequestedDefaultItems() {
        for _ in requestedRemovedDefaultItems {
            // noop
        }
    }
    
    var toolbarEntries: [ToolbarStorage.Entry] {
        guard !entries.isEmpty else {
            return []
        }
        
        // <+360>
        assertUnimplemented()
    }
}

extension ToolbarStorage {
    struct Item {
        // TODO
    }
    
    struct SearchItem {
//        @Binding var state: SearchFieldState
//        var platformTokens: PlatformItemList?
//        var platformScopes: PlatformItemCollection?
//        var platformSuggestions: PlatformItemCollection?
//        var prompt: Text
        private(set) var environment: EnvironmentValues // 0x24 (offset field)
//        var suggestions: BoundInputsView?
//        var customScopeBar: BoundInputsView?
//        var customScopeBarVisibility: Visibility
//        var customAccessory: BoundInputsView?
        private(set) var allowsGlobalSearch: Bool
    }
    
    struct NavigationProperties {
        private var documentProperties: ToolbarStorage.NavigationProperties.DocumentProperties?
        private(set) var platformActions: ToolbarStorage.NavigationProperties.Actions?
        private weak var renameDelegate: UINavigationItemRenameDelegate?
        private var backAction: UIAction?
        private var platformTitle: PlatformItemList.Item?
        
        // TODO
    }
    
    struct Entry {
        private(set) var kind: ToolbarStorage.Entry.Kind
        private(set) var edge: HorizontalEdge?
        
        var id: ToolbarStorage.Entry.ID {
            assertUnimplemented()
        }
    }
    
    struct GroupItem {
        // TODO
    }
    
    struct SpacerItem {
        // TODO
    }
}

extension ToolbarStorage.NavigationProperties {
    enum Actions {
        case actions(PlatformItemCollection)
        case commands
    }
    
    enum DocumentProperties {
        case provider(AnyNavigationDocumentBox?)
        case kit(UIDocumentProperties?)
    }
}

extension ToolbarStorage.GroupItem {
    enum GroupSubItem {
        // TODO
    }
}

extension ToolbarStorage.Entry {
    enum Kind {
        case item(ToolbarStorage.Item)
        case group(ToolbarStorage.GroupItem)
        case spacer(ToolbarStorage.SpacerItem)
        case search
        case document
    }
    
    struct ID : Hashable, CustomStringConvertible {
        private(set) var base: AnyHashable
        private(set) var placement: ToolbarItemPlacement.Role?
        
        var description: String {
            assertUnimplemented()
        }
    }
}

struct ToolbarDefaultItemKind {
    // TODO
}

extension ToolbarDefaultItemKind {
    enum Kind {
        case sidebarToggle
        case title
        case navigationBackButton
        case search
        case inspectorToggle
    }
}

class ToolbarOrnament : MRUIPlatterOrnament {
    // TODO
}

struct NavigationTitleKey : HostPreferenceKey {
    static func reduce(value: inout NavigationTitleStorage?, nextValue: () -> NavigationTitleStorage?) {
        assertUnimplemented()
    }
    
    static var _isReadableByHost: Bool {
        assertUnimplemented()
    }
    
    static var _includesRemovedValues: Bool {
        assertUnimplemented()
    }
}

struct NavigationSubtitleKey : HostPreferenceKey {
    static func reduce(value: inout NavigationTitleStorage?, nextValue: () -> NavigationTitleStorage?) {
        assertUnimplemented()
    }
    
    static var _isReadableByHost: Bool {
        assertUnimplemented()
    }
    
    static var _includesRemovedValues: Bool {
        assertUnimplemented()
    }
}

struct NavigationBarBackButtonHiddenKey : HostPreferenceKey {
    static var defaultValue: Bool {
        return false
    }
    
    static func reduce(value: inout Bool, nextValue: () -> Bool) {
        assertUnimplemented()
    }
    
    static var _isReadableByHost: Bool {
        assertUnimplemented()
    }
    
    static var _includesRemovedValues: Bool {
        assertUnimplemented()
    }
}

struct UINavigationItemAdaptorStorage {
    private(set) var adaptors: [UINavigationItemAdaptorStorage.Adaptor] = []
    // TODO
}

extension UINavigationItemAdaptorStorage {
    struct Adaptor {
        private(set) var base: any UINavigationItemAdaptor
        private var seed: UInt32
    }
}

protocol UINavigationItemAdaptor {
    var options: UINavigationItemAdaptorOptions { get }
    func updateUINavigationItem(_ navigationItem: UINavigationItem, context: UINavigationItemAdaptorContext)
    func viewControllerWillAppear(_ viewController: UIViewController, child: UIViewController) -> Bool
    func viewControllerWillDisappear(_ viewController: UIViewController, child: UIViewController) -> Bool
}

extension UINavigationItemAdaptor {
    var options: UINavigationItemAdaptorOptions {
        assertUnimplemented()
    }
    
    func viewControllerWillAppear(_ viewController: UIViewController, child: UIViewController) -> Bool {
        assertUnimplemented()
    }
    
    func viewControllerWillDisappear(_ viewController: UIViewController, child: UIViewController) -> Bool {
        assertUnimplemented()
    }
}

struct UINavigationItemAdaptorOptions : OptionSet {
    let rawValue: Int
    
    init(rawValue: Int) {
        self.rawValue = rawValue
    }
    
    static var propagatesChildViewControllers: UINavigationItemAdaptorOptions {
        return UINavigationItemAdaptorOptions(rawValue: 1 << 0)
    }
    
    static var disableUpdates: UINavigationItemAdaptorOptions {
        return UINavigationItemAdaptorOptions(rawValue: 1 << 1)
    }
}

struct UINavigationItemAdaptorContext {
    // TODO
}

struct ToolbarPlacementEnvironment {
    @Attribute private var placement: ToolbarItemPlacement
    @Attribute private var signal: Void
    private var inputs: _GraphInputs
    private let primarySubscriber: AttributeInvalidatingSubscriber<ObservableObjectPublisher>
    private let primaryLifetime: SubscriptionLifetime<ObservableObjectPublisher>
}

extension EnvironmentValues {
    @inline(always)
    var toolbarForegroundStyle: [ToolbarPlacement.Role: AnyShapeStyle] {
        get {
            return self[EnvironmentValues.ToolbarForegroundStyleKey.self]
        }
        set {
            self[EnvironmentValues.ToolbarForegroundStyleKey.self] = newValue
        }
    }
    
    fileprivate struct ToolbarForegroundStyleKey : EnvironmentKey {
        @safe nonisolated(unsafe) static let defaultValue: [ToolbarPlacement.Role: AnyShapeStyle] = [:]
    }
}
