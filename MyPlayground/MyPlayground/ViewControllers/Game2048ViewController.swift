import MySwiftUI
import UIKit

final class Game2048ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let controller = UIHostingController(rootView: Game2048View())
        addChild(controller)
        controller.view.frame = view.bounds
        controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(controller.view)
        controller.didMove(toParent: self)
    }
}

private struct Game2048View: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage("Game2048.bestScore") private var bestScore = 0
    @State private var game = Board()
    @State private var destinations: [Int: Int] = [:]
    @State private var pending: [Board.Direction] = []
    @State private var revision = 0
    private let gridColor = Color(rgb: 0xBBADA0)
    
    var body: some View {
        GeometryReader { geometry in
            let side = max(0, min(geometry.size.width - 32, geometry.size.height - 80, 500))
            VStack(spacing: 12) {
                HStack {
                    scoreLabel("BEST", value: bestScore)
                    scoreLabel("SCORE", value: game.score)
                    Spacer(minLength: 0)
                    if game.isOver {
                        Text("Game Over")
                            .font(.headline)
                            .foregroundStyle(Color(rgb: 0x776E65))
                            .minimumScaleFactor(0.7)
                    }
                    Button {
                        revision += 1
                        pending.removeAll()
                        destinations.removeAll()
                        game = Board()
                    } label: {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.system(size: 25, weight: .bold))
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .foregroundStyle(gridColor)
                    .accessibilityLabel("Restart")
                }
                
                let size = max(0, side - 10) / 4
                ZStack(alignment: .topLeading) {
                    ForEach(0..<16) { index in
                        tileColor(0)
                            .frame(width: size, height: size)
                            .offset(position(index, size: size))
                    }
                    ForEach(0..<16) { index in
                        let value = game.cells[index]
                        if value != 0 {
                            Text(String(value))
                                .font(.system(size: side / 9, weight: .bold))
                                .minimumScaleFactor(0.35)
                                .lineLimit(1)
                                .foregroundStyle(Color(rgb: value < 8 ? 0x776E65 : 0xF9F6F2))
                                .padding(3)
                                .frame(width: size, height: size)
                                .background(tileColor(value))
                                .modifier(TilePop(trigger: game.highlights[index]))
                                .offset(position(destinations[index] ?? index, size: size))
                        }
                    }
                    if !reduceMotion {
                        ForEach(game.merges, id: \.self) { index in
                            MergeBurst(size: size)
                                .id(game.highlights[index])
                                .offset(position(index, size: size))
                                .allowsHitTesting(false)
                                .accessibilityHidden(true)
                        }
                    }
                }
                .frame(width: max(0, side - 4), height: max(0, side - 4), alignment: .topLeading)
                .padding(2)
                .background(gridColor)
                .gesture(DragGesture(minimumDistance: 16).onEnded { drag in
                    let delta = drag.translation
                    if abs(delta.width) > abs(delta.height) {
                        enqueue(delta.width > 0 ? .right : .left)
                    } else {
                        enqueue(delta.height > 0 ? .down : .up)
                    }
                })
            }
            .frame(width: side)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Color(rgb: 0xFAF8EF).ignoresSafeArea())
    }
    
    private func scoreLabel(_ title: String, value: Int) -> some View {
        VStack(spacing: 1) {
            Text(title).font(.caption2.bold())
            Text(value, format: .number).font(.headline.monospacedDigit())
        }
        .lineLimit(1)
        .minimumScaleFactor(0.6)
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
        .frame(minWidth: 64)
        .frame(height: 44)
        .background(gridColor, in: RoundedRectangle(cornerRadius: 5))
        .accessibilityElement(children: .combine)
    }
    
    private func position(_ index: Int, size: CGFloat) -> CGSize {
        CGSize(width: CGFloat(index % 4) * (size + 2), height: CGFloat(index / 4) * (size + 2))
    }
    
    private func enqueue(_ direction: Board.Direction) {
        pending.append(direction)
        if destinations.isEmpty { playNext() }
    }
    
    private func playNext() {
        while !pending.isEmpty {
            var next = game
            let paths = next.move(pending.removeFirst())
            guard !paths.isEmpty else { continue }
            let current = revision
            withAnimation(.easeOut(duration: 0.14), completionCriteria: .removed) {
                destinations = paths
            } completion: {
                guard revision == current else { return }
                destinations = [:]
                game = next
                if next.score > bestScore { bestScore = next.score }
                playNext()
            }
            return
        }
    }
    
    private func tileColor(_ value: Int) -> Color {
        let colors = [0xD6CDC4, 0xEEE4DA, 0xEDE0C8, 0xF2B179, 0xF59563,
                      0xF67C5F, 0xF65E3B, 0xEDCF72, 0xEDCC61, 0xEDC850,
                      0xEDC53F, 0xEDC22E, 0x3C3A32]
        let index = value == 0 ? 0 : min(value.trailingZeroBitCount, colors.count - 1)
        return Color(rgb: colors[index])
    }
}

private struct MergeBurst: View {
    let size: CGFloat
    
    var body: some View {
        Rectangle()
            .fill(.white)
            .frame(width: size * 2, height: size * 2)
            .keyframeAnimator(initialValue: CGFloat.zero, repeating: false) { content, progress in
                if progress < 1 {
                    content.colorEffect(ShaderLibrary.mergeBurst(.float(Float(size)), .float(Float(progress))))
                }
            } keyframes: { _ in
                LinearKeyframe(1, duration: 0.42)
            }
            .frame(width: size, height: size)
    }
}

private struct TilePop: ViewModifier {
    let trigger: UUID?
    @State private var scale: CGFloat = 1
    
    func body(content: Content) -> some View {
        content.scaleEffect(scale)
            .onChange(of: trigger, initial: true) { _, value in
                guard value != nil else { return }
                scale = 0.7
                withAnimation(.spring(duration: 0.22, bounce: 0.35)) { scale = 1 }
            }
    }
}

private extension Color {
    init(rgb: Int) {
        self.init(red: Double(rgb >> 16) / 255,
                  green: Double((rgb >> 8) & 255) / 255,
                  blue: Double(rgb & 255) / 255)
    }
}

private struct Board {
    enum Direction { case left, right, up, down }
    
    private(set) var cells = Array(repeating: 0, count: 16)
    
    private(set) var highlights: [Int: UUID] = [:]
    private(set) var merges: [Int] = []
    private(set) var score = 0
    
    init() {
        spawn()
        spawn()
    }
    
    var isOver: Bool {
        cells.indices.allSatisfy { i in
            cells[i] != 0 &&
            (i % 4 == 3 || cells[i] != cells[i + 1]) &&
            (i >= 12 || cells[i] != cells[i + 4])
        }
    }
    
    mutating func move(_ direction: Direction) -> [Int: Int] {
        var paths: [Int: Int] = [:]
        highlights = [:]
        merges = []
        let previous = cells
        for line in 0..<4 {
            // Read from the destination edge so every direction uses the same merge rule.
            let indices = (0..<4).map { offset in
                switch direction {
                case .left:  line * 4 + offset
                case .right: line * 4 + (3 - offset)
                case .up:    offset * 4 + line
                case .down:  (3 - offset) * 4 + line
                }
            }
            var sources = indices.filter { previous[$0] != 0 }[...]
            for index in indices {
                guard let source = sources.popFirst() else {
                    cells[index] = 0
                    continue
                }
                let value = previous[source]
                if source != index { paths[source] = index }
                if let other = sources.first, previous[other] == value {
                    sources.removeFirst()
                    paths[other] = index
                    merges.append(index)
                    highlights[index] = UUID()
                    cells[index] = value * 2
                    score += cells[index]
                } else {
                    cells[index] = value
                }
            }
        }
        if !paths.isEmpty { spawn() }
        return paths
    }
    
    private mutating func spawn() {
        guard let index = cells.indices.filter({ cells[$0] == 0 }).randomElement() else { return }
        highlights[index] = UUID()
        cells[index] = Int.random(in: 0..<10) == 0 ? 4 : 2
    }
}

#Preview {
    Game2048ViewController()
}
