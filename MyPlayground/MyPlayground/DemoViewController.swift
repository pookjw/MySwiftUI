//
//  DemoViewController.swift
//  MyPlayground
//
//  Created by Jinwoo Kim on 11/21/25.
//

import UIKit
import Sample

final class DemoViewController : UICollectionViewController {
    private let cellRegistration = UICollectionView.CellRegistration<UICollectionViewListCell, DemoViewController.Item> { cell, indexPath, item in
        var contentConfiguration = cell.defaultContentConfiguration()
        contentConfiguration.text = item.title
        cell.contentConfiguration = contentConfiguration
        cell.accessories = [.disclosureIndicator()]
    }
    
    @ViewLoading private var activateSceneBarButtonItem: UIBarButtonItem
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        let configuration = UICollectionLayoutListConfiguration(appearance: .insetGrouped)
        let collectionViewLayout = UICollectionViewCompositionalLayout.list(using: configuration)
        super.init(collectionViewLayout: collectionViewLayout)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let activateSceneBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "ant.fill"),
            style: .plain,
            target: self,
            action: #selector(activateSceneBarButtonItem(_:))
        )
        self.activateSceneBarButtonItem = activateSceneBarButtonItem
        navigationItem.rightBarButtonItem = activateSceneBarButtonItem
        
//        let item = DemoViewController.Item.allCases.last!
        let item = DemoViewController.Item.imageView
        pushToItem(item)
        
//        Task {
//            try! await Task.sleep(for: .seconds(1))
//            navigationController?.popViewController(animated: true)
//        }
    }
    
    @objc private func activateSceneBarButtonItem(_ sender: UIBarButtonItem) {
        let session = UISceneSessionActivationRequest(
            role: .windowApplication,
            userActivity: nil,
            options: nil
        )
        
        UIApplication.shared.activateSceneSession(for: session) { error in
            fatalError("\(error)")
        }
    }
    
    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return Item.allCases.count
    }
    
    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        return collectionView.dequeueConfiguredReusableCell(using: cellRegistration, for: indexPath, item: Item.allCases.reversed()[indexPath.item])
    }
    
    override func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        pushToItem(DemoViewController.Item.allCases.reversed()[indexPath.item])
    }
    
    private func pushToItem(_ item: DemoViewController.Item) {
        let viewController = item.makeViewController()
        navigationController?.pushViewController(viewController, animated: true)
    }
}

extension DemoViewController {
    private enum Item : CaseIterable {
        case emptyView
        case anyEmptyView
        case colorsView
        case textView
        case imageView
        case circleView
        case cgColorView
        case uiColorView
        case switchingColorsView
        case anyViewSwitchingView
        case bodyView
        case equatableView
        case conditionalView
        case mutatingLayoutView
        case observableView
        case customLayoutView
        case tupleView
        case dynamicTupleView
        case mutatingTupleLayoutView
        case appearanceActionView
        case appearanceActionListView
        case stateView
        case observedObjectView
        case stateObjectView
        case bindingView
        case dynamicTypeSizeView
        case environmentView
        case environmentObjectView
        case preferenceView
        case observableEnvironmentView
        case appStorageView
        case bindableView
        case windowCounterView
        case rangeForEachView
        case arrayForEachView
        case taskModifierView
        case valueActionModifierView
        case geometryReaderView
        case geometryReader3DView
        case zOffsetView
        case vStackView
        case hStackView
        case zStackView
        case vStackLayoutView
        case hStackLayoutView
        case anyLayoutView
        case frameLayoutView
        case flexFrameLayoutView
        case flexFrameLayout3DView
        case minMax3DFrameView
        case offsetView
        case paddingView
        case backgroundModifierView
        case overlayModifierView
        case strokeView
        case borderView
        case withAnimationView
        case animationModifierView
        case transactionModifierView
        case groupView
        case opacityEffectView
        case hiddenModifierView
        case sheetView
        case presentationModeView
        case dismissActionView
        case environmentalModifierView
        case subviewsView
        case containerValueView
        case hostingViewController
        case viewRepresentable
        case viewControllerRepresentable
        case toggleRepView
        case colorSchemeTestView
        case staticIfView
        case testView
        case openURLActionView
        case openWindowActionView
        case openImmsersiveWindowView
        case sphereView
        case hvStackView
        case asyncRendererView
        case canvasView
        case timelineView
        case caLayerView
        case caHostingLayerView
        case uiHostingConfigurationView
        case shaderView
        case game2048View
        
        var title: String {
            switch self {
            case .emptyView:
                return _typeName(EmptyViewController.self, qualified: false)
            case .anyEmptyView:
                return _typeName(AnyEmptyViewController.self, qualified: false)
            case .colorsView:
                return _typeName(ColorsViewController.self, qualified: false)
            case .textView:
                return _typeName(TextViewController.self, qualified: false)
            case .imageView:
                return _typeName(ImageViewController.self, qualified: false)
            case .circleView:
                return _typeName(CircleViewController.self, qualified: false)
            case .cgColorView:
                return _typeName(CGColorViewController.self, qualified: false)
            case .uiColorView:
                return _typeName(UIColorViewController.self, qualified: false)
            case .switchingColorsView:
                return _typeName(SwitchingColorsViewController.self, qualified: false)
            case .anyViewSwitchingView:
                return _typeName(AnyViewSwitchingViewController.self, qualified: false)
            case .bodyView:
                return _typeName(BodyViewController.self, qualified: false)
            case .equatableView:
                return _typeName(EquatableViewController.self, qualified: false)
            case .conditionalView:
                return _typeName(ConditionalViewController.self, qualified: false)
            case .mutatingLayoutView:
                return _typeName(MutatingLayoutViewController.self, qualified: false)
            case .observableView:
                return _typeName(ObservableViewController.self, qualified: false)
            case .customLayoutView:
                return _typeName(CustomLayoutViewController.self, qualified: false)
            case .tupleView:
                return _typeName(TupleViewController.self, qualified: false)
            case .dynamicTupleView:
                return _typeName(DynamicTupleViewController.self, qualified: false)
            case .mutatingTupleLayoutView:
                return _typeName(MutatingTupleLayoutViewController.self, qualified: false)
            case .appearanceActionView:
                return _typeName(AppearanceActionViewController.self, qualified: false)
            case .appearanceActionListView:
                return _typeName(AppearanceActionViewListController.self, qualified: false)
            case .stateView:
                return _typeName(StateViewController.self, qualified: false)
            case .observedObjectView:
                return _typeName(ObservedObjectViewController.self, qualified: false)
            case .stateObjectView:
                return _typeName(StateObjectViewController.self, qualified: false)
            case .bindingView:
                return _typeName(BindingViewController.self, qualified: false)
            case .dynamicTypeSizeView:
                return _typeName(DynamicTypeSizeViewController.self, qualified: false)
            case .environmentView:
                return _typeName(EnvironmentViewController.self, qualified: false)
            case .environmentObjectView:
                return _typeName(EnvironmentObjectViewController.self, qualified: false)
            case .preferenceView:
                return _typeName(PreferenceViewController.self, qualified: false)
            case .observableEnvironmentView:
                return _typeName(ObservableEnvironmentViewController.self, qualified: false)
            case .appStorageView:
                return _typeName(AppStorageViewController.self, qualified: false)
            case .bindableView:
                return _typeName(BindableViewController.self, qualified: false)
            case .windowCounterView:
                return _typeName(WindowCounterViewController.self, qualified: false)
            case .rangeForEachView:
                return _typeName(RangeForEachViewController.self, qualified: false)
            case .arrayForEachView:
                return _typeName(ArrayForEachViewController.self, qualified: false)
            case .taskModifierView:
                return _typeName(TaskModifierViewController.self, qualified: false)
            case .valueActionModifierView:
                return _typeName(ValueActionModifierViewController.self, qualified: false)
            case .geometryReaderView:
                return _typeName(GeometryReaderViewController.self, qualified: false)
            case .geometryReader3DView:
                return _typeName(GeometryReader3DViewController.self, qualified: false)
            case .zOffsetView:
                return _typeName(ZOffsetViewController.self, qualified: false)
            case .vStackView:
                return _typeName(VStackViewController.self, qualified: false)
            case .hStackView:
                return _typeName(HStackViewController.self, qualified: false)
            case .zStackView:
                return _typeName(ZStackViewController.self, qualified: false)
            case .vStackLayoutView:
                return _typeName(VStackLayoutViewController.self, qualified: false)
            case .hStackLayoutView:
                return _typeName(HStackLayoutViewController.self, qualified: false)
            case .anyLayoutView:
                return _typeName(AnyLayoutViewController.self, qualified: false)
            case .frameLayoutView:
                return _typeName(FrameLayoutViewController.self, qualified: false)
            case .flexFrameLayoutView:
                return _typeName(FlexFrameLayoutViewController.self, qualified: false)
            case .flexFrameLayout3DView:
                return _typeName(FlexFrameLayout3DViewController.self, qualified: false)
            case .minMax3DFrameView:
                return _typeName(MinMax3DFrameViewController.self, qualified: false)
            case .offsetView:
                return _typeName(OffsetViewController.self, qualified: false)
            case .paddingView:
                return _typeName(PaddingViewController.self, qualified: false)
            case .backgroundModifierView:
                return _typeName(BackgroundModifierViewController.self, qualified: false)
            case .overlayModifierView:
                return _typeName(OverlayModifierViewController.self, qualified: false)
            case .strokeView:
                return _typeName(StrokeViewController.self, qualified: false)
            case .borderView:
                return _typeName(BorderViewController.self, qualified: false)
            case .withAnimationView:
                return _typeName(WithAnimationViewController.self, qualified: false)
            case .animationModifierView:
                return _typeName(AnimationModifierViewController.self, qualified: false)
            case .transactionModifierView:
                return _typeName(TransactionModifierViewController.self, qualified: false)
            case .groupView:
                return _typeName(GroupViewController.self, qualified: false)
            case .opacityEffectView:
                return _typeName(OpacityEffectViewController.self, qualified: false)
            case .hiddenModifierView:
                return _typeName(HiddenModifierViewController.self, qualified: false)
            case .sheetView:
                return _typeName(SheetViewController.self, qualified: false)
            case .presentationModeView:
                return _typeName(PresentationModeViewController.self, qualified: false)
            case .dismissActionView:
                return _typeName(DismissActionViewController.self, qualified: false)
            case .environmentalModifierView:
                return _typeName(EnvironmentalModifierViewController.self, qualified: false)
            case .subviewsView:
                return _typeName(SubviewsViewController.self, qualified: false)
            case .containerValueView:
                return _typeName(ContainerValueViewController.self, qualified: false)
            case .hostingViewController:
                return _typeName(HostingViewController.self, qualified: false)
            case .viewRepresentable:
                return _typeName(ViewRepViewController.self, qualified: false)
            case .viewControllerRepresentable:
                return _typeName(ViewControllerRepViewController.self, qualified: false)
            case .toggleRepView:
                return _typeName(SwitchRepViewController.self, qualified: false)
            case .colorSchemeTestView:
                return _typeName(ColorSchemeTestViewController.self, qualified: false)
            case .staticIfView:
                return _typeName(StaticIfViewController.self, qualified: false)
            case .testView:
                return _typeName(TestViewController.self, qualified: false)
            case .openURLActionView:
                return _typeName(OpenURLActionViewController.self, qualified: false)
            case .openWindowActionView:
                return _typeName(OpenWindowActionViewController.self, qualified: false)
            case .openImmsersiveWindowView:
                return _typeName(OpenImmsersiveWindowViewController.self, qualified: false)
            case .sphereView:
                return _typeName(SphereViewController.self, qualified: false)
            case .hvStackView:
                return _typeName(HVStackViewController.self, qualified: false)
            case .asyncRendererView:
                return _typeName(AsyncRendererViewController.self, qualified: false)
            case .canvasView:
                return _typeName(CanvasViewController.self, qualified: false)
            case .timelineView:
                return _typeName(TimelineViewController.self, qualified: false)
            case .caLayerView:
                return _typeName(CALayerViewController.self, qualified: false)
            case .caHostingLayerView:
                return _typeName(CAHostingLayerViewController.self, qualified: false)
            case .uiHostingConfigurationView:
                return _typeName(UIHostingConfigurationViewController.self, qualified: false)
            case .shaderView:
                return _typeName(ShaderViewController.self, qualified: false)
            case .game2048View:
                return _typeName(Game2048ViewController.self, qualified: false)
            }
        }
        
        func makeViewController() -> UIViewController {
            switch self {
            case .emptyView:
                return EmptyViewController()
            case .anyEmptyView:
                return AnyEmptyViewController()
            case .colorsView:
                return ColorsViewController()
            case .textView:
                return TextViewController()
            case .imageView:
                return ImageViewController()
            case .circleView:
                return CircleViewController()
            case .cgColorView:
                return CGColorViewController()
            case .uiColorView:
                return UIColorViewController()
            case .switchingColorsView:
                return SwitchingColorsViewController()
            case .anyViewSwitchingView:
                return AnyViewSwitchingViewController()
            case .bodyView:
                return BodyViewController()
            case .equatableView:
                return EquatableViewController()
            case .conditionalView:
                return ConditionalViewController()
            case .mutatingLayoutView:
                return MutatingLayoutViewController()
            case .observableView:
                return ObservableViewController()
            case .customLayoutView:
                return CustomLayoutViewController()
            case .tupleView:
                return TupleViewController()
            case .dynamicTupleView:
                return DynamicTupleViewController()
            case .mutatingTupleLayoutView:
                return MutatingTupleLayoutViewController()
            case .appearanceActionView:
                return AppearanceActionViewController()
            case .appearanceActionListView:
                return AppearanceActionViewListController()
            case .stateView:
                return StateViewController()
            case .observedObjectView:
                return ObservedObjectViewController()
            case .stateObjectView:
                return StateObjectViewController()
            case .bindingView:
                return BindingViewController()
            case .dynamicTypeSizeView:
                return DynamicTypeSizeViewController()
            case .environmentView:
                return EnvironmentViewController()
            case .environmentObjectView:
                return EnvironmentObjectViewController()
            case .preferenceView:
                return PreferenceViewController()
            case .observableEnvironmentView:
                return ObservableEnvironmentViewController()
            case .appStorageView:
                return AppStorageViewController()
            case .bindableView:
                return BindableViewController()
            case .windowCounterView:
                return WindowCounterViewController()
            case .rangeForEachView:
                return RangeForEachViewController()
            case .arrayForEachView:
                return ArrayForEachViewController()
            case .taskModifierView:
                return TaskModifierViewController()
            case .valueActionModifierView:
                return ValueActionModifierViewController()
            case .geometryReaderView:
                return GeometryReaderViewController()
            case .geometryReader3DView:
                return GeometryReader3DViewController()
            case .zOffsetView:
                return ZOffsetViewController()
            case .vStackView:
                return VStackViewController()
            case .hStackView:
                return HStackViewController()
            case .zStackView:
                return ZStackViewController()
            case .vStackLayoutView:
                return VStackLayoutViewController()
            case .hStackLayoutView:
                return HStackLayoutViewController()
            case .anyLayoutView:
                return AnyLayoutViewController()
            case .frameLayoutView:
                return FrameLayoutViewController()
            case .flexFrameLayoutView:
                return FlexFrameLayoutViewController()
            case .flexFrameLayout3DView:
                return FlexFrameLayout3DViewController()
            case .minMax3DFrameView:
                return MinMax3DFrameViewController()
            case .offsetView:
                return OffsetViewController()
            case .paddingView:
                return PaddingViewController()
            case .backgroundModifierView:
                return BackgroundModifierViewController()
            case .overlayModifierView:
                return OverlayModifierViewController()
            case .strokeView:
                return StrokeViewController()
            case .borderView:
                return BorderViewController()
            case .withAnimationView:
                return WithAnimationViewController()
            case .animationModifierView:
                return AnimationModifierViewController()
            case .transactionModifierView:
                return TransactionModifierViewController()
            case .groupView:
                return GroupViewController()
            case .opacityEffectView:
                return OpacityEffectViewController()
            case .hiddenModifierView:
                return HiddenModifierViewController()
            case .sheetView:
                return SheetViewController()
            case .presentationModeView:
                return PresentationModeViewController()
            case .dismissActionView:
                return DismissActionViewController()
            case .environmentalModifierView:
                return EnvironmentalModifierViewController()
            case .subviewsView:
                return SubviewsViewController()
            case .containerValueView:
                return ContainerValueViewController()
            case .hostingViewController:
                return HostingViewController()
            case .viewRepresentable:
                return ViewRepViewController()
            case .viewControllerRepresentable:
                return ViewControllerRepViewController()
            case .toggleRepView:
                return SwitchRepViewController()
            case .colorSchemeTestView:
                return ColorSchemeTestViewController()
            case .staticIfView:
                return StaticIfViewController()
            case .testView:
                return TestViewController()
            case .openURLActionView:
                return OpenURLActionViewController()
            case .openWindowActionView:
                return OpenWindowActionViewController()
            case .openImmsersiveWindowView:
                return OpenImmsersiveWindowViewController()
            case .sphereView:
                return SphereViewController()
            case .hvStackView:
                return HVStackViewController()
            case .asyncRendererView:
                return AsyncRendererViewController()
            case .canvasView:
                return CanvasViewController()
            case .timelineView:
                return TimelineViewController()
            case .caLayerView:
                return CALayerViewController()
            case .caHostingLayerView:
                return CAHostingLayerViewController()
            case .uiHostingConfigurationView:
                return UIHostingConfigurationViewController()
            case .shaderView:
                return ShaderViewController()
            case .game2048View:
                return Game2048ViewController()
            }
        }
    }
}
