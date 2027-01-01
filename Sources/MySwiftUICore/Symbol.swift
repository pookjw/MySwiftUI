// FE3FF33C1D9A704A22DF5519034B23F2

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct SymbolRenderingMode : Sendable {
    public static let monochrome = SymbolRenderingMode(storage: .monochrome)
    public static let multicolor = SymbolRenderingMode(storage: .multicolor)
    public static let hierarchical = SymbolRenderingMode(storage: .hierarchical)
    public static let palette = SymbolRenderingMode(storage: .palette)
    static let preferred = SymbolRenderingMode(storage: .preferred)
    static let preferredIfEnabled: SymbolRenderingMode? = isLinkedOnOrAfter(.v4) ? SymbolRenderingMode(storage: .preferred) : nil
    static let hierarchicalUnlessSlashed = SymbolRenderingMode(storage: .hierarchicalUnlessSlashed)
    static let hierarchicalSlashBadge = SymbolRenderingMode(storage: .hierarchicalSlashBadge)
    static let paletteSlashBadge = SymbolRenderingMode(storage: .paletteSlashBadge)
    
    private(set) var storage: SymbolRenderingMode.Storage
}

extension SymbolRenderingMode {
    enum Storage : Equatable, Hashable, Codable {
        case monochrome
        case multicolor
        case hierarchical
        case palette
        case preferred
        case hierarchicalUnlessSlashed
        case hierarchicalSlashBadge
        case paletteSlashBadge
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
public struct SymbolVariableValueMode : Equatable, Sendable {
    public static let color: SymbolVariableValueMode = { assertUnimplemented() }()
    public static let draw: SymbolVariableValueMode = { assertUnimplemented() }()
    
    public static func == (a: SymbolVariableValueMode, b: SymbolVariableValueMode) -> Bool {
        assertUnimplemented()
    }
    
    private var storage: SymbolVariableValueMode.Storage
}

extension SymbolVariableValueMode {
    enum Storage : Equatable, Hashable, Codable {
        case color
        case draw
    }
}

@available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, visionOS 26.0, *)
public struct SymbolColorRenderingMode : Equatable, Sendable {
    public static let flat: SymbolColorRenderingMode = { assertUnimplemented() }()
    public static let gradient: SymbolColorRenderingMode = { assertUnimplemented() }()
    
    public static func == (a: SymbolColorRenderingMode, b: SymbolColorRenderingMode) -> Bool {
        assertUnimplemented()
    }
    
    private var storage: SymbolColorRenderingMode.Storage
}

extension SymbolColorRenderingMode {
    enum Storage : Equatable, Hashable, Codable {
        case flat
        case gradient
    }
}

struct SymbolRenderingOptions : Equatable, Codable {
    var renderingMode: SymbolRenderingMode? // 0x0
    private(set) var variableValueMode: SymbolVariableValueMode? // 0x1
    private(set) var colorMode: SymbolColorRenderingMode? // 0x2
    
    @inline(always) // 원래 없음
    init(renderingMode: SymbolRenderingMode?, variableValueMode: SymbolVariableValueMode?, colorMode: SymbolColorRenderingMode?) {
        self.renderingMode = renderingMode
        self.variableValueMode = variableValueMode
        self.colorMode = colorMode
    }
    
    static func == (a: SymbolRenderingOptions, b: SymbolRenderingOptions) -> Bool {
        assertUnimplemented()
    }
    
    init(from decoder: any Decoder) throws {
        assertUnimplemented()
    }
    
    func encode(to encoder: any Encoder) throws {
        assertUnimplemented()
    }
}

extension EnvironmentValues {
    var symbolRenderingOptions: SymbolRenderingOptions {
        get {
            return self[SymbolRenderingOptionsKey.self]
        }
        set {
            self[SymbolRenderingOptionsKey.self] = newValue
        }
    }
}

fileprivate struct SymbolRenderingOptionsKey : EnvironmentKey {
    static var defaultValue: SymbolRenderingOptions {
        return SymbolRenderingOptions(renderingMode: nil, variableValueMode: nil, colorMode: nil)
    }
}
