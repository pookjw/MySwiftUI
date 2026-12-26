// 8BBC66CBE42B8A65F8A2F3799C81A349
private import CoreGraphics
internal import _MySwiftUICoreShims
private import os.log
private import _QuartzCorePrivate

extension DisplayList.ViewUpdater {
    @_spi(Internal) public struct Platform : Equatable, CustomStringConvertible, Sendable {
        static let caLayer = DisplayList.ViewUpdater.Platform(definition: CALayerPlatformViewDefinition.self)
        
        fileprivate private(set) var encoding: DisplayList.ViewUpdater.Platform.Encoding
        
        init(definition: PlatformViewDefinition.Type) {
            self.encoding = DisplayList.ViewUpdater.Platform.Encoding(definition: definition)
        }
        
        // 원래 없음
        @inline(always)
        func makeDrawingView(options: PlatformDrawableOptions) -> AnyObject {
            return encoding.definition.makeDrawingView(options: options)
        }
        
        @inline(always)
        func addDrawingView(_ drawingView: AnyObject, to rootView: AnyObject) {
            let system = encoding.viewSystem
            CoreViewAddSubview(system, rootView, system, drawingView, 0)
        }
        
        @inline(always)
        func viewLayer(_ view: AnyObject) -> CALayer {
            return CoreViewLayer(encoding.viewSystem, view)
        }
        
        func setFilters(_ filters: [GraphicsFilter], of view: AnyObject) {
            CoreViewSetFilters(encoding.viewSystem, view, filters.caFilters)
        }
        
        @inline(always)
        func setShadow(_ style: ResolvedShadowStyle?, layer: CALayer) {
            var system = encoding.viewSystem
            
            let view = withUnsafeMutablePointer(to: &system) { pointer in
                return unsafe CoreViewLayerView(encoding.viewSystem, layer, pointer)
            }
            
            if let style {
                CoreViewSetShadow(system, view, style.color.cgColor, style.radius, style.offset)
            } else {
                CoreViewSetShadow(system, view, nil, 0, .zero)
            }
        }
        
        func updateAffineTransform3DAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            oldTransform: AffineTransform3D,
            oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            newTransform: AffineTransform3D,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> Bool {
            assertUnimplemented()
        }
        
        func updatePlatformState(
            _ platformViewInfo: inout DisplayList.ViewUpdater.PlatformViewInfo,
            item: DisplayList.Item,
            size: CGSize,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.PlatformState>
        ) {
            /*
             state = x19
             platformViewInfo = x22
             */
            // w23
            let identity = item.identity
            // x24
            let platformState = unsafe platformViewInfo.state
            // w8
            let flags = unsafe platformState.pointee.flags
            
            if
                !flags.contains(.unknown2),
                unsafe platformViewInfo.seeds.pointee.zPosition != DisplayList.Seed(state.pointee.versions.zPosition)
            {
                // <+112>
                unsafe self.setZPosition(state.pointee.zPosition, of: platformViewInfo.view, identity: identity)
                // <+140>
                unsafe platformViewInfo.seeds.pointee.zPosition = unsafe DisplayList.Seed(state.pointee.versions.zPosition)
            }
            
            // <+172>
            if unsafe platformViewInfo.seeds.pointee.separatedState != DisplayList.Seed(state.pointee.versions.separatedState) {
                // <+224>
                // sp + 0x18
                let parameters = unsafe CoreGlue2.SetSeparatedStateParameters(
                    state: state.pointee.separatedState,
                    view: platformViewInfo.view,
                    identity: identity,
                    reason: .separatedState,
                    platform: self
                )
                CoreGlue2.shared.setSeparatedState(parameters)
                unsafe platformViewInfo.seeds.pointee.separatedState = unsafe DisplayList.Seed(state.pointee.versions.separatedState)
            }
            
            // <+396>
            if unsafe platformViewInfo.seeds.pointee.separatedOptions != DisplayList.Seed(state.pointee.versions.separatedOptions) {
                // <+444>
                // x21
                let separatedOptionKeys = unsafe platformState.pointee.platformState.separatedOptionKeys
                unsafe self.updateSeparatedOptions(fromKeys: separatedOptionKeys, to: state.pointee.separatedOptions, for: platformViewInfo.view)
                
                unsafe platformState.pointee.platformState.separatedOptionKeys = unsafe state.pointee.separatedOptions.storage.map { (_, _) -> (any AnySeparatedOptionKey.Type) in
                    // $sSlsE3mapySayqd__Gqd__7ElementQzqd_0_YKXEqd_0_YKs5ErrorRd_0_r0_lF7SwiftUI21SeparatedOptionValuesV_AF03AnyfG3Key_pXps5NeverOTB503$s7d128UI11DisplayListV11ViewUpdaterC8PlatformV06updateG5State_4item4size5stateyAE0gE4InfoVz_AC4ItemVSo6CGSizeVSPyAE5ModelO0gI0VGtFAA21ifgJ74_pXpAA0qrS0_pcfu_33_29d95f9531728096fd6b966fd8998e4bAaX_pAaW_pXpTf3nnnpk_nTf1cn_n
                    assertUnimplemented()
                }
                
                unsafe platformViewInfo.seeds.pointee.separatedOptions = unsafe DisplayList.Seed(state.pointee.versions.separatedOptions)
            }
            
            // <+588>
            if unsafe platformViewInfo.seeds.pointee.remoteEffects != DisplayList.Seed(state.pointee.versions.remoteEffects) {
                // <+636>
                // x20, x21, x23
                let remoteEffects = unsafe state.pointee.remoteEffects
                self.updateRemoteEffects(of: &platformViewInfo, to: remoteEffects.values)
                unsafe platformViewInfo.seeds.pointee.remoteEffects = unsafe DisplayList.Seed(state.pointee.versions.remoteEffects)
            }
            
            // <+772>
            switch platformViewInfo.kind {
            case .image, .shape, .drawing:
                // <+804>
                if unsafe platformViewInfo.seeds.pointee.renderingTechnique != DisplayList.Seed(state.pointee.versions.renderingTechnique) {
                    // <+852>
                    unsafe CoreViewSetUsesPerspectiveCorrectRendering(
                        system,
                        platformViewInfo.view,
                        state.pointee.renderingTechnique == .perspectiveCorrect
                    )
                    unsafe platformViewInfo.seeds.pointee.renderingTechnique = unsafe DisplayList.Seed(state.pointee.versions.renderingTechnique)
                }
                
                // <+900>
            default:
                // <+900>
                break
            }
            
            // <+900>
            // x20
            let projectiveShadowVersion = unsafe max(state.pointee.versions.hierarchicalProjectiveShadow, state.pointee.versions.currentProjectiveShadow)
            if unsafe platformViewInfo.seeds.pointee.projectiveShadow != DisplayList.Seed(projectiveShadowVersion) {
                // <+956>
                let visibility: _UIPlatterGroundingShadowVisibility
                // TODO: enum
                if unsafe state.pointee.currentProjectiveShadow != nil {
                    visibility = .visible
                } else if unsafe state.pointee.hierarchicalProjectiveShadow != nil {
                    visibility = .visible
                } else {
                    visibility = .automatic
                }
                
                CoreViewSetPreferredGroundingShadowVisibility(system, platformViewInfo.view, visibility)
                unsafe platformViewInfo.seeds.pointee.projectiveShadow = DisplayList.Seed(projectiveShadowVersion)
            }
            
            // <+1036>
            if unsafe platformViewInfo.seeds.pointee.hitTestsAsOpaque != DisplayList.Seed(state.pointee.versions.hitTestsAsOpaque) {
                // <+1084>
                let hitTestsAsOpaque = unsafe state.pointee.hitTestsAsOpaque
                // x21
                let layer = viewLayer(platformViewInfo.view)
                layer.hitTestsAsOpaque = hitTestsAsOpaque
                unsafe platformViewInfo.seeds.pointee.hitTestsAsOpaque = unsafe DisplayList.Seed(state.pointee.versions.hitTestsAsOpaque)
            }
            
            // <+1164>
            if unsafe platformViewInfo.seeds.pointee.serverResponderID != DisplayList.Seed(state.pointee.versions.serverResponderID) {
                // <+1212>
                unsafe CoreViewSetSwiftUIServerResponderID(system, platformViewInfo.view, UInt(state.pointee.serverResponderID ?? 0))
                unsafe platformViewInfo.seeds.pointee.serverResponderID = unsafe DisplayList.Seed(state.pointee.versions.serverResponderID)
            }
            
            // <+1272>
        }
        
        func updateDrawingView(
            _ drawingView: inout AnyObject,
            options: RasterizationOptions,
            contentsScale: CGFloat
        ) -> any PlatformDrawable {
            /*
             drawingView -> x0 -> x19
             options -> x1
             contentsScale -> d0 -> d8
             */
            var d8 = contentsScale
            
            var drawable: any PlatformDrawable
            if let casted = drawingView as? PlatformDrawable {
                drawable = casted
            } else {
                drawable = self.encoding.definition.makeDrawingView(options: PlatformDrawableOptions(base: options))
            }
            
            let newOptions = drawable.options.base
            
            if options == newOptions {
                // <+396>
            } else if newOptions.flags.symmetricDifference(options.flags).contains(.isAccelerated) {
                // <+336>
                drawable = self.encoding.definition.makeDrawingView(options: PlatformDrawableOptions(base: options))
                // <+396>
            } else {
                // <+288>
                drawable.options = PlatformDrawableOptions(base: options)
                // <+396>
            }
            
            // <+396>
            var d0: CGFloat = 3
            d0 = (d8 <= d0) ? d0 : d8
            d8 = options.flags.contains(.highRes) ? d0 : d8
            
            drawable.setContentsScale(d8)
            drawingView = drawable
            
            return drawable
        }
        
        fileprivate func updateState(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            item: DisplayList.Item,
            size: CGSize,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) {
            /*
             state = x21
             size = d9/d8
             item = x1
             viewInfo = x22
             */
            let x26 = item.version
            // x28
            let encoding = encoding
            
            if unsafe viewInfo.seeds.opacity != DisplayList.Seed(state.pointee.versions.opacity) {
                // <+184>
                unsafe CoreViewSetOpacity(encoding.viewSystem, viewInfo.view, CGFloat(state.pointee.opacity))
                viewInfo.seeds.opacity = unsafe DisplayList.Seed(state.pointee.versions.opacity)
            }
            
            // <+132>
            if unsafe viewInfo.seeds.blend != DisplayList.Seed(state.pointee.versions.blend) {
                // <+252>
                let filter: Any?
                switch unsafe state.pointee.blend {
                case .blendMode(let blendMode):
                    // <+296>
                    filter = unsafe _RBBlendModeGetCompositingFilter(
                        CGBlendMode(rawValue: blendMode.rawValue).unsafelyUnwrapped,
                        state.pointee.compositingGroup
                    )
                case .caFilter(let _filter):
                    // <+268>
                    filter = _filter
                }
                
                CoreViewSetCompositingFilter(encoding.viewSystem, viewInfo.view, filter)
                viewInfo.seeds.blend = unsafe DisplayList.Seed(state.pointee.versions.blend)
            }
            
            // <+588>
            if unsafe viewInfo.seeds.filters != DisplayList.Seed(state.pointee.versions.filters) {
                // <+684>
                var filters = unsafe state.pointee.filters
                
                if case .drawing = viewInfo.state.kind {
                    var contentsMultiplyColor: CGColor? = nil
                    
                    if
                        let filter = filters.last,
                        case .colorMultiply(let resolvedColor) = filter,
                        let drawable = type(of: viewInfo.view) as? PlatformDrawable.Type,
                        drawable.allowsContentsMultiplyColor
                    {
                        filters.removeLast()
                        contentsMultiplyColor = resolvedColor.cgColor
                    }
                    
                    viewInfo.layer.contentsMultiplyColor = contentsMultiplyColor
                    // <+1052>
                } else {
                    // <+1012>
                    // <+1052>
                }
                
                // <+1052>
                self.setFilters(filters, of: viewInfo.view)
                viewInfo.seeds.filters = unsafe DisplayList.Seed(state.pointee.versions.filters)
            }
            
            // <+632>
            // w3
            let clipRectChanged: Bool
            if unsafe (viewInfo.seeds.clips != DisplayList.Seed(state.pointee.versions.clips)) || (viewInfo.seeds.transform != DisplayList.Seed(state.pointee.versions.transform)) {
                // <+1184>
                let w23 = viewInfo.state.flags
                unsafe self.updateClipShapes(&viewInfo, state: state)
                viewInfo.seeds.clips = unsafe DisplayList.Seed(state.pointee.versions.clips)
                
                if w23.contains(.unknown3) {
                    clipRectChanged = true
                } else {
                    clipRectChanged = viewInfo.state.flags.contains(.unknown3)
                }
            } else {
                // <+1168>
                clipRectChanged = false
            }
            
            // <+1260>
            // sp + 0x90
            var item_2 = item
            // <+1324>
            var to1468: Bool
            if unsafe self.updateGeometry(&viewInfo, item: item_2, size: size, state: state, clipRectChanged: clipRectChanged) {
                // <+1468>
                to1468 = true
            } else {
                // w9/w8
                let shadowSeed = viewInfo.seeds.shadow
                // x8
                let stateShadowVersion = unsafe state.pointee.versions.shadow
                
                if stateShadowVersion.value == 0 {
                    // <+1372>
                    if shadowSeed.value != 0 {
                        // <+1468>
                        to1468 = true
                    } else {
                        // <+1380>
                        to1468 = false
                    }
                } else {
                    // w8
                    let stateShadowSeed = DisplayList.Seed(stateShadowVersion)
                    if shadowSeed == stateShadowSeed {
                        // <+1380>
                        to1468 = false
                    } else {
                        // <+1468>
                        to1468 = true
                    }
                }
            }
            
            if !to1468 {
                // <+1380>
                // w9/w8
                let itemSeed = viewInfo.seeds.item
                if x26.value == 0 && itemSeed.value == 0 {
                    // <+1416>
                } else {
                    // <+1384>
                    let w8 = DisplayList.Seed(x26)
                    to1468 = itemSeed != w8 // <+1468> or <+1416>
                }   
            }
            
            if to1468 {
                // <+1468>
                // sp + 0x90
                item_2 = item
                unsafe self.updateShadow(&viewInfo, state: state, item: item_2)
                viewInfo.seeds.shadow = unsafe DisplayList.Seed(state.pointee.versions.shadow)
            }
            
            // <+1416>
            if unsafe viewInfo.seeds.properties != DisplayList.Seed(state.pointee.versions.properties) {
                // <+1572>
                unsafe self.updateProperties(&viewInfo, state: state)
                viewInfo.seeds.properties = unsafe DisplayList.Seed(state.pointee.versions.properties)
            }
            
            // <+1624>
            switch viewInfo.state.kind {
            case .image,
                    .drawing,
                    .platformView,
                    .platformGroup,
                    .platformLayer:
                // <+1660>
                break
            case .inherited,
                    .color,
                    .shape,
                    .sdfLayer,
                    .sdfEffect,
                    .shadow,
                    .backdrop,
                    .chameleonColor,
                    .compositing,
                    .geometry,
                    .projection,
                    .affine3D,
                    .mask,
                    .platformEffect:
                // <+1788>
                viewInfo.layer.contentsScale = unsafe state.pointee.globals.pointee.environment.contentsScale
            }
            
            // <+1660>
            let kind = viewInfo.state.kind
            let view = viewInfo.view
            let platformState = unsafe UnsafeRawPointer(state)
                .advanced(by: MemoryLayout<DisplayList.ViewUpdater.Model.State>.offset(of: \.platformState)!)
                .assumingMemoryBound(to: DisplayList.ViewUpdater.Model.PlatformState.self)
            
            withUnsafeMutablePointer(to: &viewInfo.state) { viewState in
                withUnsafeMutablePointer(to: &viewInfo.seeds.platformSeeds) { seeds in
                    var platformViewInfo = unsafe DisplayList.ViewUpdater.PlatformViewInfo(
                        view: view,
                        kind: kind,
                        state: viewState,
                        seeds: seeds
                    )
                    
                    unsafe self.updatePlatformState(&platformViewInfo, item: item_2, size: size, state: platformState)
                }
            }
        }
        
        fileprivate func updateStateAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            oldItem: DisplayList.Item,
            oldSize: CGSize,
            oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            newItem: DisplayList.Item,
            newSize: CGSize,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> Bool {
            /*
             layer -> x0 -> x22
             oldItem -> x1
             oldSize -> d0/d1
             oldState -> x2 -> x21
             newItem -> x3
             newSize -> d2/d3
             newState -> x4 -> x19
             */
            var d10 = oldSize.height
            var d11 = oldSize.width
            // x24 -> sp + 0x750
            // sp + 0x8d0
            let copy_1 = oldItem
            // sp + 0x920
            let copy_2 = newItem
            
            guard unsafe oldState.pointee.properties == newState.pointee.properties else {
                // <+2016>
                return false
            }
            
            var d8 = newSize.height
            var d9 = newSize.width
            
            let s1 = unsafe oldState.pointee.opacity
            let s0 = unsafe newState.pointee.opacity
            if s0 == s1 {
                // <+188>
            } else {
                // <+180>
                layer.setValue(s0, for: DisplayList.ViewUpdater.Opacity.self)
            }
            
            // <+188>
            if unsafe oldState.pointee.versions.blend != newState.pointee.versions.blend {
                // <+2016>
                return false
            }
            
            // <+204>
            if unsafe oldState.pointee.versions.filters != newState.pointee.versions.filters {
                // <+224>
                var oldFilters = unsafe oldState.pointee.filters
                var newFilters = unsafe newState.pointee.filters
                if case .drawing = layer.kind {
                    // <+248>
                    let oldFilter: Color.ResolvedHDR?
                    let newFilter: Color.ResolvedHDR?
                    
                    if
                        let filter = oldFilters.last,
                        case .colorMultiply(let resolved) = filter
                    {
                        // <+324>
                        if
                            let delegate = layer.layer.delegate,
                            let casted = type(of: delegate) as? (any PlatformDrawable.Type),
                            casted.allowsContentsMultiplyColor
                        {
                            // <+452>
                            oldFilters.removeLast()
                            
                            oldFilter = resolved
                        } else {
                            // <+672>
                            oldFilter = nil
                        }
                    } else {
                        // <+616>
                        oldFilter = nil
                    }
                    
                    if
                        let filter = newFilters.last,
                        case .colorMultiply(let resolved) = filter
                    {
                        // <+776>
                        if
                            let delegate = layer.layer.delegate,
                            let casted = type(of: delegate) as? (any PlatformDrawable.Type),
                            casted.allowsContentsMultiplyColor
                        {
                            // <+880>
                            newFilters.removeLast()
                            
                            newFilter = resolved
                        } else {
                            // <+1012>
                            newFilter = nil
                        }
                    } else {
                        newFilter = nil
                    }
                    
                    // <+1024>
                    if (oldFilter != nil) || (newFilter != nil) {
                        //<+1040>
                        layer.update(DisplayList.ViewUpdater.ContentsMultiplyColor.self, from: oldFilter, to: newFilter)
                        // <+1076>
                    }
                    
                    // <+1076>
                    let result = unsafe GraphicsFilter.updateAsync(
                        layer: &layer,
                        oldFilters: oldState.pointee.filters,
                        newFilters: newState.pointee.filters
                    )
                    
                    guard result else {
                        // <+2016>
                        return false
                    }
                    
                    // <+1160>
                } else {
                    // <+588>
                    // <+1076>
                    let result = unsafe GraphicsFilter.updateAsync(
                        layer: &layer,
                        oldFilters: oldState.pointee.filters,
                        newFilters: newState.pointee.filters
                    )
                    
                    if result {
                        // <+1160>
                    } else {
                        // <+2016>
                        return false
                    }
                }
            }
            
            // <+1160>
            if
                unsafe (oldState.pointee.versions.clips != newState.pointee.versions.clips) ||
                    (unsafe oldState.pointee.versions.transform != newState.pointee.versions.transform)
            {
                // <+1196>
                let result = unsafe self.updateClipShapesAsync(
                    layer: &layer,
                    oldState: oldState,
                    newState: newState
                )
                
                if result {
                    // <+1224>
                } else {
                    // <+2016>
                    return false
                }
            }
            
            // <+1224>
            var d15 = unsafe oldState.pointee.transform.tx
            var d13 = unsafe oldState.pointee.transform.ty
            var d14 = unsafe newState.pointee.transform.tx
            var d12 = unsafe newState.pointee.transform.ty
            var d4: CGFloat = 0
            let d5: CGFloat
            // w25
            let flags = layer.flags
            // sp + 0x28
            var sp0x28 = d15
            // sp + 0x30
            var sp0x30 = d14
            
            if flags.contains(.unknown3) {
                // <+1248>
                // sp + 0x600
                let _ = unsafe oldState.pointee
                // sp + 0x470
                let copy_4 = unsafe oldState.pointee
                // sp + 0x5c8
                let clipRect_1 = unsafe copy_4.clipRect()
                
                if let clipRect_1 {
                    // <+1344>
                    d14 = clipRect_1.rect.size.height
                    d15 = clipRect_1.rect.size.width
                    var d1 = clipRect_1.rect.origin.y
                    var d0 = clipRect_1.rect.origin.x
                    // sp + 0x18
                    let sp0x18 = d0
                    // sp + 0x20
                    let sp0x20 = d1
                    
                    // sp + 0x320
                    let copy_5 = unsafe newState.pointee
                    // sp + 0x198
                    let copy_6 = unsafe newState.pointee
                    // sp + 0x2e8
                    let clipRect_2 = unsafe copy_6.clipRect()
                    // sp + 0x470
                    let _ = unsafe copy_6
                    // sp + 0x48
                    let _ = unsafe copy_5
                    
                    // <+1444>
                    if let clipRect_2 {
                        // <+2068>
                        d8 = clipRect_2.rect.size.height
                        d9 = clipRect_2.rect.size.width
                        d11 = d15
                        d15 = clipRect_2.rect.origin.y
                        d10 = d14
                        d14 = clipRect_2.rect.origin.x
                        // <+2092>
                        d4 = sp0x18
                        d5 = sp0x20
                        d0 = sp0x28
                        d1 = d0 + d4
                        d13 = d13 + d5
                        d0 = sp0x30
                        d0 = d0 + d14
                        sp0x28 = d1
                        sp0x30 = d0
                        d12 = d12 + d15
                        // <+1472>
                    } else {
                        // <+1456>
                        d4 = 0
                        d5 = 0
                        d14 = 0
                        d15 = 0
                        // <+1472>
                    }
                    
                    // <+1472>
                } else {
                    // <+1460>
                    d5 = 0
                    d14 = 0
                    d15 = 0
                    // <+1472>
                }
                
                // <+1472>
            } else {
                // <+1460>
                d5 = 0
                d14 = 0
                d15 = 0
                // <+1472>
            }
            
            // <+1472>
            let w23 = CGRect(x: d14, y: d15, width: d9, height: d8) == CGRect(x: d4, y: d5, width: d11, height: d10)
            var boundsChanged: Bool?
            
            if w23 {
                // <+1508>
                if flags.contains(.unknown2) {
                    // <+1744>
                } else {
                    // <+1612>
                    let d1 = sp0x28
                    let d0 = sp0x30
                    
                    if (d0 != d1) || !(d12 == d13) {
                        // <+1632>
                        layer.setValue(CGPoint(x: d0, y: d12), for: DisplayList.ViewUpdater.Position.self)
                    }
                    
                    // <+1664>
                    // sp + 0x470
                    var transform_1 = unsafe oldState.pointee.transform
                    transform_1.tx = 0
                    transform_1.ty = 0
                    // sp + 0x320
                    var transform_2 = unsafe newState.pointee.transform
                    transform_2.tx = 0
                    transform_2.ty = 0
                    
                    if !(transform_2 == transform_1) {
                        // <+1728>
                        layer.setValue(transform_2, for: DisplayList.ViewUpdater.AffineTransform.self)
                        // <+1744>
                    } else {
                        // <+1716>
                        // <+1744>
                    }
                    
                    // <+1744>
                }
                
                // <+1744>
                boundsChanged = false
                // <+1748>
                if unsafe oldState.pointee.versions.shadow != newState.pointee.versions.shadow {
                    // <+1772>
                } else if oldItem.version == newItem.version {
                    // <+1876
                    boundsChanged = nil
                } else {
                    // <+1772>
                }
            } else {
                // <+1516>
                switch layer.kind {
                case .platformView, .platformGroup, .platformLayer:
                    return false
                default:
                    break
                }
                
                // <+1532>
                layer.setValue(CGRect(x: d14, y: d15, width: d9, height: d8), for: DisplayList.ViewUpdater.Bounds.self)
                
                if case .mask = layer.kind {
                    layer.setMaskValue(CGRect(x: d14, y: d15, width: d9, height: d8), for: DisplayList.ViewUpdater.Bounds.self)
                }
                
                // <+1608>
                if flags.contains(.unknown2) {
                    // <+1720>
                } else {
                    // <+1612>
                    let d1 = sp0x28
                    let d0 = sp0x30
                    
                    if (d0 != d1) || !(d12 == d13) {
                        // <+1632>
                        layer.setValue(CGPoint(x: d0, y: d12), for: DisplayList.ViewUpdater.Position.self)
                    }
                    
                    // <+1664>
                    // sp + 0x470
                    var transform_1 = unsafe oldState.pointee.transform
                    transform_1.tx = 0
                    transform_1.ty = 0
                    // sp + 0x320
                    var transform_2 = unsafe newState.pointee.transform
                    transform_2.tx = 0
                    transform_2.ty = 0
                    
                    if !(transform_2 == transform_1) {
                        // <+1728>
                        layer.setValue(transform_2, for: DisplayList.ViewUpdater.AffineTransform.self)
                        // <+1720>
                    } else {
                        // <+1716>
                        // <+1720>
                    }
                    
                    // <+1720>
                }
                
                // <+1720>
                boundsChanged = true
                // <+1772>
            }
            
            if let boundsChanged {
                // <+1772>
                // sp + 0x750
                let copy_3 = copy_1
                // sp + 0x600
                let copy_4 = copy_2
                let result = unsafe self.updateShadowAsync(
                    layer: &layer, 
                    oldState: oldState,
                    oldItem: copy_3,
                    newState: newState,
                    newItem: copy_4,
                    boundsChanged: boundsChanged
                )
                
                guard result else {
                    // <+2016>
                    return false
                }
                
                // <+1876>
            } else {
                // <+1876>
            }
            
            // <+1876>
            if
                layer.flags.contains(.unknown2) ||
                    (unsafe oldState.pointee.platformState.versions.zPosition == newState.pointee.platformState.versions.zPosition)
            {
                // <+1948>
            } else {
                // <+1900>
                let d1 = unsafe oldState.pointee.platformState.zPosition
                let d0 = unsafe newState.pointee.platformState.zPosition
                
                if d0 == d1 {
                    // <+1948>
                } else {
                    // <+1916>
                    layer.setValue(d0, for: DisplayList.ViewUpdater.ZPosition.self)
                    // <+1948>
                }
            }
            
            // <+1948>
            if (unsafe oldState.pointee.platformState.versions.separatedOptions != newState.pointee.platformState.versions.separatedOptions) ||
                (unsafe oldState.pointee.platformState.versions.renderingTechnique != newState.pointee.platformState.versions.renderingTechnique) ||
                (unsafe oldState.pointee.platformState.versions.separatedState != newState.pointee.platformState.versions.separatedState)
            {
                // <+2016>
                return false
            } else {
                // <+2020>
                return (unsafe oldState.pointee.platformState.versions.serverResponderID == newState.pointee.platformState.versions.serverResponderID)
            }
        }
        
        fileprivate func _makeItemView(
            item: DisplayList.Item,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> DisplayList.ViewUpdater.ViewInfo {
            // x26
            var platform = self
            
            switch item.value {
            case .content(let content):
                // <+108>
                switch content.value {
                case .backdrop(_):
                    // <+2640>
                    assertUnimplemented()
                case .color(_):
                    // <+2692>
                    if unsafe platform.encoding.mixedViewHierarchy && !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        platform = .caLayer
                    }
                    
                    let definition = platform.encoding.definition
                    let view = definition.makeView(kind: .color)
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: platform, view: view, kind: .color)
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: view, kind: .color, platform: platform)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    
                    return viewInfo
                case .chameleonColor(_):
                    // <+2536>
                    assertUnimplemented()
                case .image(_):
                    // <+2588>
                    assertUnimplemented()
                case .shape(let path, let paint, _):
                    // <+2148>
                    let hasDODEffects = unsafe state.pointee.hasDODEffects
                    // inlined
                    let layerType = ShapeLayerHelper.layerType(path, paint, mayClip: !hasDODEffects)
                    
                    if unsafe self.encoding.mixedViewHierarchy && !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        platform = .caLayer
                    }
                    
                    // <+2364>
                    let layerView = platform.definition.makeLayerView(type: layerType, kind: .shape)
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: platform, view: layerView, kind: .shape)
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: layerView, kind: .shape, platform: platform)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    return viewInfo
                case .sdfShape(_):
                    // <+156>
                    assertUnimplemented()
                case .sdfMask(_, _):
                    // <+156>
                    assertUnimplemented()
                case .shadow(_, _):
                    // <+2484>
                    assertUnimplemented()
                case .platformView(let factory):
                    // <+2812>
                    let platformView = factory.makePlatformView() ?? missingPlatformView()
                    encoding.definition.makePlatformView(view: platformView, kind: .platformView)
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: self, view: platformView, kind: .platformView)
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: platformView, kind: .platformView, platform: self)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    
                    return viewInfo
                case .platformLayer(let factory):
                    // <+2064>
                    if unsafe platform.encoding.mixedViewHierarchy && !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        platform = .caLayer
                    }
                    
                    // <+3336>
                    let platformLayerType = factory.platformLayerType
                    let layerView = platform.encoding.definition.makeLayerView(type: platformLayerType, kind: .platformLayer)
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: platform, view: layerView, kind: .platformLayer)
                    
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: layerView, kind: .platformLayer, platform: platform)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    
                    return viewInfo
                case .text(_, _):
                    // <+2744>
                    assertUnimplemented()
                case .flattened(_, _, let options):
                    // <+1852>
                    if unsafe platform.encoding.mixedViewHierarchy && !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        platform = .caLayer
                    }
                    
                    // <+1936>
                    let drawingView = platform.encoding.definition.makeDrawingView(options: PlatformDrawableOptions(base: options))
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: platform, view: drawingView, kind: .drawing)
                    
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: drawingView, kind: .drawing, platform: platform)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    
                    return viewInfo
                case .drawing(_, _, let options):
                    // <+1832>
                    if unsafe platform.encoding.mixedViewHierarchy && !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        platform = .caLayer
                    }
                    
                    let drawingView = platform.makeDrawingView(options: PlatformDrawableOptions(base: options))
                    let viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: platform, view: drawingView, kind: .drawing)
                    
                    let parameters = CoreGlue2.SetupPlatformPropertiesParameters(view: drawingView, kind: .drawing, platform: platform)
                    CoreGlue2.shared.setupPlatformProperties(parameters)
                    
                    return viewInfo
                case .view(_):
                    // <+5076>
                    assertUnimplemented()
                case .placeholder(_):
                    // <+5084>
                    assertUnimplemented()
                }
            case .effect(_, _):
                // <+216>
                assertUnimplemented()
            default:
                fatalError()
            }
        }
        
        func updateItemView(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            index: DisplayList.Index,
            item: DisplayList.Item,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) {
            let encoding = encoding
            
            switch item.value {
            case .content(let content):
                let seed = content.seed
                if viewInfo.seeds.content == seed {
                    // <+200>
                    // <+2068>
                    if viewInfo.state.flags.contains(.unknown5) {
                        // <+2320>
                        assertUnimplemented()
                    } else {
                        if case .drawing = viewInfo.state.kind {
                            // <+2100>
                            // x29, #-0xf0
                            if (viewInfo.state.size.width != item.size.width) || (viewInfo.state.size.height != item.size.height) {
                                // <+2132>
                                let drawable = viewInfo.view as! PlatformDrawable
                                let result = drawable.update(content: nil, required: true)
                                viewInfo.isInvalid = !result
                            } else {
                                // <+2244>
                            }
                        }
                        
                        // <+2244>
                        unsafe updateState(&viewInfo, item: item, size: item.frame.size, state: state)
                        return
                    }
                } else {
                    // <+292>
                    // x19 + 0x560
                    var copy_1 = unsafe state.pointee
                    // x19 + 0x410
                    var copy_2 = unsafe state.pointee
                    
                    // d15, d9
                    let size = item.size
                    viewInfo.isInvalid = false
                    // w28
                    var flags = viewInfo.state.flags
                    
                    if flags.contains(.unknown5) {
                        flags.subtract(.unknown5)
                        viewInfo.state.flags = flags
                    }
                    
                    switch content.value {
                    case .backdrop(_):
                        // <+384>
                        assertUnimplemented()
                    case .color(let colorView):
                        // <+5464>
                        let color = colorView.color
                        let isAntialiased = colorView.isAntialiased
                        let allowedDynamicRange = colorView.allowedDynamicRange
                        
                        switch viewInfo.state.kind {
                        case .color:
                            let layer = viewInfo.layer
                            let cgColor = colorView.color.cgColor
                            layer.backgroundColor = cgColor
                            layer.allowsEdgeAntialiasing = isAntialiased
                            
                            // (inlined)
                            layer.updateEDR(allowedDynamicRange: allowedDynamicRange, contentHeadroom: color.headroom ?? 1)
                        default:
                            assertUnimplemented()
                        }
                    case .chameleonColor(_):
                        // <+5216>
                        assertUnimplemented()
                    case .image(_):
                        // <+5256>
                        assertUnimplemented()
                    case .shape(var path, let paint, let fillStyle):
                        // <+4936>
                        switch viewInfo.state.kind {
                        case .shape:
                            // <+5016>
                            // <+7384>
                            break
                        default:
                            // <+7160>
                            viewInfo = unsafe self._makeItemView(item: item, state: state)
                            flags = viewInfo.state.flags
                        }
                        
                        // <+7384>
                        // d14
                        var contentsScale = unsafe copy_2.globals.pointee.environment.contentsScale
                        let platform = viewInfo.platform
                        
                        // d10, d11, d12, d13
                        var boundingRect: CGRect
                        let x190x10: CGFloat
                        let layerType = type(of: viewInfo.layer)
                        
                        if layerType.isColorShapeLayer {
                            // <+11708>
                            x190x10 = size.width
                            boundingRect = CGRect(origin: .zero, size: size)
                            // <+12820>
                        } else {
                            // <+7436>
                            boundingRect = path.boundingRect
                            
                            if boundingRect.isNull {
                                boundingRect = .zero
                            }
                            
                            if layerType.isPaintShapeLayer {
                                // <+12372>
                                let d8: CGFloat = 1.0
                                contentsScale = d8 / contentsScale
                                let standardized = boundingRect.standardized
                                let d4 = standardized.origin.x + standardized.size.width
                                let d2 = standardized.origin.y + standardized.size.height
                                var d3: CGFloat = 0.5
                                d3 = contentsScale * d3
                                var d0 = d3 + standardized.origin.x
                                
                                if contentsScale == d8 {
                                    boundingRect.origin.x = floor(d0)
                                    d0 = d3 + standardized.origin.y
                                    boundingRect.origin.y = floor(d0)
                                    d0 = d3 + d4
                                    d0 = floor(d0)
                                    var d1 = d3 + d2
                                    d1 = floor(d1)
                                    d0 = d0 - boundingRect.origin.x
                                    d1 = d1 - boundingRect.origin.y
                                    d0 = round(d0)
                                    x190x10 = d0
                                    boundingRect.size.height = round(d1)
                                    // <+12812>
                                } else {
                                    // <+12716>
                                    d0 = d0 / contentsScale
                                    d0 = floor(d0)
                                    boundingRect.origin.x = contentsScale * d0
                                    d0 = d3 + standardized.origin.y
                                    d0 = d0 / contentsScale
                                    d0 = floor(d0)
                                    boundingRect.origin.y = contentsScale * d0
                                    d0 = d3 + d4
                                    d0 = d0 / contentsScale
                                    d0 = floor(d0)
                                    d0 = contentsScale * d0
                                    var d1 = d3 + d2
                                    d1 = d1 / contentsScale
                                    d1 = floor(d1)
                                    d1 = contentsScale * d1
                                    d0 = d0 - boundingRect.origin.x
                                    d1 = d1 - boundingRect.origin.y
                                    d0 = d0 / contentsScale
                                    d0 = round(d0)
                                    d0 = contentsScale * d0
                                    x190x10 = d0
                                    d0 = d1 / contentsScale
                                    d0 = round(d0)
                                    boundingRect.size.height = contentsScale * d0
                                    // <+12812>
                                }
                                
                                // <+12812>
                                boundingRect.size.width = size.width
                            } else {
                                // <+7504>
                                x190x10 = boundingRect.size.width
                                // <+11724>
                                boundingRect.size.width = size.width
                                // <+12820>
                            }
                        }
                        
                        // <+12820>
                        contentsScale = unsafe copy_2.globals.pointee.environment.contentsScale
                        
                        // x19 + 0x2c0
                        var helper = ShapeLayerHelper(
                            layer: viewInfo.layer,
                            layerType: layerType,
                            path: path,
                            origin: boundingRect.origin,
                            paint: paint,
                            paintBounds: CGRect(
                                x: -boundingRect.origin.x,
                                y: -boundingRect.origin.y,
                                width: boundingRect.size.width,
                                height: size.height
                            ),
                            style: fillStyle,
                            contentsScale: contentsScale,
                            mayClip: !(unsafe state.pointee.hasDODEffects)
                        )
                        
                        paint.visit(&helper)
                        
                        // w22
                        let flags_2: DisplayList.ViewUpdater.Platform.ViewFlags
                        if helper.layerType == layerType {
                            // <+13136>
                            flags_2 = flags.union(.unknown5)
                            boundingRect.size.width = x190x10
                            // <+13644>
                        } else if helper.layerType.isColorShapeLayer {
                            // <+13168>
                            boundingRect.origin = .zero
                            boundingRect.size = size
                            // <+13392>
                            let layerView = platform.definition.makeLayerView(type: helper.layerType, kind: .shape)
                            viewInfo = DisplayList.ViewUpdater.ViewInfo(
                                platform: platform,
                                view: layerView,
                                kind: .shape
                            )
                            
                            // x19 + 0x2c0
                            helper.origin = boundingRect.origin
                            helper.paintBounds.origin = CGPoint(x: -boundingRect.x, y: -boundingRect.y)
                            helper.layer = viewInfo.layer
                            
                            paint.visit(&helper)
                            flags_2 = [.unknown5]
                            // <+13644>
                        } else {
                            // <+13052>
                            // d10, d11, d15, d9
                            boundingRect = path.boundingRect
                            
                            if boundingRect.isNull {
                                boundingRect = .zero
                            }
                            
                            if helper.layerType.isPaintShapeLayer {
                                // <+13192>
                                let d8: CGFloat = 1
                                let d12 = d8 / contentsScale
                                let standardized = boundingRect.standardized
                                let d4 = standardized.origin.x + standardized.size.width
                                let d2 = standardized.origin.y + standardized.size.height
                                var d3: CGFloat = 0.5
                                d3 = d12 * d3
                                var d0 = d3 + standardized.origin.x
                                
                                if d12 != d8 {
                                    // <+13300>
                                    d0 = d0 / d12
                                    d0 = floor(d0)
                                    boundingRect.origin.x = d12 * d0
                                    d0 = d3 + standardized.origin.y
                                    d0 = d0 / d12
                                    d0 = floor(d0)
                                    boundingRect.origin.y = d12 * d0
                                    d0 = d3 + d4
                                    d0 = d0 / d12
                                    d0 = floor(d0)
                                    d0 = d12 * d0
                                    var d1 = d3 + d2
                                    d1 = d1 / d12
                                    d1 = floor(d1)
                                    d1 = d12 * d1
                                    d0 = d0 - boundingRect.origin.x
                                    d1 = d1 - boundingRect.origin.y
                                    d0 = d0 / d12
                                    d0 = round(d0)
                                    boundingRect.size.width = d12 * d0
                                    d0 = d1 / d12
                                    d0 = round(d0)
                                    boundingRect.size.height = d12 * d0
                                    // <+13392>
                                } else {
                                    // <+13252>
                                    boundingRect.origin.x = floor(d0)
                                    d0 = d3 + standardized.origin.y
                                    boundingRect.origin.y = floor(d0)
                                    d0 = d3 + d4
                                    d0 = floor(d0)
                                    var d1 = d3 + d2
                                    d1 = floor(d1)
                                    d0 = d0 - boundingRect.origin.x
                                    d1 = d1 - boundingRect.origin.y
                                    boundingRect.size.width = round(d0)
                                    boundingRect.size.height = round(d1)
                                    // <+13392>
                                }
                                
                                // <+13392>
                            } else {
                                // <+13128>
                                // <+13392>
                            }
                            
                            // <+13392>
                            let layerView = platform.definition.makeLayerView(type: helper.layerType, kind: .shape)
                            viewInfo = DisplayList.ViewUpdater.ViewInfo(
                                platform: platform,
                                view: layerView,
                                kind: .shape
                            )
                            
                            // x19 + 0x2c0
                            helper.origin = boundingRect.origin
                            helper.paintBounds.origin = CGPoint(x: -boundingRect.x, y: -boundingRect.y)
                            helper.layer = viewInfo.layer
                            
                            paint.visit(&helper)
                            flags_2 = [.unknown5]
                            // <+13644>
                        }
                        
                        // <+13644>
                        if boundingRect.origin.y != 0 {
                            // <+13692>
                            let transform = CGAffineTransform(translationX: -boundingRect.origin.y, y: -boundingRect.origin.y)
                            path = path.applying(transform)
                            // <+13744>
                        } else {
                            // <+13660>
                            // <+13744>
                        }
                        
                        // <+13744>
                        platform.definition.setPath(path, shapeView: viewInfo.view)
                        viewInfo.state.flags = flags_2
                        
                        unsafe copy_2.transform = copy_2.transform.translatedBy(x: boundingRect.origin.x, y: boundingRect.origin.y)
                        
                        if viewInfo.state.flags.contains(.unknown5) {
                            unsafe copy_2.versions.transform.combine(with: item.version)
                        }
                        
                        // <+13912>
                        if !viewInfo.isInvalid && (viewInfo.nextUpdate == .infinity) {
                            viewInfo.seeds.content = seed
                        }
                        
                        // <+13944>
                        unsafe platform.updateState(
                            &viewInfo,
                            item: item,
                            size: boundingRect.size,
                            state: &copy_2
                        )
                        return
                    case .sdfShape(_):
                        // <+5540>
                        assertUnimplemented()
                    case .sdfMask(_, _):
                        // <+5628>
                        assertUnimplemented()
                    case .shadow(_, _):
                        // <+5364>
                        assertUnimplemented()
                    case .platformView(let factory):
                        // <+5768>
                        if case .platformView = viewInfo.state.kind {
                            // noop
                        } else {
                            viewInfo = unsafe self._makeItemView(item: item, state: state)
                        }
                        
                        let oldView = viewInfo.view
                        factory.updatePlatformView(&viewInfo.view)
                        let newView = viewInfo.view
                        
                        if oldView !== newView {
                            encoding.definition.makePlatformView(view: newView, kind: .platformView)
                            viewInfo.reset()
                        }
                    case .platformLayer(let factory):
                        // <+5148>
                        if case .platformLayer = viewInfo.state.kind {
                            // noop
                        } else {
                            viewInfo = unsafe self._makeItemView(item: item, state: state)
                        }
                        
                        // <+8176>
                        viewInfo.layer.contentsScale = unsafe state.pointee.globals.pointee.environment.contentsScale
                        factory.updatePlatformLayer(viewInfo.layer)
                    case .text(_, _):
                        // <+5700>
                        assertUnimplemented()
                    case .flattened(let list, let point, let options):
                        // <+4832>
                        if case .drawing = viewInfo.state.kind {
                            // noop
                        } else {
                            viewInfo = unsafe self._makeItemView(item: item, state: state)
                        }
                        
                        // <+6876>
                        var d11 = unsafe state.pointee.globals.pointee.time
                        let d10 = unsafe state.pointee.globals.pointee.environment.contentsScale
                        let d0 = viewInfo.state.size.width
                        let d1 = viewInfo.state.size.height
                        var x190x1c = (size.width != d0)
                        x190x1c = (size.height == d1) ? x190x1c : true
                        
                        let oldView = viewInfo.view
                        
                        let drawable = self.updateDrawingView(
                            &viewInfo.view,
                            options: options,
                            contentsScale: d10
                        )
                        
                        let updated = drawable.update(
                            content: PlatformDrawableContent(storage: .displayList(list, point, d11)),
                            required: x190x1c
                        )
                        
                        viewInfo.isInvalid = !updated
                        
                        if viewInfo.view === oldView {
                        } else {
                            viewInfo.reset()
                        }
                        
                        // <+11536>
                        if options.flags.contains(.rendersAsynchronously) {
                            // <+12488>
                        } else if options.flags.contains(.prefersDisplayCompositing) {
                            // <+11572>
                            var d10 = Time.infinity
                            
                            for item in list.items {
                                let d0 = item.nextUpdate(after: d11)
                                d10 = (d0 < d10) ? d0 : d10
                                
                                if d10 == d11 {
                                    break
                                }
                            }
                            
                            // <+12484>
                            d11 = d10
                            // <+12484>
                        } else {
                            // <+12080>
                            d11 = .infinity
                            // <+12488>
                        }
                        
                        // <+12488>
                        if d11 < viewInfo.nextUpdate {
                            viewInfo.nextUpdate = d11
                        }
                        // <+13880>
                        if viewInfo.state.flags.contains(.unknown5) {
                            unsafe copy_1.versions.transform.combine(with: item.version)
                        }
                        
                        if !viewInfo.isInvalid {
                            if viewInfo.nextUpdate == .infinity {
                                viewInfo.seeds.content = seed
                            }
                        }
                        
                        let platform = viewInfo.platform
                        unsafe platform.updateState(&viewInfo, item: item, size: size, state: &copy_1)
                        return
                    case .drawing(let contents, let point, let options):
                        // <+5056>
                        switch viewInfo.state.kind {
                        case .drawing:
                            // <+5108>
                            // <+7700>
                            break
                        default:
                            // <+7512>
                            viewInfo = unsafe self._makeItemView(item: item, state: state)
                            // <+7700>
                        }
                        
                        // <+7700>
                        let d10 = unsafe state.pointee.globals.pointee.environment.contentsScale
                        let d0 = viewInfo.state.size.width
                        let d1 = viewInfo.state.size.height
                        var x190x50 = (size.width != d0)
                        x190x50 = (size.height == d1) ? x190x50 : true
                        
                        let oldView = viewInfo.view
                        
                        let drawable = self.updateDrawingView(
                            &viewInfo.view,
                            options: options,
                            contentsScale: d10
                        )
                        
                        let updated = drawable.update(
                            content: PlatformDrawableContent(storage: .rbDisplayList(contents, point)),
                            required: x190x50
                        )
                        
                        viewInfo.isInvalid = !updated
                        
                        if viewInfo.view === oldView {
                            // <+11732>
                            // <+13872>
                        } else {
                            viewInfo.reset()
                            // <+13872>
                        }
                        
                        if viewInfo.state.flags.contains(.unknown5) {
                            unsafe copy_1.versions.transform.combine(with: item.version)
                        }
                        
                        if !viewInfo.isInvalid {
                            if viewInfo.nextUpdate == .infinity {
                                viewInfo.seeds.content = seed
                            }
                        }
                        
                        let platform = viewInfo.platform
                        unsafe platform.updateState(&viewInfo, item: item, size: size, state: &copy_1)
                        return
                    case .view(_):
                        // <+14476>
                        fatalError()
                    case .placeholder(_):
                        // <+14476>
                        fatalError()
                    }
                    
                    if viewInfo.state.flags.contains(.unknown5) {
                        unsafe copy_1.versions.transform.combine(with: item.version)
                    }
                    
                    if !viewInfo.isInvalid {
                        if viewInfo.nextUpdate == .infinity {
                            viewInfo.seeds.content = seed
                        }
                    }
                    
                    let platform = viewInfo.platform
                    unsafe platform.updateState(&viewInfo, item: item, size: size, state: &copy_1)
                    return
                }
            case .effect(_, _):
                // <+572>
                assertUnimplemented()
            default:
                fatalError()
            }
        }
        
        fileprivate func updateSDFShapeView(
            _: inout DisplayList.ViewUpdater.ViewInfo,
            state: inout DisplayList.ViewUpdater.Model.State,
            shape: SDFShape,
            contentsChanged: Bool
        ) {
            assertUnimplemented()
        }
        
        fileprivate func missingPlatformView() -> AnyObject {
            assertUnimplemented()
        }
        
        func updateItemViewAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            index: DisplayList.Index,
            oldItem: DisplayList.Item,
            oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            newItem: DisplayList.Item,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> Bool {
            /*
             self -> x20 -> x28
             layer -> x0
             index -> x1
             oldItem -> x2
             oldState -> x3
             newItem -> x4
             newState -> x5
             */
            // sp + 0xf30
            let copy_1 = oldItem
            // sp + 0xf80
            let copy_2 = newItem
            // <+156>
            // x29 - 0xe8 (x21, x24, x9, x8)
            let copy_3 = copy_1.value
            // x29 - 0xc8  (x19, x23, x11, x10)
            let copy_4 = copy_2.value
            /*
             x25 -> sp + 0xd90
             x20 -> sp + 0xc40
             */
            
            switch (copy_3, copy_4) {
            case (.effect(let effect_1, let list_1), .effect(let effect_2, let list_2)):
                // <+336>
                /*
                 layer -> x0 -> x0 -> sp + 0x118
                 oldState -> x3 -> sp + 0xf0
                 newState -> x5 -> sp + 0x100
                 */
                if copy_1.version == copy_2.version {
                    // <+376>
                    if case .transform(let transform_1) = effect_1 {
                        // <+388>
                        assertUnimplemented()
                    } else {
                        // <+1400>
                        // <+3396>
                        if layer.flags.contains(.unknown5) {
                            // <+3576>
                            // <+3656>
                            // <+716>
                            return false
                        } else {
                            // <+3412>
                            // sp + 0xd90
                            let copy_5 = copy_1
                            // sp + 0xc40
                            let copy_6 = copy_2
                            let result = unsafe self.updateStateAsync(
                                layer: &layer,
                                oldItem: copy_5,
                                oldSize: copy_1.frame.size,
                                oldState: oldState,
                                newItem: copy_6,
                                newSize: copy_2.frame.size,
                                newState: newState
                            )
                            // <+720>
                            return result
                        }
                    }
                } else {
                    switch (effect_1, effect_2) {
                    case (.platformGroup(let factory_1), .platformGroup(let factory_2)):
                        // <+2564>
                        assertUnimplemented()
                    case (.sdfShape(_), .sdfShape(_)):
                        // <+1832>
                        assertUnimplemented()
                    case (.transform(_), .transform(_)):
                        // <+4268>
                        assertUnimplemented()
                    default:
                        // <+4668>
                        // sp + 0xd90
                        let copy_5 = copy_1
                        // sp + 0xc40
                        let copy_6 = copy_2
                        let result = unsafe self.updateStateAsync(
                            layer: &layer,
                            oldItem: copy_5,
                            oldSize: copy_1.frame.size,
                            oldState: oldState,
                            newItem: copy_6,
                            newSize: copy_2.frame.size,
                            newState: newState
                        )
                        // <+720>
                        return result
                    }
                }
            case (.content(let content_1), .content(let content_2)):
                // <+800>
                /*
                 layer -> x0 -> x0 -> sp + 0x118
                 newState -> x5 -> sp + 0x100
                 */
                if content_1.seed != content_2.seed {
                    // <+952>
                    // oldState -> x3 -> x20
                    // sp + 0xc40
                    let copy_5 = unsafe oldState.pointee
                    // sp + 0xaf0
                    let copy_6 = unsafe oldState.pointee
                    // newState -> sp + 0x100 -> x20
                    // sp + 0xd90
                    let copy_7 = unsafe newState.pointee
                    // sp + 0x9a0
                    let copy_8 = unsafe newState.pointee
                    
                    // <+1028>
                    layer.isInvalid = false
                    
                    switch (content_1.value, content_2.value) {
                    case (.backdrop(_), .backdrop(_)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.color(_), .color(_)):
                        // <+5872>
                        assertUnimplemented()
                    case (.chameleonColor(_), .chameleonColor(_)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.image(_), .image(_)):
                        // <+7124>
                        assertUnimplemented()
                    case (.shape(_, _, _), .shape(_, _, _)):
                        // <+1456>
                        assertUnimplemented()
                    case (.sdfShape(_), .sdfShape(_)):
                        // <+6136>
                        assertUnimplemented()
                    case (.sdfMask(_, _), .sdfMask(_, _)):
                        // <+1080>
                        assertUnimplemented()
                    case (.shadow(_, _), .shadow(_, _)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.platformView(_), .platformView(_)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.platformLayer(_), .platformLayer(_)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.text(_, _), .text(_, _)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.flattened(_, _, _), .flattened(_, _, _)):
                        // <+6764>
                        assertUnimplemented()
                    case (.drawing, .drawing):
                        // <+2924>
                        assertUnimplemented()
                    case (.view(_), .view(_)):
                        // <+7296>
                        // <+716>
                        return false
                    case (.placeholder(_), .placeholder(_)):
                        // <+7296>
                        // <+716>
                        return false
                    default:
                        // <+7296>
                        // <+716>
                        return false
                    }
                } else {
                    // <+820>
                    // oldState -> x3 -> sp + 0xf0
                    // <+3400>
                    if layer.flags.contains(.unknown5) {
                        // <+3576>
                        // oldState -> sp + 0xf0 -> x20
                        // sp + 0xc40
                        let copy_5 = unsafe oldState.pointee
                        // sp + 0xaf0
                        let copy_6 = unsafe oldState.pointee
                        // newState -> sp + 0x100 -> x20
                        // sp + 0xd90
                        let copy_7 = unsafe newState.pointee
                        // sp + 0x9a0
                        let copy_8 = unsafe newState.pointee
                        
                        // <+3648>
                        // <+3712>
                        switch (content_1.value, content_2.value) {
                        case (.image(_), .image(_)):
                            // <+3760>
                            assertUnimplemented()
                        case (.shape(_, _, _), .shape(_, _, _)):
                            // <+7504>
                            assertUnimplemented()
                        case (.sdfShape(_), .sdfShape(_)):
                            // <+7808>
                            assertUnimplemented()
                        default:
                            // <+7320>
                            // <+716>
                            return false
                        }
                    } else {
                        // <+3412>
                        // sp + 0xd90
                        let copy_5 = copy_1
                        // sp + 0xc40
                        let copy_6 = copy_2
                        let result = unsafe self.updateStateAsync(
                            layer: &layer,
                            oldItem: copy_5,
                            oldSize: copy_1.frame.size,
                            oldState: oldState,
                            newItem: copy_6,
                            newSize: copy_2.frame.size,
                            newState: newState
                        )
                        // <+720>
                        return result
                    }
                }
            default:
                // <+664>
                return false
            }
        }
        
        fileprivate func updateShapeViewAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            oldState: inout DisplayList.ViewUpdater.Model.State,
            oldSize: inout CGSize,
            oldPath: Path,
            oldPaint: AnyResolvedPaint,
            oldStyle: FillStyle,
            newState: inout DisplayList.ViewUpdater.Model.State,
            newSize: inout CGSize,
            newPath: Path,
            newPaint: AnyResolvedPaint,
            newStyle: FillStyle,
            contentsChanged: Bool
        ) -> Bool {
            assertUnimplemented()
        }
        
        fileprivate func updateSDFShapeViewAsync(
            _: inout DisplayList.ViewUpdater.AsyncLayer,
            oldState: inout DisplayList.ViewUpdater.Model.State,
            oldShape: SDFShape,
            newState: inout DisplayList.ViewUpdater.Model.State,
            newShape: SDFShape,
            contentsChanged: Bool
        ) {
            assertUnimplemented()
        }
        
        fileprivate func updateDrawingViewAsync(
            _: inout DisplayList.ViewUpdater.AsyncLayer,
            oldOptions: RasterizationOptions,
            newOptions: RasterizationOptions,
            content: PlatformDrawableContent.Storage,
            sizeChanged: Bool,
            newSize: CGSize,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> Bool {
            assertUnimplemented()
        }
        
        fileprivate func updateClipShapes(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) {
            /*
             viewInfo = x19
             state = x21
             */
            // x23
            _ = encoding
            // sp + 0x2e0
            let viewInfo_1 = viewInfo
            // sp + 0x150
            let state_1 = unsafe state.pointee
            // sp + 0x2a8
            let clipRect = unsafe state_1.clipRect()
            // sp + 0x430
            let _ = unsafe state_1
            // sp
            _ = viewInfo_1
            
            if clipRect != nil {
                // <+256>
                assertUnimplemented()
            } else {
                // w25
                var flags = viewInfo.state.flags
                if flags.contains(.unknown3) {
                    // <+148>
                    flags.subtract(.unknown3)
                    viewInfo.state.flags = flags
                    // x20
                    let view = viewInfo.view
                    CoreViewSetClipsToBounds(system, view, false, !isLinkedOnOrAfter(.v6))
                    // x20
                    let layer = viewInfo.layer
                    
                    var bounds = layer.bounds
                    bounds.origin = .zero
                    layer.bounds = bounds
                    layer.cornerRadius = 0
                    layer.cornerCurve = .circular
                }
                
                // <+736>
                if unsafe !state.pointee.clips.isEmpty {
                    // <+748>
                    assertUnimplemented()
                } else {
                    // <+828>
                    if flags.contains(.unknown4) {
                        viewInfo.layer.mask = nil
                        viewInfo.state.flags = flags.subtracting(.unknown4)
                    }
                    // <+1152>
                }
                
                // <+1152>
                return
            }
        }
        
        fileprivate func updateGeometry(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            item: DisplayList.Item,
            size: CGSize,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            clipRectChanged: Bool
        ) -> Bool {
            /*
             state = x21
             viewInfo = x19
             */
            var d9 = size.width
            var d8 = size.height
            let d15 = viewInfo.state.size.width
            let d14 = viewInfo.state.size.height
            
            var w22 = (d9 != d15 || d8 != d14)
            
            // <+88>
            // w26
            let transformSeed = viewInfo.seeds.transform
            // w27
            let stateTransformSeed = unsafe DisplayList.Seed(state.pointee.versions.transform)
            viewInfo.seeds.transform = stateTransformSeed
            
            guard w22 || transformSeed != stateTransformSeed || clipRectChanged else {
                return false
            }
            
            // <+148>
            // d13, d12
            var (d13, d12) = {
                let transform = unsafe state.pointee.transform
                return (transform.tx, transform.ty)
            }()
            // w24
            var w24 = viewInfo.state.flags
            var w20: Bool!
            var w23: Bool!
            var d10: CGFloat!
            var d11: CGFloat!
            
            enum Branch {
                case to556Or960
                case to1072Or588
                case to504
                case to1072
                case to728
            }
            
            var branch: Branch!
            
            if w24.contains(.unknown3) {
                // <+160>
                w23 = clipRectChanged
                // sp + 0x2e0
                _ = unsafe state.pointee
                // sp + 0x158
                let state_2 = unsafe state.pointee
                // sp + 0x2a8
                let clipRect = unsafe state_2.clipRect()
                // sp + 0x430
                let state_3 = unsafe state_2
                // <+224>
                // sp + 0x8
                _ = unsafe state_3
                
                if let clipRect {
                    // <+328>
                    let rect = clipRect.rect
                    d10 = rect.origin.x
                    d11 = rect.origin.y
                    d9 = rect.size.width
                    d8 = rect.size.height
                    
                    w22 = w22 || w23
                    d13 += rect.origin.x
                    d12 += rect.origin.y
                    
                    //
                    
                    if (transformSeed != stateTransformSeed) || w23 {
                        // <+392>
                        // d0, d1
                        let position = viewInfo.state.position
                        if (d13 == position.x), (d12 == position.y) {
                            // <+504>
                            branch = .to504
                        } else {
                            // <+408>
                            // x8 = 1
                            viewInfo.state.position = CGPoint(x: d13, y: d12)
                            
                            if !w22 || (d9 == d15 && d8 == d14) {
                                // <+436>
                                w20 = false
                                w23 = true
                                
                                // x8로 인해 <+956>
                                // TODO: x8이 0이면 <+956>/<+588>
                                // <+956>
                                branch = .to556Or960
                            } else {
                                // <+1008>
                                viewInfo.state.size = CGSize(width: d9, height: d8)
                                w20 = true
                                w23 = true
                                
                                branch = .to556Or960
                            }
                        }
                    } else if w22 {
                        // <+508>
                        if (d9 == d15 && d8 == d14) {
                            // <+524>
                            w20 = false
                            w23 = false
                        } else {
                            // <+540>
                            w23 = false
                            viewInfo.state.size = CGSize(width: d9, height: d8)
                            w20 = true
                        }
                        
                        branch = .to556Or960
                    } else {
                        // <+372>
                        w22 = false
                        w20 = false
                        w23 = false
                        
                        branch = .to1072Or588
                    }
                } else {
                    // <+256>
                }
            }
            
            if branch == nil {
                // <+256>
                if w24.contains(.unknown0) {
                    // <+308>
                    d10 = 0
                    if transformSeed == stateTransformSeed {
                        // <+492>
                        if w22 {
                            d11 = 0
                            // <+540>
                            w23 = false
                            viewInfo.state.size = size
                            w20 = true
                            // <+552>
                            
                            branch = .to556Or960
                        } else {
                            // <+944>
                            w20 = false
                            w23 = false
                            d11 = 0
                            
                            branch = .to556Or960
                        }
                    } else {
                        // <+320>
                        d11 = 0
                        // <+392>
                        // d0/d1
                        let position = viewInfo.state.position
                        
                        if (d13 == position.x), (d12 == position.y) {
                            // <+504>
                            branch = .to504
                        } else {
                            // <+408>
                            // w8 = 1
                            viewInfo.state.position = CGPoint(x: d13, y: d12)
                            if !w22 || (d9 == d15 && d8 == d14) {
                                // <+436>
                                w20 = false
                                w23 = true
                                // w8 = 1로 인해 <+956>로 분기
                                // <+956>
                            } else {
                                // <+1008>
                                viewInfo.state.size = size
                                w20 = true
                                // w8 = 1로 인해 <+1020>로 분기
                                w23 = true
                                // <+1024>
                            }
                            
                            // <+956>/<+1024>
                            branch = .to556Or960
                        }
                    }
                } else if transformSeed == stateTransformSeed {
                    // <+460>
                    if w22 {
                        // <+912>
                        w22 = false
                        w23 = false
                        viewInfo.state.size = size
                        w20 = true
                        d10 = 0
                        d11 = 0
                        
                        branch = .to1072Or588
                    } else {
                        // <+464>
                        w20 = false
                        w22 = false
                        w23 = false
                        d10 = 0
                        d11 = 0
                        
                        branch = .to1072Or588
                    }
                } else {
                    // <+268>
                    // d0/d1
                    let position = viewInfo.state.position
                    if position == CGPoint(x: d13, y: d12) {
                        // <+908>
                        w23 = false
                        if w22 {
                            viewInfo.state.size = size
                            w20 = true
                        } else {
                            w20 = false
                        }
                        w22 = false
                        d10 = 0
                        d11 = 0
                        
                        branch = .to1072Or588
                    } else {
                        // <+284>
                        /*
                         w8 = 0
                         */
                        d10 = 0
                        d11 = 0
                        viewInfo.state.position = CGPoint(x: d13, y: d12)
                        
                        if w22 {
                            // <+420>
                            if (d9 == d15), (d8 == d14) {
                                // <+436>
                            } else {
                                // <+1008>
                                viewInfo.state.size = size
                                w20 = true
                                // x8 = 0으로 인해 <+1060>으로 분기
                                w22 = false
                                w23 = true
                                
                                branch = .to1072Or588
                                // fin
                            }
                        }
                        
                        if branch == nil {
                            // <+436>
                            w20 = false
                            w23 = true
                            
                            // x8 = 0이기에 <+956>로 분기
                            // <+956>
                            branch = .to556Or960
                        }
                    }
                }
            }
            
            if branch! == .to504 {
                if !w22 || ((d9 == d15) && (d8 == d14)) {
                    // <+524>
                    w20 = false
                    w23 = false
                } else {
                    // <+540>
                    w23 = false
                    viewInfo.state.size = CGSize(width: d9, height: d8)
                    w20 = true
                }
                
                branch = .to556Or960
            }
            
            if branch! == .to556Or960 {
                if w24.contains(.unknown0) {
                    // <+556>
                    w22 = true
                    if d10 == 0, d11 == 0 {
                        w24.subtract(.unknown0)
                        viewInfo.state.flags = w24
                    }
                    
                    // <+584>
                    branch = .to1072Or588
                } else {
                    // <+960>
                    if d10 == 0, d11 == 0 {
                        w22 = false
                        branch = .to1072Or588
                    } else {
                        w24.formUnion(.unknown0)
                        viewInfo.state.flags = w24
                        w22 = true
                        branch = .to1072Or588
                    }
                }
            }
            
            assert(branch == .to1072Or588)
            branch = nil
            
            if w24.contains(.unknown2) {
                // <+1072>
                branch = .to1072
            } else if transformSeed == stateTransformSeed {
                // <+728>
                branch = .to728
            } else {
                // <+596>
                let d0 = unsafe state.pointee.transform.a
                let d1 = unsafe state.pointee.transform.b
                var w26 = true
                
                if d0 == 1, d1 == 0, unsafe (state.pointee.transform.c == 0) {
                    w26 = unsafe (state.pointee.transform.d != 1)
                    if w24.contains(.unknown1) {
                        // <+660>
                    } else if !w26 {
                        branch = .to728
                        // fin
                    }
                } else {
                    // <+660>
                }
                
                if branch == nil {
                    // <+660>
                    let existing = unsafe state.pointee.transform
                    let transform = CGAffineTransform(d0, d1, existing.c, existing.d, 0, 0)
                    CoreViewSetTransform(system, viewInfo.view, transform)
                    
                    if w26 {
                        // <+704>
                        viewInfo.state.flags = w24.union(.unknown1)
                        if w24.contains(.unknown1) {
                            // <+728>
                            branch = .to728
                        } else {
                            // <+708>
                            // <+724>
                            // <+728>
                            branch = .to728
                        }
                    } else {
                        // <+716>
                        if w24.contains(.unknown1) {
                            // <+728>
                            branch = .to728
                            viewInfo.state.flags = w24.subtracting([.unknown1, .unknown2])
                        } else {
                            // <+728>
                            branch = .to728
                        }
                    }
                }
            }
            
            if branch == .to728 {
                // <+728>
                
                let isPlatformView: Bool
                switch viewInfo.state.kind {
                case .platformView, .platformGroup, .platformLayer:
                    isPlatformView = true
                default:
                    isPlatformView = false
                }
                
                CoreViewSetGeometry(
                    system,
                    viewInfo.view,
                    isPlatformView,
                    w23,
                    w22,
                    w20,
                    CGPoint(x: (d13.isNaN ? 0 : d13), y: (d12.isNaN ? 0 : d12)),
                    CGRect(
                        x: (d10.isNaN ? 0 : d10),
                        y: (d11.isNaN ? 0 : d11),
                        width: (d9.isNaN ? 0 : d9),
                        height: (d8.isNaN ? 0 : d8)
                    )
                )
                
                // <+900>
            } else if branch == .to1072 {
                if w20 || w22 {
                    // <+1088>
                    CoreViewSetSize(system, viewInfo.view, CGSize(width: d9, height: d8))
                }
                
                // <+1112>
                // x23
                let layer = viewLayer(viewInfo.view)
                layer.rasterizationScale = unsafe state.pointee.globals.pointee.environment.contentsScale
                // <+1164>
            } else {
                fatalError("unexpected")
            }
            
            // <+900>/<+1164>
            if w20 || w22 {
                // <+1180>
                if viewInfo.state.kind == .mask {
                    CoreViewSetMaskGeometry(
                        system,
                        viewInfo.view,
                        CGRect(x: d10, y: d11, width: d9, height: d8))
                }
                return true
            } else {
                // <+1172>
                return false
            }
        }
        
        fileprivate func updateShadow(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            item: DisplayList.Item
        ) {
            /*
             self -> x20
             viewInfo -> x0 -> x25
             state -> x1 -> x28
             item -> x2
             */
            if let _ = unsafe state.pointee.shadow {
                // <+84>
                assertUnimplemented()
            } else {
                // <+624>
                // w8
                let shadowSeed = viewInfo.seeds.shadow
                let shadowVersions = unsafe state.pointee.versions.shadow
                if shadowSeed != DisplayList.Seed(shadowVersions) {
                    // <+676>
                    switch viewInfo.state.kind {
                    case .platformView, .platformGroup, .platformLayer:
                        return
                    case .inherited, .color, .image, .shape, .sdfLayer, .sdfEffect, .shadow, .backdrop, .chameleonColor, .drawing, .compositing, .geometry, .projection, .affine3D, .mask, .platformEffect:
                        CoreViewSetShadow(
                            self.system,
                            viewInfo.view,
                            nil,
                            0,
                            .zero
                        )
                    }
                } else {
                    // <+1544>
                    return
                }
            }
        }
        
        fileprivate func updateProperties(
            _ viewInfo: inout DisplayList.ViewUpdater.ViewInfo,
            state: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) {
            let view = viewInfo.view
            let properties = unsafe state.pointee.properties
            
            self.definition.setIgnoresEvents(properties.contains(.ignoresEvents), of: view)
            self.viewLayer(view).disableUpdateMask = UInt32(bitPattern: 18 & (Int32(bitPattern: properties.rawValue << 24) >> 31))
            
            if viewInfo.state.kind != .platformLayer {
                self.definition.setHiddenForReuse(properties.contains(.hiddenForReuse), of: view)
            }
        }
        
        fileprivate func updateClipShapesAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>
        ) -> Bool {
            /*
             layer -> x0 -> x19
             oldState -> x1 -> x22
             newState -> x2 -> x21
             */
            guard unsafe !oldState.pointee.clips.isEmpty || !newState.pointee.clips.isEmpty else {
                // <+796>
                return true
            }
            
            // <+72>
            if layer.flags.contains(.unknown3) {
                // <+372>
                assertUnimplemented()
            } else {
                // <+80>
                assertUnimplemented()
            }
            
            assertUnimplemented()
        }
        
        fileprivate func updateShadowAsync(
            layer: inout DisplayList.ViewUpdater.AsyncLayer,
            oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            oldItem: DisplayList.Item,
            newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
            newItem: DisplayList.Item,
            boundsChanged: Bool
        ) -> Bool {
            /*
             layer -> x0
             oldState -> x1
             oldItem -> x2
             newState -> x3
             newItem -> x4
             boundsChanged -> w5
             */
            if unsafe (oldState.pointee.shadow == nil) {
                // <+424>
                if unsafe (newState.pointee.shadow != nil) {
                    // <+712>
                    return false
                } else {
                    return true
                }
            } else if unsafe (newState.pointee.shadow == nil) {
                // <+712>
                return false
            }
            
            // <+80>
            assertUnimplemented()
        }
        
        @_spi(Internal) public var description: String {
            assertUnimplemented()
        }
        
        func setAffineTransform3D(_: AffineTransform3D, of: AnyObject, identity: _DisplayList_Identity) {
            assertUnimplemented()
        }
        
        func setZPosition(_ zPosition: CGFloat, of object: AnyObject, identity: _DisplayList_Identity) {
            /*
             object -> x0 -> x19
             identity -> x1 -> w22
             */
            let parameters = CoreGlue2.SetSeparatedStateParameters(
                state: (zPosition == 0) ? .none : .separated,
                view: object,
                identity: identity,
                reason: .affine3D,
                platform: self
            )
            
            CoreGlue2.shared.setSeparatedState(parameters)
            
            let layer = CoreViewLayer(self.system, object)
            layer.zPosition = zPosition
        }
        
        func updateSeparatedOptions(
            fromKeys: [any AnySeparatedOptionKey.Type],
            to toValues: SeparatedOptionValues,
            for view: AnyObject
        ) {
            /*
             self -> x20
             fromKeys -> x0
             toValues -> x1 -> x21
             view -> x2 -> x19
             */
            for key in fromKeys {
                if toValues.storage[SeparatedOptionValues.Key(type: key)] == nil{
                    // <+72>
                    CoreViewSetSeparatedValue(
                        self.system,
                        view,
                        nil,
                        key.keyPath
                    )
                }
            }
            
            // <+236>
            for value in toValues.storage.values {
                CoreViewSetSeparatedValue(
                    self.system,
                    view,
                    value.boxedValue,
                    value.keyPath
                )
            }
        }
        
        func updateRemoteEffects(
            of viewInfo: inout DisplayList.ViewUpdater.PlatformViewInfo,
            to values: [RemoteEffectGroupInfo.ID: RemoteEffectGroupInfo]
        ) {
            /*
             self -> x20
             viewInfo -> x0
             values -> x1 -> x22
             */
            let remoteEffects = unsafe Set(viewInfo.state.pointee.platformState.remoteEffects.keys)
            
            if !values.isEmpty {
                assertUnimplemented()
            }
            
            // <+936>
            if !remoteEffects.isEmpty {
                assertUnimplemented()
            }
            
            // <+1312>
            let groups = unsafe Array(viewInfo.state.pointee.platformState.remoteEffects.values)
            CoreViewRequestRemoteEffects(
                self.system,
                viewInfo.view,
                groups
            )
        }
        
        func separatedMaskContainerView(_ view: AnyObject) -> AnyObject? {
            assertUnimplemented()
        }
        
        // 원래 없음
        @inline(always)
        var definition: PlatformViewDefinition.Type {
            return encoding.definition
        }
        
        // 원래 없음
        @inline(always)
        var system: ViewSystem {
            return encoding.viewSystem
        }
    }
}

extension DisplayList.ViewUpdater.PlatformViewInfo {
    struct Seeds {
        var zPosition: DisplayList.Seed
        var separatedState: DisplayList.Seed
        var separatedOptions: DisplayList.Seed
        var remoteEffects: DisplayList.Seed
        var renderingTechnique: DisplayList.Seed
        var projectiveShadow: DisplayList.Seed
        var hitTestsAsOpaque: DisplayList.Seed
        var serverResponderID: DisplayList.Seed
        
        mutating func invalidate() {
            assertUnimplemented()
        }
        
        // 원래 없음
        @inline(always)
        init(zPosition: DisplayList.Seed, separatedState: DisplayList.Seed, separatedOptions: DisplayList.Seed, remoteEffects: DisplayList.Seed, renderingTechnique: DisplayList.Seed, projectiveShadow: DisplayList.Seed, hitTestsAsOpaque: DisplayList.Seed, serverResponderID: DisplayList.Seed) {
            self.zPosition = zPosition
            self.separatedState = separatedState
            self.separatedOptions = separatedOptions
            self.remoteEffects = remoteEffects
            self.renderingTechnique = renderingTechnique
            self.projectiveShadow = projectiveShadow
            self.hitTestsAsOpaque = hitTestsAsOpaque
            self.serverResponderID = serverResponderID
        }
    }
}

extension DisplayList.ViewUpdater.Platform {
    struct State {
        var position: CGPoint // 0x0
        var size: CGSize // 0x10
        let kind: PlatformViewDefinition.ViewKind // 0x20
        var flags: DisplayList.ViewUpdater.Platform.ViewFlags // 0x21
        var platformState: DisplayList.ViewUpdater.Platform.PlatformState // 0x28
        
        // 원래 없음
        @inline(always)
        init(
            position: CGPoint,
            size: CGSize,
            kind: PlatformViewDefinition.ViewKind,
            flags: DisplayList.ViewUpdater.Platform.ViewFlags,
            platformState: DisplayList.ViewUpdater.Platform.PlatformState
        ) {
            self.position = position
            self.size = size
            self.kind = kind
            self.flags = flags
            self.platformState = platformState
        }
    }
    
    struct ViewFlags : OptionSet {
        static let unknown0 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 0)
        static let unknown1 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 1)
        static let unknown2 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 2)
        static let unknown3 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 3)
        static let unknown4 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 4)
        static let unknown5 = DisplayList.ViewUpdater.Platform .ViewFlags(rawValue: 1 << 5)
        let rawValue: UInt8
        
        init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
    
    struct PlatformState {
        var separatedOptionKeys: [any AnySeparatedOptionKey.Type] = []
        private(set) var remoteEffects: [RemoteEffectGroupInfo.ID: CARemoteEffectGroup] = [:]
    }
}

extension DisplayList.ViewUpdater.Platform {
    fileprivate struct Encoding : OptionSet {
        let rawValue: UInt
        
        init(rawValue: UInt) {
            self.rawValue = rawValue
        }
        
        // 원래 없음
        @inline(always)
        init(definition: PlatformViewDefinition.Type) {
            let system = definition.system
            self.rawValue = UInt(bitPattern: ObjectIdentifier(definition)) | UInt(system.base.rawValue)
        }
        
        // 원래 없음
        @inline(always)
        var definition: PlatformViewDefinition.Type {
            return unsafe unsafeBitCast(self.rawValue & ~0x7, to: PlatformViewDefinition.Type.self)
        }
        
        // 원래 없음
        @inline(always)
        var viewSystem: ViewSystem {
            let all = UInt(ViewSystem.caLayer.rawValue | ViewSystem.uiView.rawValue | ViewSystem.nsView.rawValue)
            let system = ViewSystem(rawValue: UInt8(self.rawValue & all))!
            return system
        }
        
        // 원래 없음
        @inline(always)
        var mixedViewHierarchy: Bool {
            return (rawValue & 0x4) != 0
        }
        
#if !os(visionOS)
        // 원래 없음
        @inline(always)
        func asMixedViewHierarchy() -> DisplayList.ViewUpdater.Platform.Encoding {
            return DisplayList.ViewUpdater.Platform.Encoding(rawValue: rawValue | 0x4)
        }
#endif
    }
}

extension DisplayList.ViewUpdater.ViewCache {
    mutating func update(
        item: DisplayList.Item,
        platform: DisplayList.ViewUpdater.Platform,
        state: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
        tag: DisplayList.ViewUpdater.ViewCache.Tag,
        in id: DisplayList.ViewUpdater.ViewInfo.ID
    ) -> DisplayList.ViewUpdater.ViewCache.Result {
        /*
         self -> x20 -> sp + 0x68
         return pointer -> x8 -> sp + 0x40
         item -> x0 -> x19
         platform -> x1 -> x27
         state -> x2 -> x26
         tag -> w3 -> sp + 0x60
         id -> x4 -> sp + 0xc0
         */
        // x29 - 0xd0
        let item_1 = item
        
        // <+136>
        // sp + 0x3c
        let system = platform.system
        // sp + 0x578
        let identity_1 = item.identity
        let indexID = index.id
        
        // <+156>
        let key = DisplayList.ViewUpdater.ViewCache.Key(id: indexID, system: PlatformViewDefinition.System(base: system), tag: tag)
        
        if let viewInfo = map[key] {
            // <+204>
            // viewInfo -> sp + 0x170
            // viewInfo_2 -> sp + 0x350
            var viewInfo_2 = viewInfo
            
            // <+304>
            let cacheSeed = self.cacheSeed
            guard viewInfo.cacheSeed != cacheSeed else {
                // <+4568>
                let description = currentList.minimalDescription
                
                // <+4848>
                let kind = viewInfo.state.kind
                
                // <+4952>
                unsafe os_log(
                    .error,
                    log: Log.internalErrorsLog,
                    "repeated view: %u, %u, %u, %u, %s, %s",
                    indexID.identity.value,
                    indexID.serial,
                    indexID.archiveIdentity.value,
                    indexID.archiveSerial,
                    String(describing: kind),
                    description
                )
                
                // <+5476>
                MySwiftUICore.preconditionFailure("repeated view: #\(indexID.identity.value), \(indexID.serial), #\(indexID.archiveIdentity.value), \(indexID.archiveSerial), \(kind), \(description)")
            }
            
            // <+328>
            // sp + 0x3dc
            viewInfo_2.cacheSeed = cacheSeed
            
            if viewInfo.isRemoved {
                // <+348>
                // sp + 0x3e0
                viewInfo_2.isRemoved = false
                // <+364>
                self.removed.remove(key)
            }
            
            // <+712>
            // sp + 0x490
            let viewInfo_3 = viewInfo_2
            
            // <+760>
            // seeds.item -> w22 (sp + 0x4f8)
            let seeds = viewInfo_3.seeds
            
            // <+764>
            // x19 (sp + 0x4f0)
            let parentID = viewInfo_3.parentID
            
            // <+772>
            // sp + 0x3f0
            let viewInfo_4 = viewInfo_3
            // x20 -> sp + 0x78 -> x22
            let oldView = viewInfo_4.view
            _ = consume viewInfo_4
            
            // <+796>
            // map -> sp + 0x3f0
            // self -> x23
            
            // <+836>
            self.map[key] = viewInfo_3
            
            // <+848>
            // version -> x26
            // flag -> w25
            
            var flag: Bool
            if seeds.item == DisplayList.Seed(item_1.version) {
                // <+896>
                flag = unsafe viewInfo_3.nextUpdate <= state.pointee.globals.pointee.time
                // <+920>
                // sp + 0x3e8
                viewInfo_2.nextUpdate = .infinity
            } else {
                // <+948>
                viewInfo_2.nextUpdate = .infinity
                flag = true
            }
            
            if parentID != id {
                // <+968>
                // sp + 0x3b0
                viewInfo_2.parentID = id
                
                // <+976>
                // x20 -> sp + 0x3b8
                viewInfo_2.seeds.invalidate()
            }
            
            // <+1000>
            switch tag {
            case .item:
                // <+1096>
                // sp + 0x2b0
                let platform_3 = platform
                let index = self.index
                
                // <+1100>
                // sp + 0x3f0
                let item_2 = item
                
                // <+1132>
                unsafe platform_3.updateItemView(&viewInfo_2, index: index, item: item_2, state: state)
            case .inherited:
                // <+1012>
                // x27
                var targetPlatform = platform
                
                if platform.encoding.mixedViewHierarchy {
                    if unsafe !state.pointee.properties.contains(.mayNotInsertCALayers) {
                        // <+1032>
                        // inlined
                        let features = item_1.features
                        if !features.contains(.platformViews) {
                            // <+2680>
                            targetPlatform = .caLayer
                        }
                    }
                }
                
                // <+2704>
                if viewInfo_3.platform != targetPlatform {
                    viewInfo_2 = DisplayList.ViewUpdater.ViewInfo(platform: targetPlatform, kind: .inherited)
                }
                
                // <+2744>
                let copy = viewInfo_2.platform
                
                // <+2808>
                unsafe copy.updateState(
                    &viewInfo_2,
                    item: item,
                    size: item_1.frame.size,
                    state: state
                )
            }
            
            // <+2812>
            if !viewInfo_2.isInvalid {
                // <+2828>
                // sp + 0x3b8
                viewInfo_2.seeds.item = DisplayList.Seed(item_1.version)
            }
            
            // <+2864>
            if viewInfo_2.view !== oldView {
                // <+2876>
                unsafe self.reverseMap.removeValue(
                    forKey: unsafeBitCast(oldView, to: OpaquePointer.self)
                )
                
                // <+2896>
                // w27
                let oldSystem = viewInfo_3.platform.system
                CoreViewRemoveFromSuperview(oldSystem, oldView)
                
                for i in (0..<Int(CoreViewSubviewsCount(oldSystem, oldView))).reversed() {
                    // sp + 0xd0
                    var systemOut = oldSystem
                    
                    guard let subview = unsafe CoreViewSubviewAtIndex(
                        oldSystem,
                        oldView,
                        i,
                        &systemOut
                    ) else {
                        continue
                    }
                    
                    if systemOut != oldSystem {
                        // <+3844>
                        _ = DisplayList.ViewUpdater.Platform.caLayer
                        // <+3180>
                    }
                    
                    // <+3180>
                    guard let key = unsafe self.reverseMap[unsafeBitCast(subview as AnyObject, to: OpaquePointer.self)] else {
                        continue
                    }
                    
                    var viewInfo = self.map[key]!
                    
                    guard !viewInfo.isRemoved else {
                        continue
                    }
                    
                    // <+3512>
                    viewInfo.isRemoved = true
                    self.map[key] = viewInfo
                    
                    // <+4056>
                    self.removed.insert(key)
                }
                
                // <+4108>
                unsafe self.reverseMap[unsafeBitCast(viewInfo_2.view, to: OpaquePointer.self)] = key
                
                if (indexID.archiveIdentity.value == 0) && (identity_1.value != 0) {
                    viewInfo_2.layer.mySwiftUI_displayListID = Int(identity_1.value)
                }
                
                // <+4188>
                flag = true
            }
            
            // <+4192>
            // sp + 0x3f0
            let viewInfo_5 = viewInfo_2
            
            // <+4280>
            // self -> x28
            self.map[key] = viewInfo_5
            
            // <+4332>
            let result = DisplayList.ViewUpdater.ViewCache.Result(
                platform: viewInfo_2.platform,
                view: viewInfo_5.view,
                container: viewInfo_5.container,
                id: viewInfo_5.id,
                key: DisplayList.ViewUpdater.ViewCache.Key(
                    id: indexID,
                    system: PlatformViewDefinition.System(base: system),
                    tag: tag
                ),
                changed: flag,
                isValid: !viewInfo_5.isInvalid,
                nextUpdate: viewInfo_5.nextUpdate
            )
            
            return result
        }
        
        // <+400>
        let disableActions = CATransaction.disableActions()
        CATransaction.setDisableActions(true)
        let identity_2: _DisplayList_Identity
        // sp + 0x3f0
        var viewInfo: DisplayList.ViewUpdater.ViewInfo
        
        // <+436>
        switch tag {
        case .item:
            // <+528>
            // copy_2 -> sp + 0x490, platform -> sp + 0x350
            let copy_2 = item
            let index_1 = index
            
            // <+588>
            viewInfo = unsafe platform._makeItemView(item: copy_2, state: state)
            
            // <+608>
            let index_2 = index_1
            
            unsafe platform.updateItemView(&viewInfo, index: index_2, item: copy_2, state: state)
            identity_2 = index_1.archiveIdentity
        case .inherited:
            // <+448>
            var targetPlatform = platform
            
            if platform.encoding.mixedViewHierarchy {
                if unsafe !state.pointee.properties.contains(.mayNotInsertCALayers) {
                    let features = item_1.features
                    if !features.contains(.platformViews) {
                        targetPlatform = .caLayer
                    }
                }
            }
            
            viewInfo = DisplayList.ViewUpdater.ViewInfo(platform: targetPlatform, kind: .inherited)
            
            let copy = viewInfo.platform
            unsafe copy.updateState(
                &viewInfo,
                item: item,
                size: item_1.frame.size,
                state: state
            )
            
            // <+2016>
            identity_2 = indexID.archiveIdentity
        }
        
        // sp + 0x3f0
        let platform_2 = viewInfo.platform
        let nextUpdate = viewInfo.nextUpdate
        
        // <+2024>
        CATransaction.setDisableActions(disableActions)
        
        var viewInfo_2 = viewInfo
        // <+2036>
        viewInfo_2.parentID = id
        // <+2040>
        viewInfo_2.seeds.item = DisplayList.Seed(item_1.version)
        // <+2084>
        viewInfo_2.cacheSeed = self.cacheSeed
        
        // <+2136>
        // x21 (sp + 0x4a8)
        let container = viewInfo_2.container
        
        // <+2192>
        let mapKey = DisplayList.ViewUpdater.ViewCache.Key(
            id: indexID,
            system: PlatformViewDefinition.System(base: system),
            tag: tag
        )
        
        // <+2208>
        map[key] = viewInfo_2
        
        // <+2248>
        // x19
        let reverseMapKey = unsafe OpaquePointer(Unmanaged.passUnretained(viewInfo_2.view).toOpaque())
        
        if let oldKey = unsafe reverseMap[reverseMapKey] {
            // <+2272>
            map.removeValue(forKey: oldKey)
        }
        
        // <+2328>
        unsafe reverseMap[reverseMapKey] = mapKey
        
        // <+2380>
        if (identity_2.value == 0), (identity_1.value != 0) {
            // <+2392>
            viewInfo_2.layer.mySwiftUI_displayListID = Int(identity_1.value)
        }
        
        // <+2404>
        // w22
        let isInvalid = viewInfo_2.isInvalid
        
        // <+2400>
        // x20
        let viewID = viewInfo_2.id
        
        // <+2408>
        let result = DisplayList.ViewUpdater.ViewCache.Result(
            platform: platform_2,
            view: viewInfo_2.view,
            container: container,
            id: viewID,
            key: mapKey,
            changed: true,
            isValid: !isInvalid,
            nextUpdate: nextUpdate
        )
        
        return result
    }
    
    mutating func updateAsync(
        oldItem: DisplayList.Item,
        oldState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
        newItem: DisplayList.Item,
        newState: UnsafePointer<DisplayList.ViewUpdater.Model.State>,
        tag: DisplayList.ViewUpdater.ViewCache.Tag,
        platform: DisplayList.ViewUpdater.Platform
    ) -> DisplayList.ViewUpdater.ViewCache.AsyncResult? {
        /*
         oldItem -> x0
         oldState -> x1
         newItem -> x2 -> x23
         newState -> x3
         tag -> x4
         platform -> x5
         */
        let id = self.index.id
        
        guard
            oldItem.identity == newItem.identity,
            let viewInfo = self.map[DisplayList.ViewUpdater.ViewCache.Key(id: id, system: PlatformViewDefinition.System(base: platform.system), tag: tag)]
                else {
            return nil
        }
        
        /*
         self -> x20 -> x24
         tag -> x4 -> x21
         oldState -> x1 -> x27
         newState -> x3 -> x26
         oldItem -> x0 -> x22
         */
        // sp + 0x28
        let oldVersion = oldItem.version
        // sp + 0x20
        let newVersion = newItem.version
        // viewInfo -> sp + 0x70
        // sp + 0x110
        var copy_1 = viewInfo
        
        // <+296>
        // w22
        let isInvalid = viewInfo.isInvalid
        var viewInfoChanged = false
        
        let result: Bool = withUnsafeMutablePointer(to: &self) { pointer in
            // $s7SwiftUI11DisplayListV11ViewUpdaterC0E5CacheV11updateAsync7oldItem0J5State03newK00mL03tag8platformAG0I6ResultVSgAC0K0V_SPyAE5ModelO0L0VGAsxG3TagOAE8PlatformVtFSbSpyAGGXEfU_
            var layer = unsafe DisplayList.ViewUpdater.AsyncLayer(
                layer: viewInfo.layer,
                cache: pointer,
                kind: viewInfo.state.kind,
                flags: viewInfo.state.flags,
                nextUpdate: .infinity,
                isInvalid: isInvalid
            )
            
            switch tag {
            case .item:
                // <+528>
                // sp + 0x30
                let copy_2 = unsafe pointer.pointee.index
                // sp + 0x250
                let copy_3 = oldItem
                // x29 - 0xe0
                var copy_4 = newItem
                copy_4.identity = oldItem.identity
                // sp + 0x1b0
                let _ = viewInfo
                
                let result = unsafe copy_1.platform.updateItemViewAsync(
                    layer: &layer,
                    index: copy_2,
                    oldItem: copy_3,
                    oldState: oldState,
                    newItem: copy_4,
                    newState: newState
                )
                
                guard result else {
                    return false
                }
            case .inherited:
                // <+332>
                // sp + 0x30
                let copy_2 = copy_1.platform
                // sp + 0x250
                let copy_3 = oldItem
                // x29 - 0xe0
                var copy_4 = newItem
                copy_4.identity = oldItem.identity
                // sp + 0x1b0
                let _ = viewInfo
                
                let result = unsafe copy_2.updateStateAsync(
                    layer: &layer,
                    oldItem: copy_3,
                    oldSize: oldItem.frame.size,
                    oldState: oldState,
                    newItem: copy_4,
                    newSize: newItem.frame.size,
                    newState: newState
                )
                
                guard result else {
                    return false
                }
            }
            
            viewInfoChanged = !(isInvalid == layer.isInvalid && viewInfo.nextUpdate == layer.nextUpdate)
            copy_1.isInvalid = layer.isInvalid
            copy_1.nextUpdate = layer.nextUpdate
            
            return true
        }
        
        guard result else {
            return nil
        }
        
        if viewInfoChanged {
            self.map[DisplayList.ViewUpdater.ViewCache.Key(id: id, system: PlatformViewDefinition.System(base: platform.system), tag: tag)] = copy_1
            // <+940>
        }
        
        // <+940>
        return DisplayList.ViewUpdater.ViewCache.AsyncResult(
            viewID: viewInfo.id,
            indexID: id,
            system: PlatformViewDefinition.System(base: platform.system),
            tag: tag,
            changed: oldVersion != newVersion,
            isValid: !copy_1.isInvalid,
            nextUpdate: copy_1.nextUpdate
        )
    }
}

extension DisplayList.ViewUpdater.Platform {
    @_spi(Internal) public enum SeparationReason : String, Hashable {
        case separatedState = "SwiftUI.SeparatedState"
        case linkEnabled = "SwiftUI.LinkEnabled"
        case affine3D = "SwiftUI.Transform3D"
        case separatedMask = "SwiftUI.SeparatedMask"
    }
}
