// F37E3733E490AA5E3BDC045E3D34D9F8
package import CoreGraphics
internal import _MySwiftUICoreShims
private import _QuartzCorePrivate
internal import QuartzCore
package import Spatial
internal import AttributeGraph
package import RenderBox

@_spi(Internal) public struct DisplayList : Equatable, @unchecked Sendable {
    package private(set) var items: [DisplayList.Item] // 0x0
    package var features: DisplayList.Features // 0x8
    package var properties: DisplayList.Properties // 0xc
    
    package init() {
        items = []
        features = []
        properties = []
    }
    
    package init(_ item: DisplayList.Item) {
        // x29 = sp + 0xe0
        // x22 = sp + 0x60
        /*
         item = x20 / sp + 0x60
         x19 = return pointer
         */
        
        switch item.value {
        case .empty:
            items = []
            features = []
            properties = []
        default:
            items = [item]
            features = item.features
            properties = item.properties
        }
    }
    
    init(_ items: [DisplayList.Item]) {
        self.items = items
        
        self.features = []
        self.properties = []
        
        for item in items {
            self.features.formUnion(item.features)
            self.properties.formUnion(item.properties)
        }
    }
    
    package mutating func append(_ item: DisplayList.Item) {
        if case .empty = item.value {
            return
        }
        self.items.append(item)
        self.features.formUnion(item.features)
        self.properties.formUnion(item.properties)
    }
    
    package mutating func append(contentsOf other: DisplayList) {
        for otherItem in other.items {
            append(otherItem)
        }
    }
    
    package var isEmpty: Bool {
        return items.isEmpty
    }
    
    mutating func transform(_ block: (inout DisplayList.Item) -> Void) {
        self.features = []
        self.properties = []
        
        for index in self.items.indices {
            block(&self.items[index])
            self.features.formUnion(self.items[index].features)
            self.properties.formUnion(self.items[index].properties)
        }
    }
    
    mutating func translate(by size: CGSize, version: DisplayList.Version) {
        for index in self.items.indices {
            var origin = self.items[index].frame.origin
            origin.x = size.width + origin.x
            origin.y = size.height + origin.y
            self.items[index].frame.origin = origin
            
            self.items[index].version = max(version, self.items[index].version)
        }
    }
}

extension DisplayList : CustomStringConvertible {
    @_spi(Internal) public var description: String {
        assertUnimplemented()
    }
}

extension DisplayList : ProtobufEncodableMessage, ProtobufDecodableMessage {
    package func encode(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
    
    package init(from decoder: inout ProtobufDecoder) throws {
        assertUnimplemented()
    }
}

extension DisplayList {
    package struct Item : Equatable, ProtobufEncodableMessage, ProtobufDecodableMessage {
        package static func == (lhs: DisplayList.Item, rhs: DisplayList.Item) -> Bool {
            return (lhs.identity == rhs.identity) && (lhs.version == rhs.version)
        }
        
        var frame: CGRect // 0x0
        var version: DisplayList.Version // 0x20
        var value: DisplayList.Item.Value // 0x28
        var identity: _DisplayList_Identity // 0x48
        
        var position: CGPoint {
            return frame.origin
        }
        
        var size: CGSize {
            return frame.size
        }
        
        package init(_ value: DisplayList.Item.Value, frame: CGRect, identity: _DisplayList_Identity, version: DisplayList.Version) {
            self.frame = frame
            self.value = value
            self.identity = identity
            self.version = version
        }
        
        package func encode(to encoder: inout ProtobufEncoder) throws {
            assertUnimplemented()
        }
        
        package init(from decoder: inout ProtobufDecoder) throws {
            assertUnimplemented()
        }
        
        var features: DisplayList.Features {
            switch value {
            case .content(let content):
                // <+60>
                switch content.value {
                case .sdfMask(let displayList, _): // 0x6
                    // <+908>
                    return displayList.features
                case .platformView(let factory): // 0x8
                    // <+948>
                    return factory.features.union(.platformViews)
                case .text(let text, _): // 0xa
                    // <+96>
                    if
                        let storage = text.text.storage,
                        storage.isDynamic,
                        text.text.archiveOptions.isArchived
                    {
                        return .dynamicContent
                    } else {
                        return []
                    }
                case .flattened(let displayList, _, _): // 0xb
                    // <+476>
                    return displayList.features.union(.flattened)
                case .view(_): // 0xd
                    // <+936>
                    return .views
                case .placeholder(_): // 0xe
                    // <+920>
                    return .views
                default:
                    // <+1128>
                    return []
                }
            case .effect(let effect, let displayList):
                // <+356>
                return effect.features.union(displayList.features)
            case .states(let states):
                // <+328>
                return states.reduce([.states]) { partialResult, incoming in
                    partialResult.union(incoming.1.features)
                }
            case .empty:
                // <+1128>
                return []
            }
        }
        
        var properties: DisplayList.Properties {
            switch value {
            case .content(let content):
                // <+52>
                switch content.value {
                case .sdfMask(_, _):
                    // <+72>
                    assertUnimplemented()
                case .flattened(_, _, _):
                    // <+72>
                    assertUnimplemented()
                default:
                    // <+120>
                    return []
                }
            case .effect(let effect, let displayList):
                // <+132>
                switch effect {
                case .properties(let properties):
                    // <+436>
                    return displayList.properties.union(properties)
                case .mask(_, _):
                    // <+384>
                    assertUnimplemented()
                case .interpolatorLayer(let group, _):
                    // <+176>
                    return displayList.properties.union(group.properties)
                default:
                    return displayList.properties
                }
            case .states(_):
                // <+92>
                assertUnimplemented()
            case .empty:
                // <+120>
                return []
            }
        }
        
        func nextUpdate(after time: Time) -> Time {
            assertUnimplemented()
        }
        
        func forEachIdentity(_: (_DisplayList_Identity, inout Bool) -> Void) -> Bool {
            assertUnimplemented()
        }
        
        func forEachRBDisplayList(_: (any RBDisplayListContents) -> Void) {
            assertUnimplemented()
        }
        
        package mutating func canonicalize(options: DisplayList.Options = .defaultValue) {
            /*
             options = w26
             self -> x20 -> x22
             self.value -> x21
             self.value case -> x24
             */
            guard !options.contains(.disableCanonicalization) else {
                // <+4736>
                return
            }
            
            switch value {
            case .content(let content):
                // <+100>
                if frame.isEmpty {
                    // <+140>
                    assertUnimplemented()
                } else {
                    // <+3492>
                    switch content.value {
                    case .color(let colorView):
                        // <+3684>
                        if (colorView.color.base.linearRed == 0) &&
                            (colorView.color.base.linearGreen == 0) &&
                            (colorView.color.base.linearBlue == 0) &&
                            (colorView.color.base.opacity == 0)
                        {
                            // <+4600>
                            self.value = .empty
                        } else {
                            // <+3760>
                            // noop
                        }
                        
                        return
                    case .shape(let path, _, _):
                        // <+3560>
                        // inlined
                        if path.isEmpty {
                            self.value = .empty
                        }
                        
                        return
                    case .shadow(_, _):
                        // <+3608>
                        assertUnimplemented()
                    case .text(_, _):
                        assertUnimplemented()
                    case .flattened(_, _, _):
                        // <+3528>
                        assertUnimplemented()
                    default:
                        // <+3760>
                        // noop
                        return
                    }
                }
            case .effect(let effect, let displayList):
                // <+288>
                if !displayList.isEmpty || effect.features.contains(.required) {
                    // <+512>
                    switch effect {
                    case .backdropGroup(_):
                        // <+2632>
                        return
                    case .archive(_):
                        // <+2632>
                        return
                    case .properties(_):
                        // <+2632>
                        return
                    case .platformGroup(_):
                        // <+2632>
                        return
                    case .opacity(let opacity):
                        // <+1280>
                        if opacity >= 1 {
                            self.value = .effect(.identity, displayList)
                            self.canonicalizeIdentityEffect(list: displayList)
                            // <+4648>
                            // <+4656>
                        }
                        
                        if displayList.features.contains(.required) {
                            return
                        }
                        
                        // <+4692>
                        if opacity <= 0 {
                            self.value = .empty
                        }
                        return
                    case .blendMode(_):
                        // <+2632>
                        return
                    case .clip:
                        // <+1764>
                        assertUnimplemented()
                    case .mask(_, _):
                        // <+816>
                        assertUnimplemented()
                    case .sdfShape(_):
                        // <+2632>
                        return
                    case .transform(let transform):
                        // <+1408>
                        switch transform {
                        case .affine(_):
                            // <+2468>
                            assertUnimplemented()
                        case .affine3D(let transform):
                            // <+1524>
                            if transform.isIdentity {
                                // <+1640>
                                self.value = .effect(.identity, displayList)
                                self.canonicalizeIdentityEffect(list: displayList)
                                // <+4648>
                            } else {
                                // <+4648>
                            }
                        default:
                            // <+4648>
                            break
                        }
                        
                        return
                    case .filter(let filter):
                        // <+560>
                        if filter.isIdentity {
                            // <+672>
                            self.value = .effect(.identity, displayList)
                            self.canonicalizeIdentityEffect(list: displayList)
                            return
                        } else {
                            // <+2228>
                            if
                                let colorMatrix_1 = _ColorMatrix(filter, premultiplied: false),
                                displayList.items.count == 1
                            {
                                let item = displayList.items[0]
                                
                                if
                                    item.frame == CGRect(origin: .zero, size: self.size),
                                    case .effect(let effect, let displayList) = item.value,
                                    case .filter(let filter) = effect,
                                    let colorMatrix_2 = _ColorMatrix(filter, premultiplied: false)
                                {
                                    // <+5556>
                                    let colorMatrix_3 = colorMatrix_1 * colorMatrix_2
                                    self.value = .effect(.filter(.colorMatrix((colorMatrix_3, premultiplied: false))), displayList)
                                    return
                                } else {
                                    return
                                }
                            } else {
                                return
                            }
                        }
                    case .animation(_):
                        // <+2632>
                        return
                    case .contentTransition(_):
                        // <+2632>
                        return
                    case .view(_):
                        // <+2632>
                        return
                    case .accessibility(_):
                        // <+2632>
                        return
                    case .platform(_):
                        // <+1748>
                        self.canonicalizePlatformEffect(options: options)
                        return
                    case .state(_):
                        // <+2632>
                        assertUnimplemented()
                    case .interpolatorRoot(_, _, _):
                        // <+2632>
                        return
                    case .interpolatorLayer(_, _):
                        // <+2632>
                        return
                    case .interpolatorAnimation(_):
                        // <+2632>
                        return
                    case .identity:
                        // <+1132>
                        // <+1396>
                        self.canonicalizeIdentityEffect(list: displayList)
                        // <+4648>
                        if !displayList.features.contains(.required) {
                            // <+4660>
                            // effect의 case를 확인하지만 .identity는 아무것도 안함
                            // <+4720>
                        } else {
                            // <+4720>
                        }
                        
                        return
                    case .geometryGroup:
                        // <+2632>
                        return
                    case .compositingGroup:
                        // <+2632>
                        return
                    }
                } else {
                    assertUnimplemented()
                }
            default:
                // <+4736>
                return
            }
        }
        
        fileprivate mutating func canonicalizeIdentityEffect(list: DisplayList) {
            guard list.items.count == 1 else {
                return
            }
            
            let item = list.items[0]
            let itemFrame = item.frame
            let origin = itemFrame.origin + self.frame.origin
            self.frame = CGRect(origin: origin, size: itemFrame.size)
            self.version = max(self.version, item.version)
            
            let _ = item.value
            let identity = item.identity
            self.value = item.value
            
            if identity.value != 0 {
                self.identity = identity
            }
        }
        
        mutating func canonicalizePlatformEffect(options: DisplayList.Options) {
            guard
                !options.contains(.disableCanonicalization),
                case .effect(let effect, let displayList) = self.value,
                case .platform(let platform) = effect,
                displayList.items.count == 1,
                case .customHoverEffect(_) = platform
            else {
                return
            }
            
            // <+392>
            assertUnimplemented()
        }
        
        func matchesTopLevelStructure(of item: DisplayList.Item) -> Bool {
            /*
             self.value -> x24/x23/x26/x25
             item.value -> x22/x27/x21/x19
             */
            switch (self.value, item.value) {
            case (.content(let selfContent), .content(let itemContent)):
                // <+88>
                let selfTag = withUnsafePointer(to: selfContent.value) { pointer in
                    return unsafe TypeID(DisplayList.Content.Value.self)
                        .getEnumTag(pointer)
                }
                
                let itemTag = withUnsafePointer(to: itemContent.value) { pointer in
                    return unsafe TypeID(DisplayList.Content.Value.self)
                        .getEnumTag(pointer)
                }
                
                return selfTag == itemTag
            case (.effect(let selfEffect, _), .effect(let itemEffect, _)):
                // <+396>
                let selfTag = withUnsafePointer(to: selfEffect) { pointer in
                    return unsafe TypeID(DisplayList.Effect.self)
                        .getEnumTag(pointer)
                }
                
                let itemTag = withUnsafePointer(to: itemEffect) { pointer in
                    return unsafe TypeID(DisplayList.Effect.self)
                        .getEnumTag(pointer)
                }
                
                return selfTag == itemTag
            case (.states(let selfStates), .states(let itemStates)):
                // <+296>
                guard selfStates.count == itemStates.count else {
                    return false
                }
                
                // <+312>
                for index in selfStates.indices {
                    guard selfStates[index].0 == itemStates[index].0 else {
                        return false
                    }
                }
                
                return true
            case (.empty, .empty):
                // <+868>
                return true
            default:
                // <+728>
                return false
            }
        }
        
        fileprivate func opaqueContentPath() -> (Path, FillStyle)? {
            assertUnimplemented()
        }
        
        fileprivate func paint(in: CGRect) -> AnyResolvedPaint? {
            assertUnimplemented()
        }
        
        fileprivate func backdropFilter(size: CGSize) -> GraphicsFilter? {
            assertUnimplemented()
        }
        
        func composite(_: DisplayList.Item, above: Bool) {
            assertUnimplemented()
        }
        
        mutating func addDrawingGroup(contentSeed: DisplayList.Seed) {
            if case .empty = self.value {
                return
            }
            
            var extent = CGRect.null
            self.addExtent(to: &extent)
            
            let d8: CGFloat
            let d9: CGFloat
            let d10: CGFloat
            let d11: CGFloat
            do {
                let frame = (extent.isNull ? CGRect.zero : extent).integral
                d8 = frame.origin.x
                d9 = frame.origin.y
                d10 = frame.size.width
                d11 = frame.size.height
            }
            
            let copy = DisplayList.Item(
                self.value,
                frame: CGRect(origin: .zero, size: self.frame.size),
                identity: .none,
                version: self.version
            )
            
            var options = RasterizationOptions(allowedDynamicRange: nil)
            options.isAccelerated = true
            
            var d12 = self.frame.origin.x
            var d13 = self.frame.origin.y
            d12 = d8 - d12
            d13 = d9 - d13
            
            self.frame = CGRect(x: d8, y: d9, width: d10, height: d11)
            
            let newValue = DisplayList.Content.Value.flattened(
                DisplayList(copy),
                CGPoint(x: d12, y: d13),
                options
            )
            
            let content = DisplayList.Content(newValue, seed: contentSeed)
            
            self.value = .content(content)
        }
        
        mutating func addEffect(_ effect: DisplayList.Effect) {
            // sp + 0x98
            let copy = DisplayList.Item(
                self.value,
                frame: CGRect(origin: .zero, size: self.frame.size),
                identity: .none,
                version: self.version
            )
            
            switch self.value {
            case .content(let content):
                // <+188>
                let displayList = DisplayList(copy)
                
                // <+648>
                switch content.value {
                case .backdrop(_):
                    self.value = .effect(effect, displayList)
                    return
                case .color(_):
                    self.value = .effect(effect, displayList)
                    return
                case .chameleonColor(_):
                    self.value = .effect(effect, displayList)
                    return
                case .image(_):
                    self.value = .effect(effect, displayList)
                    return
                case .shape(_, _, _):
                    self.value = .effect(effect, displayList)
                    return
                case .sdfShape(_):
                    self.value = .effect(effect, displayList)
                    return
                case .sdfMask(_, _):
                    self.value = .effect(effect, displayList)
                    return
                case .shadow(_, _):
                    self.value = .effect(effect, displayList)
                    return
                case .platformView(_):
                    // <+1512>
                    assertUnimplemented()
                case .platformLayer(_):
                    self.value = .effect(effect, displayList)
                    return
                case .text(_, _):
                    // <+684>
                    assertUnimplemented()
                case .flattened(_, _, _):
                    // <+836>
                    self.value = .effect(effect, displayList)
                    return
                case .drawing:
                    // <+1420>
                    self.value = .effect(effect, displayList)
                    return
                case .view(_):
                    // <+1352>
                    self.value = .effect(effect, displayList)
                    return
                case .placeholder(_):
                    // <+1340>
                    self.value = .effect(effect, displayList)
                    return
                }
            case .effect(_, _): 
                // <+188>
                let displayList = DisplayList(copy)
                // <+288>
                self.value = .effect(effect, displayList)
            case .states(_):
                // <+188>
                let displayList = DisplayList(copy)
                // <+784>
                assertUnimplemented()
            case .empty:
                // <+96>
                self.value = .effect(effect, DisplayList())
                return
            }
        } 
        
        fileprivate func addExtent(to extent: inout CGRect) {
            /*
             extent -> x0 -> x19
             */
            var d9 = self.frame.origin.x
            var d8 = self.frame.origin.y
            
            switch self.value {
            case .content(let content):
                // <+80>
                switch content.value {
                case .shape(let path, _, _):
                    // <+108>
                    let d13 = d9
                    let d12 = d8
                    let boundingRect = path.boundingRect
                    var d10 = boundingRect.origin.x
                    var d11 = boundingRect.origin.y
                    d8 = boundingRect.size.width
                    d9 = boundingRect.size.height
                    
                    // <+2996>
                    let d4 = d13 + d10
                    let d5 = d12 + d11
                    let d6 = d8
                    let d7 = d9
                    do {
                        let rect = extent.union(CGRect(x: d4, y: d5, width: d6, height: d7))
                        d8 = rect.origin.x
                        d9 = rect.origin.y
                        d10 = rect.size.width
                        d11 = rect.size.height
                    }
                    
                    extent = CGRect(x: d8, y: d9, width: d10, height: d11)
                    return
                case .sdfShape(let shape):
                    // <+1052>
                    let sp0x70 = (d9, d8)
                    let boundingRect = shape.path.boundingRect
                    let d11 = boundingRect.origin.x
                    let d10 = boundingRect.origin.y
                    d9 = boundingRect.size.width
                    d8 = boundingRect.size.height
                    var d1 = shape.origin.y
                    var d0 = shape.origin.x
                    d0 = d11 - d0
                    d1 = d10 - d1
                    let d2 = sp0x70.0
                    let d4 = d2 + d0
                    d0 = sp0x70.1
                    let d5 = d0 + d1
                    let d6 = d9
                    let d7 = d8
                    extent = extent.union(CGRect(x: d4, y: d5, width: d6, height: d7))
                    return
                case .shadow(let path, let style):
                    // <+1596>
                    let d14 = style.radius
                    let d12 = style.offset.width
                    let d13 = style.offset.height
                    let w21 = style.kind
                    let sp0x78 = d8
                    let d15 = d9
                    let boundingRect = path.boundingRect
                    d8 = boundingRect.origin.x
                    d9 = boundingRect.origin.y
                    let d10 = boundingRect.size.width
                    let d11 = boundingRect.size.height
                    
                    // <+2820>
                    var d3: CGFloat = 0
                    var d0: CGFloat = -2.8
                    d0 = d14 * d0
                    var d1 = d0 + d13
                    var d2 = d0 + d12
                    let d4 = d0 - d13
                    let d5 = d0 - d12
                    
                    d0 = w21.contains(.inner) ? d3 : d1
                    d1 = w21.contains(.inner) ? d3 : d2
                    d2 = w21.contains(.inner) ? d3 : d4
                    d3 = w21.contains(.inner) ? d3 : d5
                    
                    let rect = CGRect(x: d8, y: d9, width: d10, height: d11)
                        .inset(by: EdgeInsets(top: d0, leading: d1, bottom: d2, trailing: d3))
                    
                    extent = extent
                        .union(
                            CGRect(
                                x: d15 + rect.origin.x,
                                y: sp0x78 + rect.origin.y,
                                width: rect.size.width,
                                height: rect.size.height
                            )
                        )
                    
                    return
                default:
                    // <+1664>
                    extent = extent.union(self.frame)
                    // <+3900>
                    return
                }
            case .effect(let effect, let list):
                // <+488>
                let nullRect = CGRect.null
                var d14 = nullRect.origin.x
                var d15 = nullRect.origin.y
                var sp0x80 = nullRect
                var sp0x58 = nullRect.size.height
                var sp0x60 = nullRect.size.width
                
                for item in list.items {
                    item.addExtent(to: &sp0x80)
                }
                
                var d13 = sp0x80.origin.x
                var d12 = sp0x80.origin.y
                var d11 = sp0x80.size.width
                var d10 = sp0x80.size.height
                
                // <+772>
                switch effect {
                case .clip(let path, _, let options):
                    // <+2396>
                    if options.contains(.inverse) {
                        // <+3832>
                    } else {
                        // <+3748>
                        let boundingRect = path.boundingRect
                        let d14 = boundingRect.origin.x
                        let d15 = boundingRect.origin.y
                        sp0x60 = boundingRect.size.width
                        sp0x58 = boundingRect.size.height
                        let intersection = CGRect(x: d13, y: d12, width: d11, height: d10)
                            .intersection(CGRect(x: d14, y: d15, width: sp0x60, height: sp0x58))
                        d13 = intersection.origin.x
                        d12 = intersection.origin.y
                        d11 = intersection.size.width
                        d10 = intersection.size.height
                        // <+3832>
                    }
                case .mask(let list, let options):
                    // <+896>
                    if options.contains(.inverse) {
                        // <+3832>
                    } else {
                        // <+904>
                        sp0x80 = CGRect(x: d14, y: d15, width: sp0x60, height: sp0x58)
                        
                        for item in list.items {
                            item.addExtent(to: &sp0x80)
                        }
                        
                        d14 = sp0x80.origin.x
                        d15 = sp0x80.origin.y
                        let d6 = sp0x80.size.width
                        let d7 = sp0x80.size.height
                        
                        // <+3788>
                        let intersection = CGRect(x: d13, y: d12, width: d11, height: d10)
                            .intersection(CGRect(x: d14, y: d15, width: d6, height: d7))
                        d13 = intersection.origin.x
                        d12 = intersection.origin.y
                        d11 = intersection.size.width
                        d10 = intersection.size.height
                        // <+3832>
                    }
                case .sdfShape(let shape):
                    // <+1808>
                    let sp0x28 = d13
                    let sp0x30 = d12
                    let sp0x38 = d11
                    let sp0x40 = d10
                    let sp0x70 = d9
                    let sp0x78 = d8
                    let sp0x10 = shape.origin.y
                    let sp0x18 = shape.origin.x
                    
                    if shape.path.elements.isEmpty {
                        // <+2656>
                        d10 = sp0x58
                        d11 = sp0x60
                    } else {
                        d10 = sp0x58
                        d11 = sp0x60
                        
                        for element in shape.path.elements {
                            let boundingRect = element.path.boundingRect
                            // <+2264>
                            // <+1916>
                            let union = CGRect(x: d14, y: d15, width: d11, height: d10)
                                .union(boundingRect)
                            d14 = union.origin.x
                            d15 = union.origin.y
                            d11 = union.size.width
                            d10 = union.size.height
                        }
                    }
                    
                    // <+2660>
                    let d0 = sp0x10
                    let d1 = sp0x18
                    let d4 = d14 - d1
                    let d5 = d15 - d0
                    let union = CGRect(x: sp0x28, y: sp0x30, width: sp0x38, height: sp0x40)
                        .union(CGRect(x: d4, y: d5, width: d11, height: d10))
                    d13 = union.origin.x
                    d12 = union.origin.y
                    d11 = union.size.width
                    d10 = union.size.height
                    d9 = sp0x70
                    d8 = sp0x78
                    // <+3832>
                case .transform(let transform):
                    // <+2284>
                    if case .affine(let transform) = transform {
                        let transformed = CGRect(x: d13, y: d12, width: d11, height: d10)
                            .applying(transform)
                        d13 = transformed.origin.x
                        d12 = transformed.origin.y
                        d11 = transformed.size.width
                        d10 = transformed.size.height
                        // <+3832>
                    } else {
                        // <+3832>
                    }
                case .filter(let filter):
                    // <+808>
                    let domain = filter.domainOfDefinition(for: CGRect(x: d13, y: d12, width: d11, height: d10))
                    d13 = domain.origin.x
                    d12 = domain.origin.y
                    d11 = domain.size.width
                    d10 = domain.size.height
                    // <+3832>
                default:
                    // <+3832>
                    break
                }
                
                // <+3832>
                extent = extent.union(
                    CGRect(x: d9 + d13, y: d8 + d12, width: d11, height: d10)
                )
                
                return
            case .states(let states):
                // <+172>
                let sp0x70 = d9
                let sp0x78 = d8
                let nullRect = CGRect.null
                var d10 = nullRect.origin.x
                var d11 = nullRect.origin.y
                d8 = nullRect.size.width
                let d12 = nullRect.size.height
                
                if states.isEmpty {
                    // <+720>
                    d9 = d8
                    d8 = d12
                    // <+728>
                } else {
                    d9 = d10
                    var d13 = d11
                    var d14 = d12
                    var d15 = d8
                    
                    for state in states {
                        // <+296>
                        var sp0x80 = CGRect(x: d10, y: d11, width: d8, height: d12)
                        
                        for item in state.1.items {
                            item.addExtent(to: &sp0x80)
                        }
                        
                        let union = CGRect(x: d9, y: d13, width: d15, height: d14)
                            .union(sp0x80)
                        d9 = union.origin.x
                        d13 = union.origin.y
                        d15 = union.size.width
                        d14 = union.size.height
                    }
                    
                    let tmp = d9
                    d8 = d14
                    d9 = d15
                    d11 = d13
                    d10 = tmp
                }
                
                // <+728>
                extent = extent.union(
                    CGRect(x: sp0x70 + d10, y: sp0x78 + d11, width: d9, height: d8)
                )
                
                return
            case .empty:
                // <+3900>
                return
            }
        }
        
        var isSeparatedMask: Bool {
            assertUnimplemented()
        }
        
        func canMergeWithPlatformState(state: DisplayList.ViewUpdater.Model.PlatformState) -> Bool {
            /*
             self -> x20
             state -> x0
             */
            // w22
            let separatedState = state.separatedState
            // w26 -> value.effect (effect case)
            // w27 -> value (case)
            
            if
                case .effect(let effect, _) = self.value,
                case .platformGroup(_) = effect,
                case .separated = separatedState
            {
                return false
            }
            
            // state -> x0 -> x19
            let d10 = state.zPosition
            // sp + 0x10
            let hoverEffectState = state.remoteEffects.hoverEffectState
            // w21
            let hitTestsAsOpaque = state.hitTestsAsOpaque
            /*
             x25 -> value + 0x0
             x20 -> value + 0x10
             */
            
            let flag_1: Bool // true -> <+336> / false -> <+456>
            if d10 == 0 && separatedState != .separated {
                // <+336>
                flag_1 = true
            } else if case .effect(let effect, let displayList) = value {
                // <+132>
                if displayList.items.count > 1 {
                    return false
                } else {
                    // <+144>
                    if case .transform(_) = effect {
                        if d10 != 0 {
                            // <+156>
                            assertUnimplemented()
                        } else {
                            // <+336>
                            flag_1 = true
                        }
                    } else {
                        // <+336>
                        flag_1 = true
                    }
                }
            } else {
                // <+456>
                flag_1 = false
            }
            
            if flag_1 {
                // <+336>
                if case .effect(let effect, let displayList) = value {
                    // <+344>
                    if hitTestsAsOpaque {
                        // <+348>
                        assertUnimplemented()
                    } else {
                        // <+456>
                    }
                } else {
                    // <+456>
                }
            }
            
            // <+456>
            // hitTestsAsOpaque -> w21 -> sp + 0xc
            // renderingTechnique -> w24 -> w21
            switch value {
            case .content(let content):
                // <+476>
                switch content.value {
                case .backdrop(_), .color(_), .chameleonColor(_):
                    // <+1008>
                    return true
                case .shape(let path, _, _):
                    // <+496>
                    // inlined
                    return hoverEffectState.canMerge(with: path)
                default:
                    // <+1124>
                    let result = hoverEffectState.anyLeafEffectsSatisfy { _ in
                        assertUnimplemented()
                    }
                    return !result
                }
            case .effect(let effect, _):
                // <+636>
                switch effect {
                case .clip:
                    // <+1016>
                    assertUnimplemented()
                case .platform(let effect):
                    // <+660>
                    switch effect {
                    case .separated(_):
                        return true
                    case .renderingTechnique(_):
                        return true
                    case .projectiveShadow(_):
                        return true
                    case .opaqueHitTestContainer(_):
                        return true
                    case .remoteEffects(_, _):
                        return true
                    case .customHoverEffect(let effect):
                        return effect.canMergeWithPlatformState(state: state)
                    case .serverResponderID(_):
                        return true
                    case .separatedModifier(_):
                        return true
                    case .identity:
                        return true
                    }
                default:
                    return true
                }
            default:
                // <+1008>
                return true
            }
        }
        
        func offset3D(by: Size3D) {
            assertUnimplemented()
        }
        
        func collectIdentities(container: inout [_DisplayList_Identity]) {
            assertUnimplemented()
        }
    }
    
    package struct Seed : Hashable {
        private(set) var value: UInt16
        
        package init() {
            value = 0
        }
        
        init(decodedValue: UInt16) {
            value = decodedValue
        }
        
        package init(_ version: DisplayList.Version) {
            var w9 = version.value
            if w9 == 0 {
                value = 0
            } else {
                var w10 = (w9 &>> 16)
                w10 = (w10 &+ (w10 &<< 5))
                w9 = (w10 ^ w9)
                w10 = 1
                w9 = (w10 | (w9 &<< 1))
                value = UInt16(truncatingIfNeeded: w9)
            }
        }
        
        mutating func invalidate() {
            guard value != 0 else {
                return
            }
            value = (~value | 1)
        }
        
        static var undefined: DisplayList.Seed {
            return DisplayList.Seed(decodedValue: 2)
        }
    }
}

extension DisplayList.Item {
    // *(int *)(base + 0x18) >> 30 -> enum case (0, 1, 2, 3)
    package enum Value {
        case content(DisplayList.Content)
        case effect(DisplayList.Effect, DisplayList)
        case states([(StrongHash, DisplayList)])
        case empty
    }
}

extension DisplayList {
    package struct Features : OptionSet {
        package static var required: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 0) }
        package static var animations: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 2) }
        package static var dynamicContent: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 3) }
        package static var interpolatorLayers: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 4) }
        package static var interpolatorRoots: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 5) }
        package static var stateEffects: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 6) }
        package static var states: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 7) }
        package static var entities: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 8) }
        package static var flattened: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 9) }
        package static var platformViews: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 10) }
        package static var views: DisplayList.Features { return DisplayList.Features(rawValue: 1 << 1) }
        
        package let rawValue: UInt16
        
        package init(rawValue: UInt16) {
            self.rawValue = rawValue
        }
    }
}

extension DisplayList {
    package struct Properties : OptionSet {
        package static var foregroundLayer: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 0) }
        package static var ignoresEvents: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 1) }
        package static var privacySensitive: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 2) }
        package static var archivesInteractiveControls: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 3) }
        package static var secondaryForegroundLayer: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 4) }
        package static var tertiaryForegroundLayer: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 5) }
        package static var quaternaryForegroundLayer: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 6) }
        package static var screencaptureProhibited: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 7) }
        package static var hiddenForReuse: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 8) }
        package static var mayNotInsertCALayers: DisplayList.Properties { return DisplayList.Properties(rawValue: 1 << 9) }
        
        
        package let rawValue: UInt32
        
        package init(rawValue: UInt32) {
            self.rawValue = rawValue
        }
    }
}

extension DisplayList {
    package struct Version : Comparable, Hashable {
        @safe nonisolated(unsafe) fileprivate static var lastValue: Int = 0
        
        package static func < (lhs : DisplayList.Version, rhs : DisplayList.Version) -> Bool {
            return lhs.value < rhs.value
        }
        
        package private(set) var value: Int
        
        package init() {
            self.value = 0
        }
        
        package init(decodedValue: Int) {
            DisplayList.Version.lastValue = max(DisplayList.Version.lastValue, decodedValue)
            self.value = decodedValue
        }
        
        package init(forUpdate: Void) {
            let value = DisplayList.Version.lastValue &+ 1
            DisplayList.Version.lastValue = value
            self.value = value
        }
        
        package mutating func combine(with other: DisplayList.Version) {
            self.value = max(other.value, self.value)
        }
    }
}

extension DisplayList {
    package enum Effect {
        indirect case backdropGroup(DisplayList.BackdropGroup)
        indirect case archive(DisplayList.ArchiveIDs?)
        case properties(DisplayList.Properties)
        indirect case platformGroup(any PlatformGroupFactory)
        case opacity(Float)
        case blendMode(GraphicsBlendMode)
        indirect case clip(Path, FillStyle, GraphicsContext.ClipOptions)
        indirect case mask(DisplayList, GraphicsContext.ClipOptions)
        indirect case sdfShape(SDFShape)
        indirect case transform(DisplayList.Transform)
        indirect case filter(GraphicsFilter)
        indirect case animation(any _DisplayList_AnyEffectAnimation)
        indirect case contentTransition(ContentTransition.State)
        indirect case view(_DisplayList_ViewFactory)
        indirect case accessibility(DisplayList.AccessibilityEffect)
        indirect case platform(DisplayList.PlatformEffect)
        indirect case state(StrongHash)
        indirect case interpolatorRoot(DisplayList.InterpolatorGroup, contentOrigin: CGPoint, SwiftOffset: CGSize)
        case interpolatorLayer(DisplayList.InterpolatorGroup, serial: UInt32)
        indirect case interpolatorAnimation(DisplayList.InterpolatorAnimation)
        case identity
        case geometryGroup
        case compositingGroup
        
        var features: DisplayList.Features {
            switch self {
            case .backdropGroup(_):
                // <+536>
                return []
            case .archive(_):
                // <+536>
                return []
            case .properties(let properties):
                // <+464>
                var features: DisplayList.Features = []
                
                if properties.contains(.privacySensitive) {
                    features.formUnion(.required)
                }
                
                if properties.contains(.mayNotInsertCALayers) {
                    features.formUnion(.platformViews)
                }
                
                return features
            case .platformGroup(let factory):
                // <+140>
                return factory.features.union(.platformViews)
            case .opacity(_):
                // <+536>
                return []
            case .blendMode(_):
                // <+536>
                return []
            case .clip:
                // <+536>
                return []
            case .mask(_, _):
                // <+488>
                assertUnimplemented()
            case .sdfShape(_):
                // <+536>
                return []
            case .transform(_):
                // <+536>
                return []
            case .filter(_):
                // <+536>
                return []
            case .animation(_):
                // <+240>
                assertUnimplemented()
            case .contentTransition(_):
                // <+536>
                return []
            case .view(_):
                // <+512>
                assertUnimplemented()
            case .accessibility(_):
                // <+536>
                assertUnimplemented()
            case .platform(let effect):
                // <+268>
                switch effect {
                case .separated(_):
                    // <+572>
                    assertUnimplemented()
                case .renderingTechnique(_):
                    // <+708>
                    return []
                case .projectiveShadow(_):
                    return []
                case .opaqueHitTestContainer(_):
                    // <+452>
                    return [.required]
                case .remoteEffects(_, _):
                    // <+452>
                    return [.required]
                case .customHoverEffect(_):
                    // <+452>
                    return [.required]
                case .serverResponderID(_):
                    // <+708>
                    return []
                case .separatedModifier(_):
                    // <+708>
                    return []
                case .identity:
                    // <+708>
                    return []
                }
            case .state(_):
                // <+500>
                assertUnimplemented()
            case .interpolatorRoot(_, _, _):
                assertUnimplemented()
                // <+524>
            case .interpolatorLayer(let group, _):
                // <+76>
                return group.features.union([.required, .interpolatorLayers])
            case .interpolatorAnimation(_):
                // <+536>
                return []
            case .identity:
                // <+536>
                return []
            case .geometryGroup:
                // <+536>
                return []
            case .compositingGroup:
                // <+536>
                return []
            }
        }
    }
    
    package enum AccessibilityEffect {
        case attachments([AccessibilityNodeAttachment])
        case representation(DisplayList)
    }
}

extension DisplayList {
    struct Index {
        var identity = _DisplayList_Identity(decodedValue: 0) // 0x0
        var serial: UInt32 = 0 // 0x4
        fileprivate(set) var archiveIdentity = _DisplayList_Identity(decodedValue: 0) // 0x8
        fileprivate(set) var archiveSerial: UInt32 = 0 // 0xc
        fileprivate var restored = DisplayList.Index.RestoreOptions(rawValue: 0) // 0x10
        
        init() {}
        
        var id: DisplayList.Index.ID {
            return DisplayList.Index.ID(identity: identity, serial: serial, archiveIdentity: archiveIdentity, archiveSerial: archiveSerial)
        }
        
        @discardableResult
        mutating func enter(identity: _DisplayList_Identity) -> DisplayList.Index {
            var old = self
            if identity.value != 0 {
                self.identity = identity
                self.serial = 0
                self.restored = .unknown0
            } else {
                old.serial &+= 1
                self.serial = old.serial
                self.restored = []
            }
            
            return old
        }
        
        mutating func leave(index: DisplayList.Index) {
            let restored = restored
            if restored.contains(.unknown2) || restored.contains(.unknown3) {
                let oldIdentity = identity
                let oldSerial = serial
                
                if restored.contains(.unknown2) {
                    // <+1792>
                    self.identity = archiveIdentity
                    self.serial = archiveSerial
                }
                
                if restored.contains([.unknown3]) {
                    // <+1804>
                    self.archiveIdentity = oldIdentity
                    self.archiveSerial = oldSerial
                }
            }
            
            if restored.contains(.unknown0) {
                // <+1812>
                self.identity = index.identity
                self.serial = index.serial
            }
            
            if restored.contains(.unknown1) {
                // <+1820>
                self.archiveIdentity = index.archiveIdentity
                self.archiveSerial = index.archiveSerial
            }
            
            self.restored = index.restored
        }
        
        mutating func skip(list: DisplayList) {
            assertUnimplemented()
        }
        
        mutating func skip(item: DisplayList.Item) {
            assertUnimplemented()
        }
        
        mutating func skip(effect: DisplayList.Effect) {
            assertUnimplemented()
        }
        
        mutating func updateArchive(entering: Bool) {
            assertUnimplemented()
        }
    }
}

extension DisplayList.Index {
    struct ID : Hashable {
        private(set) var identity: _DisplayList_Identity
        private(set) var serial: UInt32
        private(set) var archiveIdentity: _DisplayList_Identity
        private(set) var archiveSerial: UInt32
        
        init(identity: _DisplayList_Identity, serial: UInt32, archiveIdentity: _DisplayList_Identity, archiveSerial: UInt32) {
            self.identity = identity
            self.serial = serial
            self.archiveIdentity = archiveIdentity
            self.archiveSerial = archiveSerial
        }
    }
    
    fileprivate struct RestoreOptions : OptionSet {
        static let unknown0 = RestoreOptions(rawValue: 1 << 0)
        static let unknown1 = RestoreOptions(rawValue: 1 << 1)
        static let unknown2 = RestoreOptions(rawValue: 1 << 2)
        static let unknown3 = RestoreOptions(rawValue: 1 << 3)
        
        let rawValue: UInt8
    }
}

package protocol _DisplayList_AnyEffectAnimator {
    func evaluate(_ animation: _DisplayList_AnyEffectAnimation, at time: Time, size: CGSize) -> (DisplayList.Effect, finished: Bool)
}

struct _DisplayList_StableIdentity : Sendable {
    var hash: StrongHash
    var serial: UInt32
}

struct _DisplayList_StableIdentityMap : Sendable {
    private var map: [_DisplayList_Identity: _DisplayList_StableIdentity]
    
    subscript(_ identity: _DisplayList_Identity) -> _DisplayList_StableIdentity? {
        get {
            return self.map[identity]
        }
        set {
            self.map[identity] = newValue
        }
    }
}

protocol ViewRendererBase : AnyObject {
    var rootPlatform: DisplayList.ViewUpdater.Platform {
        get
    }
    
    var exportedObject: AnyObject? {
        get
    }
    
    func render(rootView: AnyObject, from displayList: DisplayList, time: Time, version: DisplayList.Version, maxVersion: DisplayList.Version, environment: DisplayList.ViewRenderer.Environment) -> Time
    
    func renderAsync(to displayList: DisplayList, time: Time, targetTimestamp: Time?, version: DisplayList.Version, maxVersion: DisplayList.Version) -> Time?
    
    func destroy(rootView: AnyObject)
    
    var viewCacheIsEmpty: Bool {
        get
    }
}

@safe nonisolated(unsafe) fileprivate var lastIdentity: UInt32 = 0

@_spi(Internal) public struct _DisplayList_Identity : Hashable, Codable, CustomStringConvertible, Sendable {
    package var value: UInt32
    
    package init() {
        let identity = (lastIdentity &+ 1)
        lastIdentity = identity
        self.value = identity
    }
    
    init(decodedValue: UInt32) {
        self.value = decodedValue
    }
    
    package static var none: _DisplayList_Identity {
        return _DisplayList_Identity(decodedValue: 0)
    }
    
    @_spi(Internal) public var description: String {
        assertUnimplemented()
    }
}

extension DisplayList {
    package struct Key : PreferenceKey {
        package static var _includesRemovedValues: Bool {
            return true
        }
        
        package static let defaultValue = DisplayList()
        
        package static func reduce(value: inout DisplayList, nextValue: () -> DisplayList) {
            value.append(contentsOf: nextValue())
        }
    }
    
    package struct PlatformViewCapabilities : OptionSet {
        static var mergesWithIgnoresEvents: DisplayList.PlatformViewCapabilities {
            return DisplayList.PlatformViewCapabilities(rawValue: 1 << 0)
        }
        
        package var rawValue: UInt8
        
        package init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension DisplayList {
    package struct Content {
        var value: DisplayList.Content.Value
        var seed: DisplayList.Seed
        
        package init(_ value: DisplayList.Content.Value, seed: DisplayList.Seed) {
            self.value = value
            self.seed = seed
        }
    }
}

extension DisplayList.Content {
    // >> 60
    package enum Value {
        indirect case backdrop(BackdropEffect)
        indirect case color(ColorView)
        indirect case chameleonColor(DisplayList.ChameleonColor)
        indirect case image(GraphicsImage)
        indirect case shape(Path, AnyResolvedPaint, FillStyle)
        indirect case sdfShape(SDFShape)
        indirect case sdfMask(DisplayList, Material.Layer.SDFLayer)
        indirect case shadow(Path, ResolvedShadowStyle)
        indirect case platformView(any PlatformViewFactory)
        indirect case platformLayer(any PlatformLayerFactory)
        indirect case text(StyledTextContentView, CGSize)
        indirect case flattened(DisplayList, CGPoint, RasterizationOptions)
        indirect case drawing(any RBDisplayListContents, CGPoint, RasterizationOptions)
        indirect case view(any _DisplayList_ViewFactory)
        case placeholder(id: _DisplayList_Identity)
    }
}

extension DisplayList {
    package struct Options : OptionSet, ViewInput {
        package let rawValue: UInt8
        
        package init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
        
        package static var defaultValue: DisplayList.Options {
            return DisplayList.Options(rawValue: 0)
        }
        
        static var disableCanonicalization: DisplayList.Options {
            return DisplayList.Options(rawValue: 1 << 0)
        }
    }
}

struct _DisplayList_StableIdentityScope : ViewInput, _ViewTraitKey {
    static let defaultValue = WeakAttribute<_DisplayList_StableIdentityScope>()
    
    let root: _DisplayList_StableIdentityRoot
    let hash: StrongHash
    var map: _DisplayList_StableIdentityMap
    var serial: UInt32
    
    mutating func pushIdentity(identity: _DisplayList_Identity) {
        map[identity] = makeIdentity()
    }
    
    mutating func pushIdentity() -> _DisplayList_Identity {
        assertUnimplemented()
    }
    
    mutating func makeIdentity() -> _DisplayList_StableIdentity {
        let serial = (serial &+ 1)
        self.serial = serial
        return _DisplayList_StableIdentity(hash: hash, serial: serial)
    }
}

final class _DisplayList_StableIdentityRoot {
    private var scopes: [WeakAttribute<_DisplayList_StableIdentityScope>]
    private var map: _DisplayList_StableIdentityMap?
    
    init() {
        self.scopes = []
        self.map = nil
    }
    
    subscript(_ identity: _DisplayList_Identity) -> _DisplayList_StableIdentity? {
        assertUnimplemented()
    }
}

extension _ViewInputs {
    func pushIdentity(_ identity: _DisplayList_Identity) {
        guard base.needsStableDisplayListIDs else {
            return
        }
        
        self[_DisplayList_StableIdentityScope.self].projectedValue!.value.pushIdentity(identity: identity)
    }
    
    package func pushIdentity() -> _DisplayList_Identity {
        guard base.needsStableDisplayListIDs else {
            return _DisplayList_Identity()
        }
        
        return self[_DisplayList_StableIdentityScope.self].projectedValue!.value.pushIdentity()
    }
}

extension DisplayList {
    package struct ChameleonColor {
        private(set) var fallback: Color.ResolvedHDR
        private var allowedDynamicRange: Image.DynamicRange
        private(set) var filters: [GraphicsFilter]
    }
    
    package struct ArchiveIDs {
        private var uuid: UUID
        private(set) var stableIDs: _DisplayList_StableIdentityMap
    }
    
    package struct BackdropGroup {
        private(set) var isEnabled: Bool
        private(set) var name: String?
    }
    
    package enum Transform {
        case affine(CGAffineTransform)
        case projection(ProjectionTransform)
        case affine3D(AffineTransform3D)
        case rotation(_RotationEffect.Data)
        case rotation3D(_Rotation3DEffect.Data)
    }
    
    package class InterpolatorGroup {
        final private(set) var maxDuration: Double // 0x10
        
        deinit {
            self.reset()
        }
        
        func reset() {
            // noop
        }
        
        func nextUpdate(after time: Time) -> Time {
            return .infinity
        }
        
        var isAnimating: Bool {
            return false
        }
        
        var features: DisplayList.Features {
            return []
        }
        
        var properties: DisplayList.Properties {
            return []
        }
        
        func update(contentSeed: DisplayList.Seed, transition: ContentTransition, animation: Animation?, listener: AnimationListener?, contentsScale: Float, rasterizationOptions: RasterizationOptions, supportsVFD: Bool) {
            // noop
        }
        
        func rewriteInterpolation(serial: UInt32, list: inout DisplayList, time: Attribute<Time>, frame: CGRect, contentOrigin: CGPoint, contentOffset: CGSize, version: DisplayList.Version) -> Bool {
            return false
        }
        
        init() {
            self.maxDuration = .infinity
        }
    }
    
    package enum PlatformEffect {
        case separated(SeparationProperties)
        case renderingTechnique(RenderingTechnique)
        case projectiveShadow(ProjectiveShadow?)
        case opaqueHitTestContainer(applyInPlace: Bool)
        case remoteEffects(RemoteEffectGroup.Resolved, version: DisplayList.Version)
        case customHoverEffect(HoverLeafEffect)
        case serverResponderID(UInt32)
        indirect case separatedModifier(_DisplayList_SeparatedItemModifier)
        case identity
    }
}

package protocol _DisplayList_AnyEffectAnimation: ProtobufDecodableMessage, ProtobufEncodableMessage {
    static var leafProtobufTag : CodableEffectAnimation.Tag? { get }
    func makeAnimator() -> any _DisplayList_AnyEffectAnimator
}

extension _DisplayList_AnyEffectAnimation {
    func encodeAnimation(to encoder: inout ProtobufEncoder) throws {
        assertUnimplemented()
    }
}

extension _DisplayList_StableIdentity : Decodable, Encodable {
    init(from decoder: any Decoder) throws {
        assertUnimplemented()
    }
    
    func encode(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
}

package struct CodableEffectAnimation {
    // TODO
}

package extension CodableEffectAnimation {
    struct Tag {
        let rawValue: UInt
    }
}
