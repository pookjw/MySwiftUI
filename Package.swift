// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "MySwiftUI",
    platforms: [
        .visionOS("26.5"),
        .macOS("26.5")
    ],
    products: [
        .library(
            name: "MySwiftUI",
            targets: [
                "MySwiftUI",
                "_StopwatchSupportShims",
                "_CompositorServices_MySwiftUI"
            ]
        ),
        .library(
            name: "MyRealityKit",
            targets: [
                "MyRealityFoundation",
                "MyRealityKit",
                "_MyRealityKit_MySwiftUI"
            ]
        ),
        .library(
            name: "Sample",
            targets: [
                "Sample"
            ]
        )
    ],
    traits: [
        .trait(name: "SwiftUICompatibility"),
        .trait(name: "RealityKitCompatibility"),
        .trait(name: "MyPreviewsMacrosWIP"),
        .`default`(
            enabledTraits: [
                "SwiftUICompatibility",
                "RealityKitCompatibility"
            ]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "604.0.0-latest")
    ],
    targets: [
        .target(
            name: "Sample",
            dependencies: [
                .byName(name: "MySwiftUI")
            ]
        ),
        .target(
            name: "MySwiftUI",
            dependencies: [
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "_MySwiftUIShims"),
                .byName(name: "BaseBoard"),
                .byName(name: "_QuartzCorePrivate"),
                .byName(name: "StopwatchSupport"),
                .byName(name: "CoreRE"),
                .byName(name: "RealitySimulationServices"),
                .byName(name: "_UIKitPrivate"),
                .byName(name: "_UIKitShims"),
                .byName(name: "MySwiftUICore"),
                .byName(name: "MRUIKit"),
                .byName(name: "DesignLibrary"),
                .byName(name: "_DesignLibraryShims"),
                .byName(name: "TCC"),
                .byName(name: "UIAccessibility"),
                .byName(name: "_SymbolsPrivate"),
                .byName(name: "FrontBoardServices"),
                .byName(name: "UIIntelligenceSupport"),
                .byName(name: "_AccessibilityPrivate"),
                .byName(name: "_Elegibility"),
                .byName(name: "_CoreServicesPrivate"),
                .byName(name: "BoardServices"),
                .byName(name: "_SwiftPrivate"),
                .byName(name: "UIKitServices"),
                .byName(name: "UserActivity"),
                .byName(name: "_MySwiftUIUtils"),
                .byName(name: "_RealityFoundationPrivate"),
                .byName(name: "RealitySystemSupport"),
                .byName(name: "FeatureFlags"),
                .byName(name: "MyRealityKit"),
                .byName(name: "MyPreviewsMacros", condition: .when(traits: ["MyPreviewsMacrosWIP"])),
                .byName(name: "CoreUI"),
                .byName(name: "SFSymbols"),
                .byName(name: "CoreSVG")
            ],
            swiftSettings: [
                .strictMemorySafety(),
                .enableExperimentalFeature("SymbolLinkageMarkers"),
//                .defaultIsolation(MainActor.self),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances"),
            ]
        ),
        .target(
            name: "MySwiftUICore",
            dependencies: [
                .byName(name: "_CoreGraphicsPrivate"),
                .byName(name: "_DarwinPrivate"),
                .byName(name: "_DyldPrivate"),
                .byName(name: "AttributeGraph"),
                .byName(name: "_KernPrivate"),
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "FeatureFlags"),
                .byName(name: "StopwatchSupport"),
                .byName(name: "RenderBox"),
                .byName(name: "_SwiftUIPrivate", condition: .when(traits: ["SwiftUICompatibility"])),
                .byName(name: "_ObservationPrivate"),
                .byName(name: "UIFoundation"),
                .byName(name: "_SwiftPrivate"),
                .byName(name: "_MySwiftUIUtils"),
                .byName(name: "CoreUI"),
                .byName(name: "_CoreTextPrivate"),
                .byName(name: "CoreMaterial"),
                .byName(name: "SFSymbols"),
                .byName(name: "CoreSVG")
            ],
            swiftSettings: [
                .strictMemorySafety(),
                .unsafeFlags([
                    "-Xfrontend",
                    "-enable-private-imports"
                ]),
//                .defaultIsolation(MainActor.self),
                .enableExperimentalFeature("Extern"),
//                .enableExperimentalFeature("CoroutineAccessors"),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances"),
            ],
            linkerSettings: [
                .linkedFramework("UIKit")
            ]
        ),
        .macro(
            name: "MyPreviewsMacros",
            dependencies: [
                .byName(name: "_MySwiftUIUtils"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax")
            ]
        ),
        .target(
            name: "MyRealityFoundation",
            dependencies: [
                .byName(name: "_MySwiftUIUtils"),
                .byName(
                    name: "_RealityFoundationPrivate",
                    condition: .when(
                        traits: [
                            "RealityKitCompatibility"
                        ]
                    )
                ),
                .byName(name: "RealityFusion")
            ],
            swiftSettings: [
                .strictMemorySafety()
//                .enableExperimentalFeature("ModuleInterfaceExportAs")
            ]
        ),
        .target(
            name: "MyRealityKit",
            dependencies: [
                .byName(name: "MyRealityFoundation"),
                .byName(name: "_MySwiftUIUtils"),
                .byName(name: "CoreRE"),
                .byName(name: "RealityFusion")
            ],
            swiftSettings: [
                .strictMemorySafety()
//                .enableExperimentalFeature("ModuleInterfaceExportAs")
            ]
        ),
        .target(
            name: "_MyRealityKit_MySwiftUI",
            dependencies: [
                .byName(name: "MyRealityKit"),
                .byName(name: "MySwiftUI"),
                .byName(name: "_MySwiftUIUtils"),
                .byName(name: "MRUIKit"),
                .byName(name: "CoreRE"),
                .byName(name: "_UIKitPrivate")
            ],
            swiftSettings: [
                .strictMemorySafety()
                /*
                 "-Xfrontend", "-enable-cross-import-overlays",
                 "-Xfrontend", "-Rcross-import",
                 "-Xfrontend", "-swift-module-cross-import",
                 "-Xfrontend", "MyRealityKit",
                 "-Xfrontend", "../Sources/MyRealityKit/MySwiftUI.swiftoverlay"
                 
                 ---
                 version: 1
                 modules:
                   - name: _MyRealityKit_MySwiftUI
                 */
//                .enableExperimentalFeature("ModuleInterfaceExportAs")
            ]
        ),
        .target(
            name: "_MySwiftUICoreShims",
            dependencies: [
                .byName(name: "RenderBox"),
                .byName(name: "BaseBoard"),
                .byName(name: "_UIKitPrivate"),
                .byName(name: "_DarwinPrivate"),
                .byName(name: "_QuartzCorePrivate"),
                .byName(name: "_FoundationPrivate"),
                .byName(name: "CoreEmoji")
            ],
            cSettings: [
                .unsafeFlags(["-fno-objc-arc", "-std=gnu23"])
            ]
        ),
        .target(
            name: "_MySwiftUIShims",
            dependencies: [
                .byName(name: "BaseBoard"),
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "_UIKitPrivate"),
                .byName(name: "_QuartzCorePrivate"),
                .byName(name: "SoftLinking")
            ],
            cSettings: [
                .unsafeFlags(["-fno-objc-arc", "-std=gnu23"])
            ]
        ),
        .target(
            name: "_MySwiftUIUtils"
        ),
        .target(
            name: "_UIKitShims",
            dependencies: [
                .byName(name: "_CoreFoundationPrivate"),
                .byName(name: "_DyldPrivate"),
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "_UIKitPrivate"),
                .byName(name: "MySwiftUICore"),
                .byName(name: "DesignLibrary"),
                .byName(name: "_DesignLibraryShims"),
                .byName(name: "_SwiftUICorePrivate", condition: .when(traits: ["SwiftUICompatibility"])),
                .byName(name: "_SwiftUIPrivate", condition: .when(traits: ["SwiftUICompatibility"])),
                .byName(name: "_SwiftPrivate"),
                .byName(name: "_MySwiftUIUtils")
            ],
            swiftSettings: [
                .strictMemorySafety(),
//                .defaultIsolation(MainActor.self),
                .enableExperimentalFeature("Extern"),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances")
            ]
        ),
        .target(
            name: "_DesignLibraryShims",
            dependencies: [
                .byName(name: "DesignLibrary"),
                .byName(name: "MySwiftUICore")
            ]
        ),
        .target(
            name: "_StopwatchSupportShims",
            dependencies: [
                .byName(name: "StopwatchSupport"),
                .byName(name: "MySwiftUICore"),
                .byName(name: "MySwiftUI")
            ]
        ),
        .binaryTarget(
            name: "_DyldPrivate",
            path: "_DyldPrivate.xcframework"
        ),
        .target(
            name: "_CompositorServices_MySwiftUI",
            dependencies: [
                .byName(name: "MySwiftUI")
            ]
        ),
        .binaryTarget(
            name: "AttributeGraph",
            path: "AttributeGraph.xcframework"
        ),
        .binaryTarget(
            name: "_UIKitPrivate",
            path: "_UIKitPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_SwiftPrivate",
            path: "_SwiftPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_SwiftUIPrivate",
            path: "_SwiftUIPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_SwiftUICorePrivate",
            path: "_SwiftUICorePrivate.xcframework"
        ),
        .binaryTarget(
            name: "MRUIKit",
            path: "MRUIKit.xcframework"
        ),
        .binaryTarget(
            name: "BaseBoard",
            path: "BaseBoard.xcframework"
        ),
        .binaryTarget(
            name: "RealitySimulationServices",
            path: "RealitySimulationServices.xcframework"
        ),
        .binaryTarget(
            name: "_QuartzCorePrivate",
            path: "_QuartzCorePrivate.xcframework"
        ),
        .binaryTarget(
            name: "FeatureFlags",
            path: "FeatureFlags.xcframework"
        ),
        .binaryTarget(
            name: "StopwatchSupport",
            path: "StopwatchSupport.xcframework"
        ),
        .binaryTarget(
            name: "_CoreFoundationPrivate",
            path: "_CoreFoundationPrivate.xcframework"
        ),
        .binaryTarget(
            name: "CoreRE",
            path: "CoreRE.xcframework"
        ),
        .binaryTarget(
            name: "DesignLibrary",
            path: "DesignLibrary.xcframework"
        ),
        .binaryTarget(
            name: "TCC",
            path: "TCC.xcframework"
        ),
        .binaryTarget(
            name: "RenderBox",
            path: "RenderBox.xcframework"
        ),
        .binaryTarget(
            name: "UIAccessibility",
            path: "UIAccessibility.xcframework"
        ),
        .binaryTarget(
            name: "FrontBoardServices",
            path: "FrontBoardServices.xcframework"
        ),
        .binaryTarget(
            name: "UIIntelligenceSupport",
            path: "UIIntelligenceSupport.xcframework"
        ),
        .binaryTarget(
            name: "_ObservationPrivate",
            path: "_ObservationPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_AccessibilityPrivate",
            path: "_AccessibilityPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_Elegibility",
            path: "_Elegibility.xcframework"
        ),
        .binaryTarget(
            name: "UIFoundation",
            path: "UIFoundation.xcframework"
        ),
        .binaryTarget(
            name: "_FoundationPrivate",
            path: "_FoundationPrivate.xcframework"
        ),
        .binaryTarget(
            name: "SoftLinking",
            path: "SoftLinking.xcframework"
        ),
        .binaryTarget(
            name: "_CoreServicesPrivate",
            path: "_CoreServicesPrivate.xcframework"
        ),
        .binaryTarget(
            name: "BoardServices",
            path: "BoardServices.xcframework"
        ),
        .binaryTarget(
            name: "UIKitServices",
            path: "UIKitServices.xcframework"
        ),
        .binaryTarget(
            name: "UserActivity",
            path: "UserActivity.xcframework"
        ),
        .binaryTarget(
            name: "CoreUI",
            path: "CoreUI.xcframework"
        ),
        .binaryTarget(
            name: "_RealityFoundationPrivate",
            path: "_RealityFoundationPrivate.xcframework"
        ),
        .binaryTarget(
            name: "RealityFusion",
            path: "RealityFusion.xcframework"
        ),
        .binaryTarget(
            name: "RealitySystemSupport",
            path: "RealitySystemSupport.xcframework"
        ),
        .binaryTarget(
            name: "_CoreTextPrivate",
            path: "_CoreTextPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_KernPrivate",
            path: "_KernPrivate.xcframework"
        ),
        .binaryTarget(
            name: "_DarwinPrivate",
            path: "_DarwinPrivate.xcframework"
        ),
        .binaryTarget(
            name: "CoreMaterial",
            path: "CoreMaterial.xcframework"
        ),
        .binaryTarget(
            name: "CoreEmoji",
            path: "CoreEmoji.xcframework"
        ),
        .binaryTarget(
            name: "SFSymbols",
            path: "SFSymbols.xcframework"
        ),
        .binaryTarget(
            name: "_SymbolsPrivate",
            path: "_SymbolsPrivate.xcframework"
        ),
        .binaryTarget(
            name: "CoreSVG",
            path: "CoreSVG.xcframework"
        ),
        .binaryTarget(
            name: "_CoreGraphicsPrivate",
            path: "_CoreGraphicsPrivate.xcframework"
        ),
        .target(
            name: "MySwiftUITestUtils"
        ),
        .executableTarget(
            name: "InterfaceGenerator",
            cSettings: [
                .unsafeFlags(["-fno-objc-arc"])
            ]
        ),
        .testTarget(
            name: "MySwiftUITests",
            dependencies: [
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "MySwiftUI"),
                .byName(name: "_SwiftUIPrivate"),
                .byName(name: "MySwiftUITestUtils"),
                .byName(name: "_StopwatchSupportShims")
            ],
            swiftSettings: [
                .strictMemorySafety(),
//                .defaultIsolation(MainActor.self),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances")
            ]
        ),
        .testTarget(
            name: "MySwiftUICoreTests",
            dependencies: [
                .byName(name: "_MySwiftUICoreShims"),
                .byName(name: "MySwiftUICore"),
                .byName(name: "MySwiftUITestUtils"),
                .byName(name: "_SwiftUICorePrivate"),
                .byName(name: "_StopwatchSupportShims")
            ],
            swiftSettings: [
                .strictMemorySafety(),
//                .defaultIsolation(MainActor.self),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances")
            ]
        ),
        .testTarget(
            name: "MyRealityFoundationTests",
            dependencies: [
                .byName(name: "MyRealityFoundation"),
                .byName(name: "_RealityFoundationPrivate")
            ],
            swiftSettings: [
                .strictMemorySafety(),
//                .defaultIsolation(MainActor.self),
                .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
                .enableUpcomingFeature("InferIsolatedConformances")
            ]
        )
    ]
)
