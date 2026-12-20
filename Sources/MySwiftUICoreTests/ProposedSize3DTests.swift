private import _SwiftUICorePrivate
@_spi(Internal) @testable private import MySwiftUICore
internal import Testing
private import SwiftUI
private import Spatial
private import MySwiftUITestUtils

fileprivate struct _ProposedSize3DTests {
}

extension _ProposedSize3DTests {
    @Test func test_unspecified() {
        let impl = MySwiftUICore::_ProposedSize3D.unspecified
        let original = _SwiftUICorePrivate::_ProposedSize3D.unspecified
        
        #expect(impl.width == original.width)
        #expect(impl.height == original.height)
        #expect(impl.depth == original.depth)
    }
}

extension _ProposedSize3DTests {
    @Test func test_defaultSize() {
        let impl = MySwiftUICore::_ProposedSize3D.defaultSize
        let original = _SwiftUICorePrivate::_ProposedSize3D.defaultSize
        
        #expect(impl.width == original.width)
        #expect(impl.height == original.height)
        #expect(impl.depth == original.depth)
    }
}

extension _ProposedSize3DTests {
    struct Input_unspecifyingInfiniteDimensions : Hashable {
        let width: CGFloat?
        let height: CGFloat?
        let depth: CGFloat?
    }
    
    struct Output_unspecifyingInfiniteDimensions {
        let width: CGFloat?
        let height: CGFloat?
        let depth: CGFloat?
    }
    
    static let unspecifyingInfiniteDimensions_expectations:
        [Input_unspecifyingInfiniteDimensions: Output_unspecifyingInfiniteDimensions] = [
        
        Input_unspecifyingInfiniteDimensions(
            width: 100,
            height: 200,
            depth: 300
        ): Output_unspecifyingInfiniteDimensions(
            width: 100,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: CGFloat.infinity,
            height: 200,
            depth: 300
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: 100,
            height: CGFloat.infinity,
            depth: 300
        ): Output_unspecifyingInfiniteDimensions(
            width: 100,
            height: nil,
            depth: 300
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: 100,
            height: 200,
            depth: CGFloat.infinity
        ): Output_unspecifyingInfiniteDimensions(
            width: 100,
            height: 200,
            depth: nil
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: CGFloat.infinity,
            height: CGFloat.infinity,
            depth: CGFloat.infinity
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: nil,
            height: CGFloat.infinity,
            depth: nil
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: CGFloat.nan,
            height: CGFloat.infinity,
            depth: CGFloat.nan
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingInfiniteDimensions(
            width: -CGFloat.infinity,
            height: 50,
            depth: -CGFloat.infinity
        ): Output_unspecifyingInfiniteDimensions(
            width: nil,
            height: 50,
            depth: nil
        )
    ]
    
    @Test(arguments: Self.unspecifyingInfiniteDimensions_expectations)
    func test_unspecifyingInfiniteDimensions(
        input: Input_unspecifyingInfiniteDimensions,
        output: Output_unspecifyingInfiniteDimensions
    ) {
        let impl = MySwiftUICore::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).unspecifyingInfiniteDimensions()
        
        if let expectedWidth = output.width {
            #expect(impl.width?.bitPattern == expectedWidth.bitPattern)
        } else {
            #expect(impl.width == nil)
        }
        
        if let expectedHeight = output.height {
            #expect(impl.height?.bitPattern == expectedHeight.bitPattern)
        } else {
            #expect(impl.height == nil)
        }
        
        if let expectedDepth = output.depth {
            #expect(impl.depth?.bitPattern == expectedDepth.bitPattern)
        } else {
            #expect(impl.depth == nil)
        }
        
        let original = _SwiftUICorePrivate::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).unspecifyingInfiniteDimensions()
        
        if let expectedWidth = output.width {
            #expect(original.width?.bitPattern == expectedWidth.bitPattern)
        } else {
            #expect(original.width == nil)
        }
        
        if let expectedHeight = output.height {
            #expect(original.height?.bitPattern == expectedHeight.bitPattern)
        } else {
            #expect(original.height == nil)
        }
        
        if let expectedDepth = output.depth {
            #expect(original.depth?.bitPattern == expectedDepth.bitPattern)
        } else {
            #expect(original.depth == nil)
        }
    }
}

extension _ProposedSize3DTests {
    struct Input_unspecifyingZeroOrInfiniteDimensions : Hashable {
        let width: CGFloat?
        let height: CGFloat?
        let depth: CGFloat?
    }
    
    struct Output_unspecifyingZeroOrInfiniteDimensions {
        let width: CGFloat?
        let height: CGFloat?
        let depth: CGFloat?
    }
    
    static let unspecifyingZeroOrInfiniteDimensions_expectations:
        [Input_unspecifyingZeroOrInfiniteDimensions: Output_unspecifyingZeroOrInfiniteDimensions] = [
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: 200,
            depth: 300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 0,
            height: 200,
            depth: 300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: 0,
            depth: 300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: nil,
            depth: 300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: 200,
            depth: 0
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: 100,
            height: 200,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: CGFloat.infinity,
            height: 200,
            depth: 300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: -CGFloat.infinity,
            height: 0,
            depth: 50
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: 50
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: CGFloat.nan,
            height: CGFloat.infinity,
            depth: 0
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 0,
            height: 0,
            depth: 0
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: 0,
            depth: CGFloat.infinity
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: nil,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: -1,
            height: 200,
            depth: 300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: -1,
            height: 200,
            depth: 300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: -100,
            height: -200,
            depth: -300
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: -100,
            height: -200,
            depth: -300
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: -1,
            height: 0,
            depth: 50
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: -1,
            height: nil,
            depth: 50
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: 0,
            height: -1,
            depth: CGFloat.infinity
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: -1,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: -CGFloat.infinity,
            height: -10,
            depth: -CGFloat.infinity
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: -10,
            depth: nil
        ),
        
        Input_unspecifyingZeroOrInfiniteDimensions(
            width: CGFloat.nan,
            height: -5,
            depth: 0
        ): Output_unspecifyingZeroOrInfiniteDimensions(
            width: nil,
            height: -5,
            depth: nil
        )
    ]
    
    @Test(arguments: Self.unspecifyingZeroOrInfiniteDimensions_expectations)
    func test_unspecifyingZeroOrInfiniteDimensions(
        input: Input_unspecifyingZeroOrInfiniteDimensions,
        output: Output_unspecifyingZeroOrInfiniteDimensions
    ) {
        let impl = MySwiftUICore::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).unspecifyingZeroOrInfiniteDimensions()
        
        if let expectedWidth = output.width {
            #expect(impl.width?.bitPattern == expectedWidth.bitPattern)
        } else {
            #expect(impl.width == nil)
        }
        
        if let expectedHeight = output.height {
            #expect(impl.height?.bitPattern == expectedHeight.bitPattern)
        } else {
            #expect(impl.height == nil)
        }
        
        if let expectedDepth = output.depth {
            #expect(impl.depth?.bitPattern == expectedDepth.bitPattern)
        } else {
            #expect(impl.depth == nil)
        }
        
        let original = _SwiftUICorePrivate::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).unspecifyingZeroOrInfiniteDimensions()
        
        if let expectedWidth = output.width {
            #expect(original.width?.bitPattern == expectedWidth.bitPattern)
        } else {
            #expect(original.width == nil)
        }
        
        if let expectedHeight = output.height {
            #expect(original.height?.bitPattern == expectedHeight.bitPattern)
        } else {
            #expect(original.height == nil)
        }
        
        if let expectedDepth = output.depth {
            #expect(original.depth?.bitPattern == expectedDepth.bitPattern)
        } else {
            #expect(original.depth == nil)
        }
    }
}

extension _ProposedSize3DTests {
    struct Input_fixingUnspecifiedDimensions : Hashable {
        let width: CGFloat?
        let height: CGFloat?
        let depth: CGFloat?
    }
    
    struct Output_fixingUnspecifiedDimensions {
        let result: Size3D
    }
    
    static let fixingUnspecifiedDimensions_expectations:
        [Input_fixingUnspecifiedDimensions: Output_fixingUnspecifiedDimensions] = [
        
        Input_fixingUnspecifiedDimensions(
            width: 1,
            height: 2,
            depth: 3
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 1, height: 2, depth: 3)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: nil,
            height: 2,
            depth: 3
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 10, height: 2, depth: 3)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: 1,
            height: nil,
            depth: 3
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 1, height: 10, depth: 3)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: 1,
            height: 2,
            depth: nil
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 1, height: 2, depth: 0)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: nil,
            height: nil,
            depth: nil
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 10, height: 10, depth: 0)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: CGFloat.nan,
            height: CGFloat.infinity,
            depth: -CGFloat.infinity
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: CGFloat.nan, height: CGFloat.infinity, depth: -CGFloat.infinity)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: 0,
            height: nil,
            depth: nil
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: 0, height: 10, depth: 0)
        ),
        
        Input_fixingUnspecifiedDimensions(
            width: -1,
            height: nil,
            depth: nil
        ): Output_fixingUnspecifiedDimensions(
            result: Size3D(width: -1, height: 10, depth: 0)
        )
    ]
    
    @Test(arguments: Self.fixingUnspecifiedDimensions_expectations)
    func test_fixingUnspecifiedDimensions(
        input: Input_fixingUnspecifiedDimensions,
        output: Output_fixingUnspecifiedDimensions
    ) {
        let impl = MySwiftUICore::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).fixingUnspecifiedDimensions()
        
        #expect(impl.width.bitPattern == output.result.width.bitPattern)
        #expect(impl.height.bitPattern == output.result.height.bitPattern)
        #expect(impl.depth.bitPattern == output.result.depth.bitPattern)
        
        let original = _SwiftUICorePrivate::_ProposedSize3D(
            width: input.width,
            height: input.height,
            depth: input.depth
        ).fixingUnspecifiedDimensions()
        
        #expect(original.width.bitPattern == output.result.width.bitPattern)
        #expect(original.height.bitPattern == output.result.height.bitPattern)
        #expect(original.depth.bitPattern == output.result.depth.bitPattern)
    }
}


extension _ProposedSize3DTests {
    struct Input_inset : Hashable {
        let proposalWidth: CGFloat?
        let proposalHeight: CGFloat?
        let proposalDepth: CGFloat?
        let insetsTop: CGFloat
        let insetsLeading: CGFloat
        let insetsBottom: CGFloat
        let insetsTrailing: CGFloat
        let insetsFront: CGFloat
        let insetsBack: CGFloat
    }
    
    struct Output_inset {
        let proposalWidth: CGFloat?
        let proposalHeight: CGFloat?
        let proposalDepth: CGFloat?
    }
    
    static let inset_expectations: [Input_inset: Output_inset] = [
        Input_inset(
            proposalWidth: 100,
            proposalHeight: 80,
            proposalDepth: 60,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: 80,
            proposalHeight: 60,
            proposalDepth: 40
        ),
        
        Input_inset(
            proposalWidth: 15,
            proposalHeight: 15,
            proposalDepth: 15,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: 0,
            proposalHeight: 0,
            proposalDepth: 0
        ),
        
        Input_inset(
            proposalWidth: .nan,
            proposalHeight: 100,
            proposalDepth: 100,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: 0,
            proposalHeight: 80,
            proposalDepth: 80
        ),
        
        Input_inset(
            proposalWidth: .infinity,
            proposalHeight: 100,
            proposalDepth: 100,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: .infinity,
            proposalHeight: 80,
            proposalDepth: 80
        ),
        
        Input_inset(
            proposalWidth: -.infinity,
            proposalHeight: 100,
            proposalDepth: 100,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: 0,
            proposalHeight: 80,
            proposalDepth: 80
        ),
        
        Input_inset(
            proposalWidth: nil,
            proposalHeight: nil,
            proposalDepth: nil,
            insetsTop: 10,
            insetsLeading: 10,
            insetsBottom: 10,
            insetsTrailing: 10,
            insetsFront: 10,
            insetsBack: 10
        ): Output_inset(
            proposalWidth: nil,
            proposalHeight: nil,
            proposalDepth: nil
        )
    ]
    
    @Test(arguments: Self.inset_expectations)
    func test_inset(input: Input_inset, output: Output_inset) {
        let impl = MySwiftUICore::_ProposedSize3D(
            width: input.proposalWidth,
            height: input.proposalHeight,
            depth: input.proposalDepth
        ).inset(
            by: MySwiftUICore::EdgeInsets3D(
                top: input.insetsTop,
                leading: input.insetsLeading,
                bottom: input.insetsBottom,
                trailing: input.insetsTrailing,
                front: input.insetsFront,
                back: input.insetsBack
            )
        )
        
        #expect(impl.width?.bitPattern == output.proposalWidth?.bitPattern)
        #expect(impl.height?.bitPattern == output.proposalHeight?.bitPattern)
        #expect(impl.depth?.bitPattern == output.proposalDepth?.bitPattern)
        
        let original = _SwiftUICorePrivate::_ProposedSize3D(
            width: input.proposalWidth,
            height: input.proposalHeight,
            depth: input.proposalDepth
        ).inset(
            by: SwiftUI::EdgeInsets3D(
                top: input.insetsTop,
                leading: input.insetsLeading,
                bottom: input.insetsBottom,
                trailing: input.insetsTrailing,
                front: input.insetsFront,
                back: input.insetsBack
            )
        )
        
        #expect(original.width?.bitPattern == output.proposalWidth?.bitPattern)
        #expect(original.height?.bitPattern == output.proposalHeight?.bitPattern)
        #expect(original.depth?.bitPattern == output.proposalDepth?.bitPattern)
    }
}
