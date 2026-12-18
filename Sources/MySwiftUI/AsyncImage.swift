// A80DD7B873FCFB98C142212B419D71F4
public import MySwiftUICore
public import Foundation
public import CoreGraphics

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public struct AsyncImage<Content> : View where Content : View {
    private var url: URL? = nil // 0x0
    private var scale: CGFloat // 0x24 (offset field)
    private var transaction: Transaction // 0x28 (offset field)
    private var content: (AsyncImagePhase) -> Content // 0x2c (offset field)
    @State private var loadingState = LoadingState(task: nil, url: nil, phase: .empty) // 0x30 (offset field)
    
    public init(url: URL?, scale: CGFloat = 1) where Content == Image {
        self.url = url
        self.scale = scale
        self.transaction = Transaction()
        self.content = { phase in
            // $s7SwiftUI10AsyncImageV3url5scaleACyAA0D0VG10Foundation3URLVSg_12CoreGraphics7CGFloatVtcAGRszrlufcAgA0cD5PhaseOcfU_
            if let image = phase.image {
                return image
            } else {
                return .redacted
            }
        }
    }
    
    @_alwaysEmitIntoClient public init<I, P>(url: URL?, scale: CGFloat = 1, @ViewBuilder content: @escaping (Image) -> I, @ViewBuilder placeholder: @escaping () -> P) where Content == _ConditionalContent<I, P>, I : View, P : View {
        self.init(url: url, scale: scale) { phase in
            if let image = phase.image {
                content(image)
            } else {
                placeholder()
            }
        }
    }
    
    public init(url: URL?, scale: CGFloat = 1, transaction: Transaction = Transaction(), @ViewBuilder content: @escaping (AsyncImagePhase) -> Content) {
        self.url = url
        self.scale = scale
        self.transaction = transaction
        self.content = content
    }
    
    @MainActor @preconcurrency public var body: some View {
        self.content(self.loadingState.phase)
            .modifier(
                _AppearanceActionModifier(
                    appear: {
                        // $s7SwiftUI10AsyncImageV4bodyQrvgyycACyxGYbcfu_yycfu0_TA
                        self.didChangeURL(oldValue: self.url, newValue: self.url)
                    },
                    disappear: {
                        // $s7SwiftUI10AsyncImageV4bodyQrvgyycACyxGYbcfu1_yycfu2_TA
                        self.onDisappear()
                    }
                )
            )
            .onChange(of: self.url, initial: false) { oldValue, newValue in
                // $s7SwiftUI10AsyncImageV4bodyQrvgy10Foundation3URLVSg_AHtcfU_TA
                self.didChangeURL(oldValue: oldValue, newValue: newValue)
            }
    }
    
    fileprivate func didChangeURL(oldValue: URL?, newValue: URL?) {
        assertUnimplemented()
    }
    
    fileprivate func onDisappear() {
        assertUnimplemented()
    }
}

@available(*, unavailable)
extension AsyncImage : Sendable {}

@available(iOS 15.0, macOS 12.0, tvOS 15.0, watchOS 8.0, *)
public enum AsyncImagePhase : Sendable {
    case empty
    case success(Image)
    case failure(any Error)
    
    public var image: Image? {
        switch self {
        case .empty:
            return nil
        case .success(let image):
            return image
        case .failure(_):
            return nil
        }
    }
    
    public var error: (any Error)? {
        switch self {
        case .empty:
            return nil
        case .success(_):
            return nil
        case .failure(let error):
            return error
        }
    }
}

extension AsyncImage {
    fileprivate struct Inner {
        private var phase: AsyncImagePhase
        private var content: (AsyncImagePhase) -> Content
    }
}

fileprivate struct LoadingState {
    private(set) var task: Task<Void, Never>? // 0x0
    private(set) var url: URL? // 0x14 (offset field)
    private(set) var phase: AsyncImagePhase // 0x18 (offset field)
}
