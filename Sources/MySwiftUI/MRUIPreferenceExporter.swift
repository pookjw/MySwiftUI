// 65C0F9D39FBDD3C0855BE046B0435271
internal import MRUIKit
@_spi(Internal) private import MySwiftUICore
private import BaseBoard
private import UIKit

@MainActor final class MRUIPreferenceExporter {
    // $s7SwiftUI25MRUIBridgedPreferenceKeysO03allE0_WZ
    @safe static nonisolated(unsafe) let allKeys: [any MRUIBridgedPreferenceKey.Type] = [
        PreferredAnchoredPlaneKey.self,
        VideoPassthroughBrightnessKey.self,
        SystemDefinedSurroundingsEffectKey.self,
        UpperLimbsVisibilityKey.self,
        TintEffectKey.self,
        VolumeBaseplateVisibilityKey.self,
        DisplayContentModeKey.self,
        SupportedVolumeViewpointsKey.self
    ]
    
    weak var host: (any MRUIPreferenceHostProtocol)? = nil {
        didSet {
            guard let host else {
                return
            }
            
            for preference in self.exportedPreferences {
                preference.apply(to: host)
            }
        }
    }
    
    fileprivate var exportedPreferences: [any AnyExportedPreference]
    
    init() {
        self.host = nil
        var exportedPreferences: [any AnyExportedPreference] = MRUIPreferenceExporter
            .allKeys
            .compactMap { key in
                var visitor = ExportPreferenceVisitor()
                key.visitKey(&visitor)
                return visitor.exportedPreference
            }
        exportedPreferences.append(
            ExportedCustomPreferences(key: MRUICustomPreferencesKey.self, seed: .empty, values: [:])
        )
        self.exportedPreferences = exportedPreferences
    }
    
    // inlined from $s7SwiftUI14_UIHostingViewC04rootD0ACyxGx_tcfcTf4gn_n
    // 원래 없음
    @inlinable
    func addPreferences(to viewGraph: ViewGraph) {
        for preference in exportedPreferences {
            preference.addPreference(to: viewGraph)
        }
    }
    
    func preferencesDidChange(_ preferenceValues: PreferenceValues) {
        guard let host else {
            return
        }
        
        let snapshot = exportedPreferences
        
        for index in snapshot.indices {
            var preference = snapshot[index]
            preference.preferencesDidChange(preferenceValues)
            preference.apply(to: host)
            exportedPreferences[index] = preference
        }
    }
}

fileprivate protocol AnyExportedPreference {
    func addPreference(to graph: ViewGraph)
    @MainActor func apply(to host: any MRUIPreferenceHostProtocol)
    mutating func preferencesDidChange(_ values: PreferenceValues)
}

protocol MRUIBridgedPreferenceKey : HostPreferenceKey {
    associatedtype Value
    associatedtype BridgedValue : AnyObject
    
    static var bridgedKey: MRUIPreferenceKey<BridgedValue>.Type { get }
    static func bridgedValue(from value: Value) -> BridgedValue?
    static func value(from bridgedValue: BridgedValue?) -> Value
    static func animation(from value: Value) -> Animation?
}

extension MRUIBridgedPreferenceKey {
    static func visitKey<T : MRUIBridgedPreferenceKeyVisitor>(_ visitor: inout T) {
        visitor.visit(key: self)
    }
    
    static var anyBridgedKey: AnyObject.Type {
        return bridgedKey
    }
}

fileprivate struct ExportPreferenceVisitor : MRUIBridgedPreferenceKeyVisitor {
    var exportedPreference: (any AnyExportedPreference)?
    
    mutating func visit<T : MRUIBridgedPreferenceKey>(key: T.Type) {
        exportedPreference = ExportedPreference(key: key)
    }
}

protocol MRUIBridgedPreferenceKeyVisitor {
    mutating func visit<T : MRUIBridgedPreferenceKey>(key: T.Type)
}

fileprivate struct ExportedPreference<T : MRUIBridgedPreferenceKey>: AnyExportedPreference {
    let key: T.Type
    var value: T.Value
    var seed: VersionSeed = .empty
    var lastSeed: VersionSeed = .empty
    
    init(key: T.Type) {
        self.key = key
        self.value = T.defaultValue
    }
    
    func addPreference(to graph: ViewGraph) {
        graph.addPreference(key)
    }
    
    mutating func preferencesDidChange(_ values: PreferenceValues) {
        let value = values[key]
        let seed = value.seed
        let matches = self.seed.matches(seed)
        
        guard !matches else {
            return
        }
        
        self.lastSeed = self.seed
        self.seed = value.seed
        self.value = value.value
    }
    
    // _UIHostingView가 들어옴
    func apply(to host: any MRUIPreferenceHostProtocol) {
        guard !lastSeed.matches(seed) else {
            return
        }
        
        let animationSettings = T.animation(from: value)?.function.animationSettings
        
        UIView._animate(with: animationSettings) { [self] in
            host.setValue(key.bridgedValue(from: value), forPreferenceKey: key.bridgedKey)
        } completion: { _ in }
    }
}

fileprivate struct ExportedCustomPreferences : AnyExportedPreference {
    let key: MRUICustomPreferencesKey.Type
    var seed: VersionSeed
    var values: [AnyHashable: ExportedCustomPreferences.Value] // 0x18 (offset field)
    
    func addPreference(to graph: MySwiftUICore::ViewGraph) {
        graph.addPreference(MRUICustomPreferencesKey.self)
    }
    
    func apply(to host: any MRUIPreferenceHostProtocol) {
        /*
         self -> x20
         host -> x0 -> x29 - 0xb0
         */
        // <+252>
        guard !self.seed.matches(.empty) else {
            return
        }
        
        // self.values -> x28 -> x29 - 0xb8
        guard !values.isEmpty else {
            return
        }
        
        assertUnimplemented()
    }
    
    mutating func preferencesDidChange(_ values: PreferenceValues) {
        /*
         self -> x20 -> x27
         values -> x0 -> x20
         */
        // <+688>
        // x21
        let prefValue = values[MRUICustomPreferencesKey.self]
        
        guard !self.seed.matches(prefValue.seed) else {
            return
        }
        
        // <+788>
        self.seed = prefValue.seed
        // x29 - 0xa0
        let newValue = prefValue.value
        
        for (key, value) in newValue {
            self.values[key] = ExportedCustomPreferences.Value(value: value, seed: self.seed)
        }
        
        // <+2104>
        for (key, value) in self.values {
            if self.seed.matches(value.seed) {
                // <+2548>
            } else {
                // <+2624>
                self.values.removeValue(forKey: key)
            }
        }
    }
}

extension ExportedCustomPreferences {
    fileprivate struct Value {
        var value: Any?
        var seed: VersionSeed
    }
}
