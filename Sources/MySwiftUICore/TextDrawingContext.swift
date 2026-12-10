internal import UIFoundation
internal import CoreGraphics

final class TextDrawingContext {
    @safe static nonisolated(unsafe) let shared = TextDrawingContext()
    
    @AtomicBox private(set) var ctx: NSStringDrawingContext
    
    init() {
        let ctx = NSStringDrawingContext()
        ctx.wrapsForTruncationMode = true
        ctx.wantsBaselineOffset = true
        ctx.wantsScaledLineHeight = true
        ctx.wantsScaledBaselineOffset = true
        ctx.cachesLayout = true
        
        self._ctx = AtomicBox(wrappedValue: ctx)
    }
    
    func withStringDrawingContext<T>(
        minScaleFactor: CGFloat,
        lineLimit: Int?,
        kitCache: AnyObject?,
        useNSLayoutManager: Bool,
        do block: (NSStringDrawingContext) -> T
    ) -> T {
        assertUnimplemented()
    }
}
