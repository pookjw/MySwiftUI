import UIKit
import MySwiftUI

private struct MyView: View {
    enum Scene: String, CaseIterable {
        case garden = "Garden"
        case forestDrive = "Forest Drive"
        case glassAtrium = "Glass Atrium"
    }
    
    let scene: Scene
    
    var body: some View {
        switch scene {
        case .garden:
            GardenScene()
        case .forestDrive:
            ForestDrive()
        case .glassAtrium:
            GlassAtrium()
        }
    }
}

final class TimelineViewController: UIViewController {
    @ViewLoading private var hostingController: UIHostingController<MyView>
    
    private var transitionTask: Task<Void, Never>?
    
    deinit {
        transitionTask?.cancel()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let hostingController = UIHostingController(rootView: MyView(scene: .glassAtrium))
        self.hostingController = hostingController
        addChild(hostingController)
        view.addSubview(hostingController.view)
        hostingController.view.frame = view.bounds
        hostingController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        hostingController.didMove(toParent: self)
        
        updateSceneMenu()
        startTransition()
    }
    
    private func startTransition() {
        transitionTask?.cancel()
        transitionTask = Task { [weak self] in
            while let scene = self?.hostingController.rootView.scene {
                let next: MyView.Scene
                do {
                    switch scene {
                    case .garden:
                        try await Task.sleep(for: .seconds(24))
                        next = .forestDrive
                    case .forestDrive:
                        try await Task.sleep(for: .seconds(24))
                        next = .glassAtrium
                    case .glassAtrium:
                        try await Task.sleep(for: .seconds(10))
                        next = .garden
                    }
                } catch {
                    return
                }
                guard !Task.isCancelled else { return }
                self?.hostingController.rootView = MyView(scene: next)
                self?.updateSceneMenu()
            }
        }
    }
    
    private func updateSceneMenu() {
        let selected = hostingController.rootView.scene
        let actions = MyView.Scene.allCases.map { scene in
            UIAction(title: scene.rawValue, state: scene == selected ? .on : .off) { [weak self] _ in
                guard let self, hostingController.rootView.scene != scene else { return }
                hostingController.rootView = MyView(scene: scene)
                startTransition()
            }
        }
        let menu = UIMenu(title: "Scene", options: .singleSelection, children: actions)
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Scene", menu: menu)
    }
}

private struct GardenScene: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var startDate = Date()
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60.0,
                                paused: scenePhase != .active)) { timeline in
            let time = timeline.date.timeIntervalSince(startDate)
            Canvas { context, size in
                let scale = min(size.width / Garden.bounds.width, size.height / Garden.bounds.height)
                context.translateBy(x: (size.width - Garden.bounds.width * scale) / 2,
                                    y: (size.height - Garden.bounds.height * scale) / 2)
                context.scaleBy(x: scale, y: scale)
                context.clip(to: Path(Garden.bounds))
                Garden.draw(in: &context, time: CGFloat(time))
                var glow = context
                        glow.opacity = 0.8
                        glow.blendMode = .screen
                        glow.addFilter(.shadow(color: .yellow.opacity(0.8), radius: 12, x: 0, y: 0))
                        glow.addFilter(.blur(radius: 2))
                        glow.drawLayer { layer in
                            layer.fill(Path(ellipseIn: CGRect(x: 1440, y: 200, width: 90, height: 90)),
                                       with: .conicGradient(Gradient(colors: [.yellow, .orange, .pink, .yellow]),
                                                            center: CGPoint(x: 1485, y: 245)))
                        }
                        
                        var mask = context
                        mask.clipToLayer { layer in
                            layer.fill(Path(ellipseIn: CGRect(x: 50, y: 90, width: 170, height: 80)), with: .color(.white))
                        }
                        mask.fill(Path(CGRect(x: 40, y: 80, width: 190, height: 100)),
                                  with: .linearGradient(Gradient(colors: [.pink, .yellow]),
                                                        startPoint: CGPoint(x: 40, y: 80),
                                                        endPoint: CGPoint(x: 230, y: 180)))
                        
                        var badge = context
                        badge.concatenate(CGAffineTransform(translationX: 0, y: 0))
                        let bounds = badge.clipBoundingRect
                        let currentTransform = badge.transform
                        let environment = badge.environment
                        _ = (bounds, currentTransform, environment)
                        
                        var shadow = context
                        shadow.addFilter(.brightness(0.1))
                        shadow.addFilter(.saturation(1.2))
                        shadow.addFilter(.contrast(1.1))
                        shadow.fill(Path(ellipseIn: CGRect(x: 1570, y: 360, width: 45, height: 45)),
                                    with: .color(.pink))
                context.withCGContext { cgContext in
                    cgContext.saveGState()
                    cgContext.setStrokeColor(UIColor.white.withAlphaComponent(0.65).cgColor)
                    cgContext.setLineWidth(2)
                    for index in 0..<7 {
                        let x = CGFloat(1310 + index * 40)
                        let y = CGFloat(490 - index % 3 * 30)
                        cgContext.move(to: CGPoint(x: x - 8, y: y))
                        cgContext.addLine(to: CGPoint(x: x + 8, y: y))
                        cgContext.move(to: CGPoint(x: x, y: y - 8))
                        cgContext.addLine(to: CGPoint(x: x, y: y + 8))
                    }
                    cgContext.strokePath()
                    cgContext.restoreGState()
                }
                if let circle = context.resolveSymbol(id: "circle") {
                    context.draw(circle, at: CGPoint(x: 1665, y: 930))
                    let symbolSize = circle.size
                    var circleEffects = context
                    circleEffects.blendMode = .multiply
                    circleEffects.addFilter(.hueRotation(.degrees(90)))
                    circleEffects.addFilter(.grayscale(0.3))
                    circleEffects.draw(circle, in: CGRect(x: 80, y: 820, width: symbolSize.width * 1.5, height: symbolSize.height * 1.5))
                    
                    var cutout = context
                    cutout.clip(to: Path(ellipseIn: CGRect(x: 180, y: 820, width: 60, height: 60)), options: .inverse)
                    cutout.fill(Path(ellipseIn: CGRect(x: 165, y: 805, width: 90, height: 90)),
                                with: .conicGradient(Gradient(colors: [.red, .yellow, .red]),
                                                     center: CGPoint(x: 210, y: 850), options: [.mirror]))
                }
                Garden.drawNight(in: &context, time: CGFloat(time))
            } symbols: {
                Circle()
                    .foregroundStyle(Color.red)
                    .frame(width: 48, height: 48)
                    .tag("circle")
            }
        }
        .background(Color(red: 0.76, green: 0.88, blue: 0.91))
    }
}

private enum Garden {
    static let bounds = CGRect(x: 0, y: 0, width: 1000 * 16.0 / 9.0, height: 1000)
    
    static func drawNight(in context: inout GraphicsContext, time: CGFloat) {
        let night = (1 - cos(time * .pi * 2 / 12)) / 2
        let amount = Double(night)
        let scene = Path(Garden.bounds)
        context.fill(scene, with: .linearGradient(
            Gradient(colors: [color(0x071329).opacity(amount * 0.9),
                              color(0x142743).opacity(amount * 0.8),
                              color(0x0C1B2D).opacity(amount * 0.7)]),
            startPoint: .zero, endPoint: CGPoint(x: 0, y: 1000)))
        
        let sky = Path(CGRect(x: 0, y: 0, width: bounds.width, height: 470))
        var nightSky = context
        nightSky.clip(to: sky)
        for i in 0..<170 {
            let x = noise(i, 91) * bounds.width
            let y = 20 + noise(i, 92) * 370
            let radius = 1 + noise(i, 93) * 2.4
            let twinkle = 0.45 + 0.55 * abs(sin(time * 1.8 + CGFloat(i)))
            nightSky.fill(Path(ellipseIn: CGRect(x: x, y: y, width: radius * 2, height: radius * 2)),
                          with: .color(.white.opacity(amount * Double(twinkle))))
        }
        
        let moonCenter = CGPoint(x: 1570, y: 160)
        nightSky.fill(Path(ellipseIn: CGRect(x: 1485, y: 75, width: 170, height: 170)),
                      with: .radialGradient(Gradient(colors: [color(0xD8E8FF).opacity(amount * 0.35), .clear]),
                                            center: moonCenter, startRadius: 15, endRadius: 85))
        nightSky.fill(Path(ellipseIn: CGRect(x: 1540, y: 130, width: 60, height: 60)),
                      with: .color(color(0xEFF4FF).opacity(amount)))
        
        for i in 0..<56 {
            let x = wrap(noise(i, 94) * bounds.width + time * (3 + noise(i, 95) * 6), span: bounds.width)
            let y = 630 + noise(i, 96) * 330 + sin(time * 2 + CGFloat(i)) * 15
            let glow = amount * Double(0.3 + 0.7 * abs(sin(time * 2.5 + CGFloat(i))))
            context.fill(Path(ellipseIn: CGRect(x: x - 2, y: y - 2, width: 4, height: 4)),
                         with: .color(color(0xE8F7A0).opacity(glow)))
        }
    }
    
    static func wrap(_ value: CGFloat, span: CGFloat) -> CGFloat {
        value - floor(value / span) * span
    }
    
    static func wind(_ time: CGFloat, x: CGFloat) -> CGFloat {
        sin(time * 1.7 - x * 0.008) * 0.65
            + sin(time * 0.63 - x * 0.003) * 0.5
            + sin(time * 3.1 + x * 0.014) * 0.15
    }
    
    static func airborne(in context: inout GraphicsContext, time: CGFloat) {
        var sunlight = context
        sunlight.blendMode = .plusLighter
        for i in 0..<6 {
            let offset = CGFloat(i) * 185 + 470 + sin(time * 0.45 + CGFloat(i)) * 65
            var ray = Path()
            ray.move(to: CGPoint(x: 1570, y: 155))
            ray.addLine(to: CGPoint(x: offset - 200, y: 1000))
            ray.addLine(to: CGPoint(x: offset - 100, y: 1000))
            ray.closeSubpath()
            sunlight.fill(ray, with: .linearGradient(
                Gradient(colors: [color(0xFFF3B0).opacity(0.09), .clear]),
                startPoint: CGPoint(x: 1570, y: 155), endPoint: CGPoint(x: offset, y: 1000)))
        }
        for i in 0..<135 {
            let seed = noise(i, 70)
            let speed = 35 + noise(i, 71) * 70
            let x = wrap(seed * (bounds.width + 300) + time * speed, span: bounds.width + 300) - 150
            let y = wrap(noise(i, 72) * 1100 + time * (12 + seed * 28), span: 1100) - 80
                + sin(time * 2 + CGFloat(i)) * 28
            var particle = context
            particle.translateBy(x: x, y: y)
            particle.rotate(by: .radians(Double(time * (1 + seed * 3) + CGFloat(i))))
            if i % 3 == 0 {
                let flutter = 0.25 + abs(sin(time * 5 + CGFloat(i))) * 0.75
                particle.scaleBy(x: flutter, y: 1)
                var petal = Path()
                petal.move(to: CGPoint(x: -9, y: 0))
                petal.addCurve(to: CGPoint(x: 10, y: 0), control1: CGPoint(x: -4, y: -13),
                               control2: CGPoint(x: 12, y: -10))
                petal.addQuadCurve(to: CGPoint(x: -9, y: 0), control: CGPoint(x: 0, y: 9))
                particle.fill(petal, with: .color(color(i % 2 == 0 ? 0xF78CA4 : 0xCDE08B).opacity(0.85)))
            } else {
                let radius = 1.5 + seed * 2.5
                particle.fill(Path(ellipseIn: CGRect(x: -radius, y: -radius, width: radius * 2, height: radius * 2)),
                              with: .color(color(0xFFF4B5).opacity(Double(0.35 + 0.4 * abs(sin(time * 2 + CGFloat(i)))))))
            }
        }
        for i in 0..<9 {
            let phase = CGFloat(i) * 2.399
            let x = bounds.midX + sin(time * (0.35 + noise(i, 81) * 0.25) + phase) * 740
            let y = 480 + cos(time * 0.63 + phase) * 180 + sin(time * 1.9 + phase) * 45
            var butterfly = context
            butterfly.translateBy(x: x, y: y)
            butterfly.rotate(by: .radians(Double(sin(time * 0.8 + phase) * 0.6)))
            let flap = 0.15 + abs(sin(time * 15 + phase)) * 0.85
            let tint = color([UInt32(0xFFD46B), 0xA6DFFF, 0xF5A4D0][i % 3])
            for side: CGFloat in [-1, 1] {
                var wing = butterfly
                wing.scaleBy(x: side * flap, y: 1)
                let upper = Path(ellipseIn: CGRect(x: 0, y: -15, width: 20, height: 21))
                let lower = Path(ellipseIn: CGRect(x: 1, y: 1, width: 14, height: 15))
                wing.fill(upper, with: .color(tint))
                wing.fill(lower, with: .color(tint.opacity(0.8)))
                wing.stroke(upper, with: .color(color(0x49304D)), lineWidth: 1.5)
                wing.stroke(lower, with: .color(color(0x49304D)), lineWidth: 1)
                wing.fill(Path(ellipseIn: CGRect(x: 10, y: -9, width: 4, height: 5)), with: .color(.white.opacity(0.85)))
            }
            line([CGPoint(x: 0, y: -10), CGPoint(x: 0, y: 12)], in: &butterfly, color: color(0x362B40), width: 2.5)
            for side: CGFloat in [-1, 1] {
                line([CGPoint(x: 0, y: -8), CGPoint(x: side * 5, y: -16)],
                     in: &butterfly, color: color(0x362B40), width: 1)
            }
        }
    }
    
    static func color(_ hex: UInt32) -> Color {
        Color(red: Double((hex >> 16) & 255) / 255,
              green: Double((hex >> 8) & 255) / 255,
              blue: Double(hex & 255) / 255)
    }
    
    static func noise(_ index: Int, _ salt: Int = 0) -> CGFloat {
        let value = sin(Double(index) * 127.1 + Double(salt) * 311.7) * 43758.5453
        return CGFloat(value - floor(value))
    }
    
    static func line(_ points: [CGPoint], in context: inout GraphicsContext,
                     color: Color, width: CGFloat) {
        guard let first = points.first else { return }
        var path = Path()
        path.move(to: first)
        for point in points.dropFirst() { path.addLine(to: point) }
        context.stroke(path, with: .color(color),
                       style: StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round))
    }
    
    static func draw(in context: inout GraphicsContext, time: CGFloat) {
        context.fill(Path(Garden.bounds), with: .linearGradient(
            Gradient(colors: [color(0x78BCE0), color(0xE6F3D9)]),
            startPoint: .zero, endPoint: CGPoint(x: 0, y: 720)))
        
        context.fill(Path(ellipseIn: CGRect(x: 1460, y: 50, width: 220, height: 220)),
                     with: .radialGradient(Gradient(colors: [color(0xFFF5C4), color(0xFFF5C4).opacity(0)]),
                                           center: CGPoint(x: 1570, y: 160), startRadius: 35, endRadius: 110))
        context.fill(Path(ellipseIn: CGRect(x: 1535, y: 125, width: 70, height: 70)), with: .color(color(0xFFF8D9)))
        for i in 0..<25 {
            let x = wrap(noise(i, 1) * (bounds.width + 300) + time * (9 + noise(i, 4) * 12), span: bounds.width + 300) - 220
            let y = 70 + noise(i, 2) * 260
            context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: 90 + noise(i, 3) * 90, height: 24)),
                         with: .color(.white.opacity(0.18)))
        }
        
        for (y, shade) in [(CGFloat(580), UInt32(0x83AF70)), (640, 0x639A58), (710, 0x397C45)] {
            var hill = Path()
            hill.move(to: CGPoint(x: 0, y: y))
            hill.addCurve(to: CGPoint(x: bounds.width, y: y + 20), control1: CGPoint(x: bounds.width / 3, y: y - 120),
                          control2: CGPoint(x: bounds.width * 0.7, y: y + 90))
            hill.addLine(to: CGPoint(x: bounds.width, y: 1000))
            hill.addLine(to: CGPoint(x: 0, y: 1000))
            hill.closeSubpath()
            context.fill(hill, with: .linearGradient(Gradient(colors: [color(shade), color(0x244D35)]),
                                                     startPoint: CGPoint(x: 0, y: y), endPoint: CGPoint(x: 0, y: 1100)))
        }
        context.fill(Path(ellipseIn: CGRect(x: 375, y: 716, width: 410, height: 65)),
                     with: .radialGradient(Gradient(colors: [.black.opacity(0.25), .clear]),
                                           center: CGPoint(x: 580, y: 748), startRadius: 5, endRadius: 220))
        var treeContext = context
        treeContext.translateBy(x: 560, y: 755)
        treeContext.rotate(by: .radians(Double(wind(time, x: 260) * 0.035)))
        treeContext.translateBy(x: -260, y: -755)
        tree(in: &treeContext, time: time)
        grass(in: &context, count: 2400, minY: 640, maxY: 1000, time: time)
        
        for i in 0..<28 {
            let x = 855 + noise(i, 11) * 680
            let baseY = 875 + noise(i, 12) * 105
            let height = 100 + noise(i, 13) * 180
            var roseContext = context
            roseContext.translateBy(x: x, y: baseY)
            roseContext.rotate(by: .radians(Double(wind(time, x: x) * 0.12 + sin(time * 3 + CGFloat(i)) * 0.025)))
            roseContext.translateBy(x: -x, y: -baseY)
            rose(in: &roseContext, x: x, baseY: baseY, height: height, index: i, time: time)
        }
        grass(in: &context, count: 560, minY: 947, maxY: 1000, time: time)
        airborne(in: &context, time: time)
    }
    
    static func tree(in context: inout GraphicsContext, time: CGFloat) {
        var trunk = Path()
        trunk.move(to: CGPoint(x: 215, y: 755))
        trunk.addCurve(to: CGPoint(x: 249, y: 414), control1: CGPoint(x: 262, y: 672), control2: CGPoint(x: 218, y: 530))
        trunk.addLine(to: CGPoint(x: 279, y: 405))
        trunk.addCurve(to: CGPoint(x: 301, y: 755), control1: CGPoint(x: 271, y: 540), control2: CGPoint(x: 263, y: 684))
        trunk.addQuadCurve(to: CGPoint(x: 215, y: 755), control: CGPoint(x: 263, y: 738))
        context.fill(trunk, with: .linearGradient(Gradient(colors: [color(0x49382C), color(0x9B754B), color(0x4B392B)]),
                                                  startPoint: CGPoint(x: 225, y: 0), endPoint: CGPoint(x: 292, y: 0)))
        for i in 0..<12 {
            let x = 236 + noise(i, 21) * 42
            line([CGPoint(x: x, y: 735), CGPoint(x: x - 7, y: 640), CGPoint(x: x + 3, y: 540)],
                 in: &context, color: color(0x352E25).opacity(0.35), width: 1 + noise(i) * 2)
        }
        for i in 0..<9 {
            let angle = CGFloat(i) * 0.36 + 3.3
            line([CGPoint(x: 260, y: 575), CGPoint(x: 260 + cos(angle) * 65, y: 450 + sin(angle) * 60),
                  CGPoint(x: 260 + cos(angle) * 170, y: 365 + sin(angle) * 100)],
                 in: &context, color: color(0x66503A), width: 16 - CGFloat(i))
        }
        let shades: [UInt32] = [0x244D37, 0x326644, 0x40804A, 0x58964F, 0x79AB59]
        for i in 0..<420 {
            let angle = noise(i, 31) * .pi * 2
            let radius = sqrt(noise(i, 32))
            let x = 260 + cos(angle) * radius * 205 + sin(time * 2.4 + radius * 8) * 7 * radius
            let y = 345 + sin(angle) * radius * 180 + cos(time * 2 + angle * 3) * 5 * radius
            let diameter = 24 + noise(i, 33) * 62
            let light = max(0, min(4, Int((1 - (y - 165) / 360) * 4 + noise(i, 34) * 1.5)))
            context.fill(Path(ellipseIn: CGRect(x: x - diameter / 2, y: y - diameter / 2,
                                                width: diameter, height: diameter * 0.8)),
                         with: .color(color(shades[light])))
        }
        for i in 0..<650 {
            let angle = noise(i, 35) * .pi * 2
            let radius = sqrt(noise(i, 36))
            let x = 260 + cos(angle) * radius * 195 + sin(time * 2.4 + radius * 8) * 7 * radius
            let y = 335 + sin(angle) * radius * 165 + cos(time * 2 + angle * 3) * 5 * radius
            context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: 3 + noise(i) * 8, height: 3)),
                         with: .color(color(0xB7D776).opacity(0.18 + noise(i, 37) * 0.3)))
        }
    }
    
    static func grass(in context: inout GraphicsContext, count: Int, minY: CGFloat, maxY: CGFloat, time: CGFloat) {
        let shades: [UInt32] = [0x75A84C, 0xA4C665, 0x386B3A, 0x568D42, 0xC1D67A]
        for i in 0..<count {
            let x = noise(i, Int(minY)) * bounds.width
            let y = minY + noise(i, 42) * (maxY - minY)
            let depth = (y - 580) / 420
            let height = (7 + noise(i, 43) * 27) * depth
            let sway = wind(time, x: x + y * 0.3) * height * 0.75
                + sin(time * 5 + CGFloat(i)) * height * 0.15
            var blade = Path()
            blade.move(to: CGPoint(x: x, y: y))
            blade.addQuadCurve(to: CGPoint(x: x + sway + (noise(i, 44) - 0.5) * 24, y: y - height),
                               control: CGPoint(x: x + sway * 0.4 + 3, y: y - height * 0.65))
            context.stroke(blade, with: .color(color(shades[i % shades.count]).opacity(0.8)),
                           style: StrokeStyle(lineWidth: max(0.6, depth * 1.8), lineCap: .round))
        }
    }
    
    static func leaf(in context: inout GraphicsContext, origin: CGPoint, angle: CGFloat, length: CGFloat) {
        var local = context
        local.translateBy(x: origin.x, y: origin.y)
        local.rotate(by: .radians(Double(angle)))
        var shape = Path()
        shape.move(to: .zero)
        shape.addQuadCurve(to: CGPoint(x: length, y: 0), control: CGPoint(x: length * 0.45, y: -length * 0.5))
        shape.addQuadCurve(to: .zero, control: CGPoint(x: length * 0.55, y: length * 0.35))
        local.fill(shape, with: .linearGradient(Gradient(colors: [color(0x245836), color(0x6FA455)]),
                                                startPoint: .zero, endPoint: CGPoint(x: 0, y: -length * 0.4)))
        line([.zero, CGPoint(x: length * 0.9, y: 0)], in: &local, color: color(0xACCA78).opacity(0.65), width: 0.8)
        for i in 1..<5 {
            let x = length * CGFloat(i) / 6
            for side: CGFloat in [-1, 1] {
                line([CGPoint(x: x, y: 0), CGPoint(x: x + length * 0.14, y: side * length * 0.17)],
                     in: &local, color: color(0xA4C878).opacity(0.4), width: 0.5)
            }
        }
    }
    
    static func rose(in context: inout GraphicsContext, x: CGFloat, baseY: CGFloat, height: CGFloat, index: Int, time: CGFloat) {
        let topY = baseY - height
        let bend = (noise(index, 51) - 0.5) * 35
        var stem = Path()
        stem.move(to: CGPoint(x: x, y: baseY))
        stem.addCurve(to: CGPoint(x: x + bend, y: topY), control1: CGPoint(x: x - 12, y: baseY - height * 0.4),
                      control2: CGPoint(x: x + bend + 10, y: topY + height * 0.25))
        context.stroke(stem, with: .color(color(0x214C32)), style: StrokeStyle(lineWidth: 4, lineCap: .round))
        for j in 0..<4 {
            let y = baseY - height * (0.2 + CGFloat(j) * 0.17)
            let side: CGFloat = j % 2 == 0 ? -1 : 1
            leaf(in: &context, origin: CGPoint(x: x + bend * 0.5, y: y),
                 angle: side < 0 ? -.pi + 0.5 : -0.5, length: 28 + noise(index + j, 52) * 18)
            line([CGPoint(x: x, y: y + 10), CGPoint(x: x - side * 6, y: y + 5)],
                 in: &context, color: color(0x80965B), width: 1.5)
        }
        var flower = context
        flower.translateBy(x: x + bend, y: topY)
        flower.rotate(by: .radians(Double(sin(time * 2.7 + CGFloat(index)) * 0.13)))
        let bloom = 1 + sin(time * 1.8 + CGFloat(index)) * 0.06
        flower.scaleBy(x: bloom, y: bloom)
        let radius = 18 + noise(index, 53) * 13
        for j in 0..<5 {
            leaf(in: &flower, origin: .zero, angle: CGFloat(j) * .pi * 2 / 5,
                 length: radius * 1.15)
        }
        let pink = index % 3 == 0
        let palette: [UInt32] = pink
        ? [0x8D2851, 0xBD4775, 0xE9799C, 0xFFB1BF]
        : [0x640E2D, 0xA51D42, 0xD83E58, 0xF77980]
        for layer in 0..<4 {
            let count = 9 - layer
            let r = radius * (1 - CGFloat(layer) * 0.22)
            for j in 0..<count {
                var petalContext = flower
                petalContext.rotate(by: .radians(Double(j) * .pi * 2 / Double(count) + Double(layer) * 0.65))
                var petal = Path()
                petal.move(to: CGPoint(x: -r * 0.46, y: 0))
                petal.addCurve(to: CGPoint(x: r * 0.46, y: 0),
                               control1: CGPoint(x: -r * 1.2, y: -r * 1.35),
                               control2: CGPoint(x: r * 1.05, y: -r * 1.3))
                petal.addQuadCurve(to: CGPoint(x: -r * 0.46, y: 0), control: CGPoint(x: 0, y: r * 0.25))
                petalContext.fill(petal, with: .linearGradient(
                    Gradient(colors: [color(palette[min(3, layer + 1)]), color(palette[0])]),
                    startPoint: CGPoint(x: 0, y: -r), endPoint: CGPoint(x: 0, y: r * 0.3)))
                petalContext.stroke(petal, with: .color(color(palette[3]).opacity(0.45)), lineWidth: 0.65)
            }
        }
        flower.fill(Path(ellipseIn: CGRect(x: -2.5, y: -3, width: 5, height: 5)), with: .color(color(palette[0])))
        flower.fill(Path(ellipseIn: CGRect(x: radius * 0.4, y: -radius * 0.45, width: 3, height: 4)),
                    with: .color(.white.opacity(0.65)))
    }
}

private struct ForestDrive: View {
    @Environment(\.scenePhase) private var phase
    @State private var start = Date()
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60, paused: phase != .active)) { tick in
            let seconds = CGFloat(tick.date.timeIntervalSince(start))
            Canvas { context, size in
                context.withCGContext { cg in
                    DriveRenderer(c: cg, distance: seconds * 18).render(size)
                }
            }
        }
    }
}

private struct DriveRenderer {
    let c: CGContext
    let distance: CGFloat
    let space = CGColorSpaceCreateDeviceRGB()
    var bend: CGFloat { distance / 92 }
    var elevation: CGFloat { cos(distance * .pi / 108) }
    var sunY: CGFloat { 284 - 157 * elevation }
    var night: CGFloat {
        let t = max(0, min(1, 0.5 - elevation * 1.45))
        return t * t * (3 - 2 * t)
    }
    
    var sun: CGFloat { 307 + 64 * cos(bend) }
    
    func noise(_ i: Int) -> CGFloat {
        var x = UInt32(truncatingIfNeeded: i) &* 747796405 &+ 2891336453
        x = ((x >> ((x >> 28) + 4)) ^ x) &* 277803737
        return CGFloat((x >> 22) ^ x) / 4294967296
    }
    
    func color(_ rgb: Int, _ alpha: CGFloat = 1) -> CGColor {
        CGColor(red: CGFloat(rgb >> 16) / 255, green: CGFloat(rgb >> 8 & 255) / 255,
                blue: CGFloat(rgb & 255) / 255, alpha: alpha)
    }
    
    func gradient(_ colors: [CGColor], _ y: CGFloat, _ end: CGFloat) {
        let g = CGGradient(colorsSpace: space, colors: colors as CFArray, locations: nil)!
        c.drawLinearGradient(g, start: CGPoint(x: 0, y: y), end: CGPoint(x: 0, y: end),
                             options: [.drawsBeforeStartLocation, .drawsAfterEndLocation])
    }
    
    func glow(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ rgb: Int, _ a: CGFloat) {
        c.saveGState()
        c.translateBy(x: x, y: y)
        c.scaleBy(x: w, y: h)
        let colors = [color(rgb, a), color(rgb, a * 0.26), color(rgb, 0)]
        let g = CGGradient(colorsSpace: space, colors: colors as CFArray, locations: nil)!
        c.drawRadialGradient(g, startCenter: .zero, startRadius: 0, endCenter: .zero, endRadius: 1, options: [])
        c.restoreGState()
    }
    
    func fill(_ rgb: Int, _ a: CGFloat = 1) {
        c.setFillColor(color(rgb, a))
        c.fillPath()
    }
    
    func render(_ size: CGSize) {
        guard size.width > 0, size.height > 0 else { return }
        c.saveGState()
        c.setFillColor(color(0x07080c))
        c.fill(CGRect(origin: .zero, size: size))
        let scale = min(size.width / 1200, size.height / 590)
        c.translateBy(x: (size.width - 1200 * scale) / 2, y: (size.height - 700 * scale) / 2)
        c.scaleBy(x: scale, y: scale)
        c.clip(to: CGRect(x: 0, y: 55, width: 1200, height: 590))
        c.saveGState()
        c.translateBy(x: 0, y: sin(distance * 0.59) * 0.65 + sin(distance * 1.54) * 0.22)
        sky()
        road()
        c.addRect(CGRect(x: 0, y: 342, width: 1200, height: 365))
        fill(0x030b1d, night * 0.91)
        hillside()
        forest()
        headlights()
        c.restoreGState()
        c.saveGState()
        c.translateBy(x: 0, y: 49)
        interior()
        c.restoreGState()
        optics()
        c.setBlendMode(.softLight)
        c.setAlpha(0.055)
        c.draw(Self.grain, in: CGRect(x: 0, y: 0, width: 512, height: 512), byTiling: true)
        c.restoreGState()
    }
    
    static let starField = texture(2800, 720) { sky in
        sky.c.translateBy(x: 0, y: 720)
        sky.c.scaleBy(x: 2, y: -2)
        for i in 0..<9000 {
            let x = sky.noise(i) * 1400
            let y: CGFloat
            if i < 4800 {
                y = sky.noise(i + 10000) * 360
            } else {
                let scatter = sky.noise(i + 20000) + sky.noise(i + 30000) - 1
                y = 170 + (x - 700) * 0.52 + scatter * 108
            }
            let intensity = pow(sky.noise(i + 40000), 8)
            let r = 0.35 + intensity * (i < 4800 ? 0.98 : 0.39)
            let tint = [0xffe5bd, 0xb6dfff, 0xf2f8ff][i % 3]
            if intensity > 0.88 && i < 4800 {
                sky.glow(x, y, 5, 5, tint, 0.55)
            }
            sky.c.setFillColor(sky.color(tint, 0.45 + intensity * 0.55))
            sky.c.fillEllipse(in: CGRect(x: x - r, y: y - r, width: r * 2, height: r * 2))
        }
    }
    
    static let summit = texture(1440, 600) { mountain in
        let g = mountain.c
        g.translateBy(x: 0, y: 600)
        g.scaleBy(x: 2, y: -2)
        for layer in 0..<3 {
            let peak: CGFloat = [193, 478, 339][layer]
            let top: CGFloat = [107, 82, 29][layer]
            for row in 0..<540 {
                let depth = CGFloat(row) / 2
                let half = depth * 0.92 + 3 * sin(depth * 0.32)
                for j in -44...44 {
                    let u = CGFloat(j) / 44
                    let x = peak + u * half
                    let fold = sin(u * 17 + depth * 0.031) + sin(u * 40 - depth * 0.055) * 0.47
                    let grit = mountain.noise(row * 100 + j)
                    let lit = fold + grit - u > 0.85
                    let snow = depth < 70 + fold * 22 + grit * 14
                    let tint = snow ? (lit ? 0xf2c6b7 : 0x968da6) : (lit ? 0x936e65 : 0x514762)
                    g.setFillColor(mountain.color(tint))
                    g.fill(CGRect(x: x, y: top + depth, width: half / 44 + 1, height: 1))
                }
            }
            for i in 0..<1440 {
                let x = CGFloat(i) / 2
                let dx = x - peak
                let seed = i + layer * 2000
                let rough = sin(dx * 0.17) * 4 + sin(dx * 0.051) * 8 + mountain.noise(seed) * 4
                let y = top + abs(dx) * 1.05 + rough
                guard y < 300 else { continue }
                for j in 0..<24 {
                    let t = CGFloat(j) / 24
                    let slope = (dx < 0 ? -1.0 : 1.0) * 232 + 85 * sin(dx * 0.063 + t * 3)
                    let start = y + t * 260
                    let fold = dx + t * slope * 0.3
                    let shade = sin(fold * 0.21) + sin(fold * 0.65) * 0.6 + mountain.noise(seed + j) * 1.2
                    let lit = shade + (dx < 0 ? 0.6 : -0.8) > 0.8
                    let snow = start < top + 74 + shade * 18 + 17 * sin(dx * 0.18)
                    let rgb = snow ? (lit ? 0xf6c9b5 : 0x93859b) : (lit ? 0x926d64 : 0x53485d)
                    g.setStrokeColor(mountain.color(rgb, 0.75))
                    g.setLineWidth(1.4)
                    g.move(to: CGPoint(x: x + slope * t * 0.52, y: start))
                    g.addLine(to: CGPoint(x: x + slope * (t + 0.05) * 0.52, y: start + 14))
                    g.strokePath()
                }
            }
        }
    }
    
    static let goldTrees = (0..<4).map { variant in
        texture(480, 1200) { tree in
            let g = tree.c
            let seed = variant * 30000
            for j in 0..<95 {
                let key = seed + j * 200
                let y = 300 + tree.noise(key) * 830
                let span = min(1, (1200 - y) / 270) * (0.76 + 0.23 * sin(y / 91))
                let x = 240 + (tree.noise(key + 1) - 0.5) * 370 * span
                g.move(to: CGPoint(x: 240, y: y - 180))
                g.addQuadCurve(to: CGPoint(x: x, y: y), control: CGPoint(x: x, y: y - 95))
                g.setStrokeColor(tree.color(0x483326))
                g.setLineWidth(3)
                g.strokePath()
                for k in 0..<96 {
                    let u = x + 104 * (tree.noise(key + k + 3) - 0.5)
                    let v = y + 144 * (tree.noise(key + k + 100) - 0.5)
                    g.addEllipse(in: CGRect(x: u, y: v, width: 5 + CGFloat(k % 11), height: 9))
                    if k % 24 == 23 {
                        tree.fill([0x65371a, 0xb56613, 0xf09b18, 0xffda63][k / 24], 0.85)
                    }
                }
            }
            g.move(to: CGPoint(x: 224, y: 0))
            g.addLine(to: CGPoint(x: 243, y: 1140))
            g.addLine(to: CGPoint(x: 254, y: 0))
            tree.fill(0x38281f)
        }
    }
    
    static let crags = (0..<5).map { index in
        texture(512, 512) { rock in
            let g = rock.c
            for i in 0..<110 {
                let key = index * 1000 + i
                let x = 70 + rock.noise(key) * 380
                let y = 50 + rock.noise(key + 120) * 385
                let r = 16 + rock.noise(key + 220) * 61
                g.move(to: CGPoint(x: x - r, y: y - r))
                g.addLine(to: CGPoint(x: x - r * 0.6, y: y + r * 0.4))
                g.addLine(to: CGPoint(x: x + r * 0.7, y: y + r))
                g.addLine(to: CGPoint(x: x + r, y: y - r))
                rock.fill([0x24272a, 0x353437, 0x41403b, 0x242b25][i % 4])
                g.move(to: CGPoint(x: x - r, y: y - r))
                g.addLine(to: CGPoint(x: x - r * 0.6, y: y + r * 0.4))
                g.addLine(to: CGPoint(x: x + r * 0.7, y: y + r))
                g.addLine(to: CGPoint(x: x - r * 0.4, y: y + r * 0.18))
                rock.fill(0xc09158, 0.14 + rock.noise(key) * 0.36)
            }
        }
    }
    
    func hillside() {
        let first = Int(distance / 2)
        c.saveGState()
        c.setAlpha(1 - night * 0.97)
        for i in stride(from: first + 80, through: first, by: -1) {
            let z = CGFloat(i * 2) - distance
            guard z > 3 else { continue }
            let s = 760 / z
            let foot = project(z, 2.88 + noise(i) * 0.55)
            let h = s * (4 + 2.3 * sin(CGFloat(i) / 6) + noise(i + 82))
            c.draw(Self.crags[i % 5], in: CGRect(x: foot.x + s * 1.7, y: foot.y - h, width: s * 7, height: h))
            c.draw(Self.crags[(i + 2) % 5], in: CGRect(x: foot.x, y: foot.y - h * 0.27, width: s * 3.5, height: h * 0.27))
        }
        c.restoreGState()
    }
    
    func sky() {
        gradient([color(0x20364e), color(0x838897), color(0xf59469), color(0xffde95)], -5, 345)
        c.saveGState()
        c.setAlpha(max(0, elevation))
        gradient([color(0x165086), color(0x69aedb), color(0xffe6c0)], 0, 345)
        c.setAlpha(night)
        gradient([color(0x020414), color(0x0a1637), color(0x345182)], -5, 345)
        if night > 0 {
            let drift = 55 * cos(bend)
            glow(600 + drift, 126, 220, 115, 0x635499, 0.38)
            c.draw(Self.starField, in: CGRect(x: drift - 100, y: -4, width: 1400, height: 360))
            for i in 0..<85 {
                let x = 110 + noise(i) * 980 + drift
                let y = 30 + noise(i + 600) * 225
                let light = 0.64 + 0.35 * sin(distance * 0.18 + CGFloat(i))
                glow(x, y, 6, 6, 0xaedfff, light)
                c.setFillColor(color(0xffffff, light))
                c.fillEllipse(in: CGRect(x: x - 1, y: y - 1, width: 2, height: 2))
            }
        }
        c.restoreGState()
        glow(sun, sunY, 570, 300, 0xffac48, (1 - night) * (0.98 - max(0, elevation) * 0.58))
        glow(sun, sunY, 240, 170, 0xffaa46, 1 - night)
        glow(sun, sunY, 78, 78, 0xffec8c, 1 - night)
        c.addEllipse(in: CGRect(x: sun - 21, y: sunY - 21, width: 42, height: 42))
        fill(0xfffee2, 1 - night)
        for i in 0..<95 {
            let x = noise(i) * 1450 - 125 + 50 * cos(bend)
            let y = 65 + noise(i + 100) * 184
            c.addEllipse(in: CGRect(x: x, y: y, width: 12 + noise(i + 234) * 202, height: 1 + noise(i + 83) * 6))
        }
        fill(0xffdfb0, 0.19 * (1 - night))
        c.saveGState()
        c.setAlpha(0.95)
        c.draw(Self.summit, in: CGRect(x: 350 + 53 * cos(bend), y: 79, width: 720, height: 268))
        if night > 0 {
            c.clip(to: CGRect(x: 350 + 53 * cos(bend), y: 79, width: 720, height: 268), mask: Self.summit)
            c.setFillColor(color(0x09152d, 0.87 * night))
            c.fill(CGRect(x: 0, y: 0, width: 1200, height: 350))
        }
        c.restoreGState()
        for layer in 0..<4 {
            c.move(to: CGPoint(x: -5, y: 400))
            for i in -16...216 {
                let x = CGFloat(i * 6) + 50 * cos(bend)
                let ridge = sin(CGFloat(i) * 0.067 + CGFloat(layer)) * 16 + sin(CGFloat(i) * 0.19) * 5
                let y = 302 + CGFloat(layer * 15) + ridge - abs(x - 460) * 0.09
                c.addLine(to: CGPoint(x: x, y: y - noise(i + layer * 71) * 7))
            }
            c.addLine(to: CGPoint(x: 1210, y: 400))
            let ridgePath = c.path!
            fill([0xb57567, 0x955f57, 0x654952, 0x433b40][layer])
            c.addPath(ridgePath)
            fill([0x263859, 0x1c2946, 0x121e35, 0x0c1527][layer], night)
        }
        for i in -6...85 {
            let x = CGFloat(i * 15) + 57 * cos(bend)
            let h = 15 + noise(i + 560) * 54 + abs(x - 600) * 0.045
            c.setAlpha(0.52)
            c.draw(Self.pines[abs(i) % 8], in: CGRect(x: x - h / 4, y: 345 - h, width: h / 2, height: h))
        }
        c.setAlpha(1)
    }
    
    func headlights() {
        guard night > 0 else { return }
        c.saveGState()
        c.setBlendMode(.screen)
        strip(2.31, 2.42, 5, 34)
        fill(0xd9ecff, night * 0.27)
        strip(-1.46, -1.36, 5, 34)
        strip(-1.25, -1.15, 5, 34)
        fill(0xffd689, night * 0.34)
        for x: CGFloat in [495, 705] {
            glow(x, 471, 246, 102, 0xffefcb, night * 0.39)
            glow(x, 408, 134, 44, 0xc9dcff, night * 0.19)
        }
        c.restoreGState()
    }
    
    func project(_ z: CGFloat, _ lateral: CGFloat) -> CGPoint {
        let s = 760 / z
        let curve = 13 * (sin(bend + z / 92) - sin(bend) - z / 92 * cos(bend))
        return CGPoint(x: 600 + (lateral + curve) * s, y: 339 + 1.45 * s)
    }
    
    func strip(_ a: CGFloat, _ b: CGFloat, _ near: CGFloat = 3, _ far: CGFloat = 320) {
        let steps = far - near > 10 ? 70 : 1
        for side in 0...1 {
            for i in 0...steps {
                let t = CGFloat(side == 0 ? i : steps - i) / CGFloat(steps)
                let z = near * pow(far / near, t)
                let p = project(z, side == 0 ? a : b)
                if side == 0 && i == 0 { c.move(to: p) } else { c.addLine(to: p) }
            }
        }
        c.closePath()
    }
    
    func road() {
        c.saveGState()
        c.clip(to: CGRect(x: 0, y: 342, width: 1200, height: 400))
        gradient([color(0xa37445), color(0x57442b), color(0x201f1b)], 340, 535)
        glow(sun, 348, 380, 65, 0xffbd57, 0.36)
        for i in 0..<16 {
            let z = CGFloat(i * 4 + 16) - distance.truncatingRemainder(dividingBy: 4)
            let y = 339 + 1102 / z
            let h = 645 / z
            let x = 72 * cos(bend) - 110 - 150 * noise(Int(distance / 4) + i)
            c.setAlpha(min(0.42, (z - 12) / 8, (76 - z) / 20))
            for column in 0..<5 {
                c.draw(Self.grass, in: CGRect(x: x + CGFloat(column * 344), y: y - h, width: 410, height: h))
            }
        }
        c.setAlpha(1)
        strip(-5.35, 2.85)
        fill(0x433934)
        strip(-5.1, 2.6)
        c.clip()
        gradient([color(0x826c65), color(0x413c40), color(0x272731)], 340, 520)
        glow(420, 403, 220, 172, 0xffbd75, 0.23)
        for x: CGFloat in [-4.2, -2.6, -0.83, 0.83] {
            strip(x - 0.19, x + 0.19)
        }
        fill(0x1a1921, 0.055)
        strip(-4.92, -4.81)
        strip(2.31, 2.42)
        fill(0xffebc4, 0.82)
        strip(-1.46, -1.36, 3, 320)
        strip(-1.25, -1.15, 3, 320)
        fill(0xd6a335, 0.7)
        for i in 0..<720 {
            let z = 4 + (noise(i) * 24 - distance).truncatingRemainder(dividingBy: 24) + 24
            let depth = 4 + (z - 4).truncatingRemainder(dividingBy: 24)
            let p = project(depth, noise(i + 800) * 8 - 5.2)
            c.addRect(CGRect(origin: p, size: CGSize(width: 9 / depth, height: 5 / depth)))
        }
        fill(0xffdbb0, 0.19)
        c.restoreGState()
    }
    
    static func texture(_ width: Int, _ height: Int, _ paint: (DriveRenderer) -> Void) -> CGImage {
        let bitmap = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                               bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                               bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        bitmap.translateBy(x: 0, y: CGFloat(height))
        bitmap.scaleBy(x: 1, y: -1)
        paint(DriveRenderer(c: bitmap, distance: 0))
        return bitmap.makeImage()!
    }
    
    static let pines = (0..<8).map { variant in
        texture(480, 1200) { tree in
            tree.pine(variant)
        }
    }
    
    static let nightPines = pines.map { pine in
        texture(pine.width, pine.height) { tree in
            let rect = CGRect(x: 0, y: 0, width: pine.width, height: pine.height)
            tree.c.translateBy(x: 0, y: rect.height)
            tree.c.scaleBy(x: 1, y: -1)
            tree.c.clip(to: rect, mask: pine)
            tree.c.setFillColor(tree.color(0x050c19))
            tree.c.fill(rect)
        }
    }
    
    func pine(_ variant: Int) {
        let seed = variant * 100000
        let lean = noise(seed) * 36 - 18
        func axis(_ y: CGFloat) -> CGFloat { 240 + lean * y / 1200 + 2 * sin(y / 104) }
        for band in 0..<16 {
            let u = CGFloat(band) / 16
            for j in 0...120 {
                let y = CGFloat(j * 10)
                let r = 15 * (1 - y / 1230) + 9 * exp(-y / 38)
                let x = axis(y) + (2 * u - 1) * r
                c.addRect(CGRect(x: x, y: y, width: r / 8 + 1, height: 11))
            }
            fill([0xfeb453, 0xb15d29, 0x633926, 0x452b22, 0x332323, 0x261d20, 0x19181b, 0x16171a][min(7, band)])
        }
        for i in 0..<1000 {
            let y = noise(seed + i) * 950
            let x = axis(y) + (noise(seed + i + 1200) - 0.5) * 29 * (1 - y / 1200)
            c.addRect(CGRect(x: x, y: y, width: 2, height: 2 + noise(i) * 19))
        }
        fill(0x080b11, 0.48)
        let bottom = 170 + noise(seed + 6) * 370
        for j in 0..<174 {
            let key = seed + j * 397
            let y = 98 + CGFloat(j) * 6.3
            let side: CGFloat = j.isMultiple(of: 2) ? 1 : -1
            let t = (1200 - y) / 1200
            let length = (12 + 222 * pow(t, 0.7)) * (0.24 + noise(key) * 0.76)
            let bare = y < bottom || noise(key + 1) < 0.12
            let span = bare ? length * 0.46 : length
            let slope = noise(key + 2) * 0.58 - t * 0.7
            func tip(_ f: CGFloat) -> CGPoint {
                let rise = f * slope + f * f * 0.28
                return CGPoint(x: axis(y) + side * span * f, y: y + span * rise)
            }
            c.move(to: tip(0))
            c.addQuadCurve(to: tip(1), control: tip(0.55))
            c.setLineWidth(0.9 + t * 4)
            c.setStrokeColor(color(0x282021))
            c.strokePath()
            guard !bare else { continue }
            for k in 0..<60 {
                let n = key + k * 5
                let p = tip(noise(n + 4))
                let w = (5 + 24 * noise(n + 5)) * min(1, t * 9)
                let dy = (noise(n + 6) - 0.53) * 1.9
                c.move(to: CGPoint(x: p.x, y: p.y - 4))
                c.addLine(to: CGPoint(x: p.x + side * w, y: p.y + w * dy))
                c.addLine(to: CGPoint(x: p.x, y: p.y + 6))
                c.closePath()
            }
            let shades = [0x0d191b, 0x152021, 0x192520, 0x263025, 0x353428]
            fill(side < 0 && j % 7 == 0 ? 0x694728 : shades[Int(noise(key + 3) * 4.99)], 0.92)
        }
    }
    
    static let grass = texture(640, 128) { field in
        for i in 0..<3600 {
            let x = 36 + field.noise(i) * 568
            let h = 5 + field.noise(i + 4100) * (62 + 36 * sin(x / 37))
            let y = 27 + field.noise(i + 16000) * 24 + 10 * sin(x / 24)
            let dx = field.noise(i + 8100) * 34 - 17
            field.c.move(to: CGPoint(x: x, y: y - 19))
            field.c.addLine(to: CGPoint(x: x + dx, y: y + h * 0.65))
            field.c.addLine(to: CGPoint(x: x + 4, y: y - 19))
            if i % 120 == 119 {
                field.fill([0x27231b, 0x443723, 0x604921, 0x81532c, 0xce9443][i / 120 % 5], 0.68)
            }
        }
    }
    
    static let grain = texture(512, 512) { field in
        let pixels = field.c.data!.assumingMemoryBound(to: UInt8.self)
        for i in 0..<(512 * 512) {
            let v = UInt8(field.noise(i) * 255)
            for j in 0..<3 { pixels[i * 4 + j] = v }
            pixels[i * 4 + 3] = 255
        }
    }
    
    func groundCover() {
        let first = Int(distance)
        for i in stride(from: first + 94, through: first, by: -1) {
            let z = CGFloat(i) - distance
            guard z > 4 else { continue }
            let scale = 760 / z
            let offset = noise(i * 37 - 1) * 1.6
            let p = project(z, -5.15 - offset)
            let w = scale * (6 + noise(i) * 7)
            let h = scale * (0.18 + noise(i - 1) * 0.38)
            c.draw(Self.grass, in: CGRect(x: p.x - w * 0.9, y: p.y - h * 0.67, width: w, height: h))
        }
    }
    
    func forest() {
        var transmission = max(0, min(1, (282 - sunY) / 48))
        let first = Int(floor(distance / 4))
        for i in stride(from: first + 66, through: first, by: -1) {
            let z = CGFloat(i * 4) - distance + noise(i + 421) * 2
            guard z > 2 else { continue }
            let left = i.isMultiple(of: 2)
            let offset = noise(i + 702) * 11
            let base = project(z, left ? -6 - offset : 3.6 + offset)
            let s = 760 / z
            let height = s * (10 + noise(i) * 14)
            if left && z < 130 {
                let fade = min(1, (130 - z) / 45)
                let width = s * 0.48
                c.saveGState()
                c.translateBy(x: base.x, y: base.y)
                c.rotate(by: 0.09)
                c.setAlpha(0.32 * fade)
                c.setFillColor(color(0x141325))
                c.fill(CGRect(x: 0, y: 0, width: 52 * s, height: width))
                c.setAlpha(0.13 * fade)
                c.fill(CGRect(x: 0, y: -width * 0.4, width: 52 * s, height: width * 1.8))
                c.restoreGState()
            }
            guard base.x > -height * 0.22, base.x < 1200 + height * 0.22 else { continue }
            if base.y - height < sunY {
                let gap = abs(base.x - sun) - height * 0.011
                transmission *= max(0.09, min(1, (gap + 21) / 42))
            }
            c.saveGState()
            c.setAlpha(min(1, (266 - z) / 70) * (0.36 + 0.64 * exp(-z / 88)))
            c.translateBy(x: base.x, y: base.y)
            c.scaleBy(x: left ? -1 : 1, y: 1)
            let w = height * (0.34 + 0.17 * noise(i + 403))
            let rect = CGRect(x: -w / 2, y: -height, width: w, height: height)
            let autumn = i % 5 == 2 || i % 7 == 3
            let tree = autumn ? Self.goldTrees[i % 4] : Self.pines[i % 8]
            if autumn {
                c.setAlpha((1 - night) * min(1, (266 - z) / 80))
            }
            c.draw(tree, in: rect)
            
            if night > 0 {
                c.setAlpha(night * min(0.92, (266 - z) / 150))
                if autumn {
                    c.clip(to: rect, mask: tree)
                    c.setFillColor(color(0x060e20))
                    c.fill(rect)
                } else {
                    c.draw(Self.nightPines[i % 8], in: rect)
                }
            }
            c.restoreGState()
        }
        c.saveGState()
        c.addRect(CGRect(x: 0, y: 342, width: 1200, height: 350))
        strip(-5.05, 2.56)
        c.clip(using: .evenOdd)
        c.setAlpha(0.77 - night * 0.73)
        groundCover()
        c.restoreGState()
        glow(sun, 336, 300, 42, 0xffb563, 0.21 * (1 - night))
        c.saveGState()
        c.setBlendMode(.screen)
        glow(sun, sunY, 375, 279, 0xff8331, 0.65 * transmission)
        glow(sun, sunY, 890, 5, 0xffcc82, 0.88 * transmission)
        glow(sun, sunY - 2, 680, 21, 0xff6026, 0.42 * transmission)
        for i in 1...6 {
            let f = CGFloat(i) * 0.37
            let r = noise(i) * 43 + 6
            glow(sun + (600 - sun) * f, sunY + (350 - sunY) * f, r, r * 1.45,
                 i.isMultiple(of: 2) ? 0x57d2e9 : 0xff913b, transmission * 0.24)
        }
        c.restoreGState()
    }
    
    func driverWindow() {
        c.saveGState()
        c.move(to: CGPoint(x: 0, y: 228))
        c.addQuadCurve(to: CGPoint(x: 240, y: 557), control: CGPoint(x: 109, y: 414))
        c.addLine(to: CGPoint(x: 0, y: 608))
        c.closePath()
        c.clip()
        gradient([color(0x203448, 0.16), color(0x0a1625, 0.52)], 290, 520)
        
        c.move(to: CGPoint(x: 71, y: 503))
        c.addQuadCurve(to: CGPoint(x: 194, y: 535), control: CGPoint(x: 149, y: 505))
        c.addLine(to: CGPoint(x: 201, y: 586))
        c.addLine(to: CGPoint(x: 106, y: 548))
        fill(0x080e17)
        
        c.move(to: CGPoint(x: -12, y: 436))
        c.addCurve(to: CGPoint(x: 126, y: 486), control1: CGPoint(x: 72, y: 427), control2: CGPoint(x: 108, y: 444))
        c.addQuadCurve(to: CGPoint(x: 101, y: 539), control: CGPoint(x: 148, y: 528))
        c.addLine(to: CGPoint(x: -12, y: 551))
        c.closePath()
        c.clip()
        gradient([color(0x987b62), color(0x283545), color(0x090f19), color(0x02060b)], 432, 534)
        c.move(to: CGPoint(x: -8, y: 447))
        c.addCurve(to: CGPoint(x: 110, y: 487), control1: CGPoint(x: 61, y: 437), control2: CGPoint(x: 94, y: 454))
        c.addQuadCurve(to: CGPoint(x: 90, y: 525), control: CGPoint(x: 124, y: 517))
        c.addLine(to: CGPoint(x: -8, y: 537))
        c.closePath()
        c.clip()
        gradient([color(0x526982), color(0xffca86), color(0x624627), color(0x24232a)], 444, 524)
        func reflected(_ z: CGFloat, _ x: CGFloat) -> CGPoint {
            let p = project(-z, x)
            return CGPoint(x: 84 + (600 - p.x) * 0.119, y: 478 + (339 - p.y) * 0.15)
        }
        for edge: CGFloat in [-5.1, -4.9] {
            for j in 0...48 {
                let step = CGFloat(min(j, 48 - j))
                let z = 2 + step * step * 0.28
                let x = j <= 24 ? edge : (edge == -5.1 ? 2.6 : -4.77)
                let p = reflected(z, x)
                if j == 0 { c.move(to: p) } else { c.addLine(to: p) }
            }
            fill(edge == -5.1 ? 0x373844 : 0xe8cf9d)
        }
        let last = Int(distance / 8)
        for index in (last - 20)...last {
            let i = index * 2
            let z = distance - CGFloat(i * 4) - noise(i + 421) * 2
            guard z > 3 else { continue }
            let p = reflected(z, -6 - noise(i + 702) * 11)
            let h = 96 / z * (10 + noise(i) * 14)
            let tree = i % 5 == 2 || i % 7 == 3 ? Self.goldTrees[(i % 4 + 4) % 4] : Self.pines[(i % 8 + 8) % 8]
            c.draw(tree, in: CGRect(x: p.x - h * 0.21, y: p.y - h, width: h * 0.42, height: h))
        }
        glow(31, 472, 59, 24, 0xffac43, 0.5)
        c.addRect(CGRect(x: 0, y: 430, width: 130, height: 121))
        fill(0x03112a, night * 0.8)
        c.move(to: CGPoint(x: 93, y: 448))
        c.addQuadCurve(to: CGPoint(x: 76, y: 538), control: CGPoint(x: 98, y: 486))
        c.addLine(to: CGPoint(x: 133, y: 538))
        c.addLine(to: CGPoint(x: 133, y: 448))
        fill(0x182435)
        c.restoreGState()
        
        c.saveGState()
        c.move(to: CGPoint(x: -10, y: 163))
        c.addCurve(to: CGPoint(x: 312, y: 536), control1: CGPoint(x: 76, y: 301), control2: CGPoint(x: 215, y: 473))
        c.addQuadCurve(to: CGPoint(x: 0, y: 601), control: CGPoint(x: 147, y: 553))
        c.addLine(to: CGPoint(x: 0, y: 556))
        c.addQuadCurve(to: CGPoint(x: 139, y: 525), control: CGPoint(x: 156, y: 549))
        c.addQuadCurve(to: CGPoint(x: -10, y: 343), control: CGPoint(x: 112, y: 483))
        c.closePath()
        c.clip()
        c.saveGState()
        c.translateBy(x: 135, y: 407)
        c.rotate(by: 0.89)
        gradient([color(0x030810), color(0x121e29), color(0x25303b), color(0x101722), color(0x04070c)], -44, 70)
        c.restoreGState()
        c.move(to: CGPoint(x: -8, y: 205))
        c.addQuadCurve(to: CGPoint(x: 280, y: 544), control: CGPoint(x: 146, y: 435))
        c.setLineWidth(16)
        c.setStrokeColor(color(0x080b10))
        c.strokePath()
        c.move(to: CGPoint(x: -5, y: 314))
        c.addQuadCurve(to: CGPoint(x: 176, y: 539), control: CGPoint(x: 118, y: 452))
        c.setLineWidth(6)
        c.setStrokeColor(color(0x090f16))
        c.strokePath()
        c.restoreGState()
        c.move(to: CGPoint(x: 0, y: 557))
        c.addQuadCurve(to: CGPoint(x: 380, y: 520), control: CGPoint(x: 225, y: 517))
        c.addLine(to: CGPoint(x: 354, y: 624))
        c.addLine(to: CGPoint(x: 0, y: 624))
        c.closePath()
        c.saveGState()
        c.clip()
        gradient([color(0x323843), color(0x121a26), color(0x060a11)], 520, 598)
        c.restoreGState()
    }
    
    func interior() {
        c.saveGState()
        c.move(to: CGPoint(x: 0, y: 535))
        c.addQuadCurve(to: CGPoint(x: 1200, y: 535), control: CGPoint(x: 580, y: 452))
        c.addLine(to: CGPoint(x: 1200, y: 710))
        c.addLine(to: CGPoint(x: 0, y: 710))
        c.clip()
        gradient([color(0xffcc86), color(0x665455), color(0x151925)], 493, 550)
        glow(sun, 507, 180, 18, 0xffb853, 0.95)
        c.move(to: CGPoint(x: 0, y: 538))
        c.addCurve(to: CGPoint(x: 1200, y: 549), control1: CGPoint(x: 340, y: 486), control2: CGPoint(x: 790, y: 559))
        c.addLine(to: CGPoint(x: 1200, y: 710))
        c.addLine(to: CGPoint(x: 0, y: 710))
        c.clip()
        gradient([color(0x735448), color(0x262329), color(0x090c12)], 505, 596)
        c.restoreGState()
        
        driverWindow()
        c.saveGState()
        c.translateBy(x: 80, y: -65)
        c.addRect(CGRect(x: 930, y: 0, width: 30, height: 84))
        c.addPath(CGPath(roundedRect: CGRect(x: 789, y: 58, width: 313, height: 87), cornerWidth: 21, cornerHeight: 21, transform: nil))
        fill(0x0d0d12)
        c.saveGState()
        c.addPath(CGPath(roundedRect: CGRect(x: 798, y: 66, width: 294, height: 69), cornerWidth: 15, cornerHeight: 15, transform: nil))
        c.clip()
        gradient([color(0x283747), color(0xcf9472), color(0x45312d)], 66, 132)
        func behind(_ z: CGFloat, _ x: CGFloat) -> CGPoint {
            let p = project(-z, x)
            return CGPoint(x: 945 + (p.x - 600) * 0.25, y: 99 + (339 - p.y) * 0.29)
        }
        for lane: CGFloat in [0, -4.9, 2.39, -1.46, -1.25] {
            let edges: [CGFloat] = lane == 0 ? [-5.1, 2.6] : [lane, lane + 0.12]
            for j in 0...64 {
                let index = j <= 32 ? j : 64 - j
                let z = 7 + CGFloat(index * index) / 5
                let point = behind(z, edges[j <= 32 ? 0 : 1])
                if j == 0 { c.move(to: point) } else { c.addLine(to: point) }
            }
            fill(lane == 0 ? 0x29262c : (abs(lane) < 2 ? 0xc29e47 : 0xcabeb4))
        }
        let last = Int(distance / 4)
        for i in (last - 48)...last {
            let z = distance - CGFloat(i * 4) - noise(i + 421) * 2
            guard z > 3 else { continue }
            let offset = noise(i + 702) * 11
            let base = behind(z, i.isMultiple(of: 2) ? -6 - offset : 3.6 + offset)
            let h = 195 / z * (10 + noise(i) * 14)
            let reflectedTree = i % 5 == 2 || i % 7 == 3 ? Self.goldTrees[(i % 4 + 4) % 4] : Self.pines[(i % 8 + 8) % 8]
            c.draw(reflectedTree, in: CGRect(x: base.x - h * 0.2, y: base.y - h, width: h * 0.4, height: h))
        }
        c.addRect(CGRect(x: 798, y: 66, width: 294, height: 69))
        fill(0x020b20, night * 0.83)
        glow(900, 98, 160, 23, 0xeeb699, 0.25 * (1 - night))
        c.restoreGState()
        c.restoreGState()
        
        c.saveGState()
        c.move(to: CGPoint(x: 620, y: 585))
        c.addQuadCurve(to: CGPoint(x: 1200, y: 557), control: CGPoint(x: 1000, y: 590))
        c.setLineWidth(5)
        c.setStrokeColor(color(0x08090e))
        c.strokePath()
        for i in 0..<60 {
            let x = CGFloat(i * 9 + 650)
            let y = 596 - pow((x - 740) / 96, 2)
            c.addRect(CGRect(x: x, y: y, width: 5, height: 1))
        }
        fill(0xad8067, 0.63)
        c.addPath(CGPath(roundedRect: CGRect(x: 740, y: 627, width: 372, height: 64), cornerWidth: 15, cornerHeight: 15, transform: nil))
        c.clip()
        gradient([color(0x574442), color(0x090a10), color(0x30282a)], 627, 691)
        for i in 0..<6 {
            c.addRect(CGRect(x: 745, y: 632 + i * 10, width: 362, height: 7))
        }
        fill(0x06070c)
        c.restoreGState()
        c.move(to: CGPoint(x: 0, y: 535))
        c.addQuadCurve(to: CGPoint(x: 1200, y: 535), control: CGPoint(x: 580, y: 452))
        c.addLine(to: CGPoint(x: 1200, y: 700))
        c.addLine(to: CGPoint(x: 0, y: 700))
        fill(0x020718, night * 0.79)
        c.addEllipse(in: CGRect(x: 176, y: 548, width: 482, height: 282))
        fill(0x08090e)
        for x: CGFloat in [334, 500] {
            let center = CGPoint(x: x, y: 690)
            glow(x, 690, 80, 80, 0x37506a, 0.48)
            c.setLineWidth(3)
            c.setStrokeColor(color(0x665653))
            c.strokeEllipse(in: CGRect(x: x - 73, y: 617, width: 146, height: 146))
            for i in 0...48 {
                let a = CGFloat(i) * .pi / 48 + .pi
                let r: CGFloat = i.isMultiple(of: 4) ? 54 : 61
                c.move(to: CGPoint(x: x + r * cos(a), y: 690 + r * sin(a)))
                c.addLine(to: CGPoint(x: x + 65 * cos(a), y: 690 + 65 * sin(a)))
            }
            c.setLineWidth(2)
            c.setStrokeColor(color(0xffd49b, 0.8))
            c.strokePath()
            c.move(to: center)
            c.addLine(to: CGPoint(x: x - 29 + 3 * sin(bend * 4), y: 638))
            c.setShadow(offset: .zero, blur: 6, color: color(0xff5111))
            c.setStrokeColor(color(0xff5124))
            c.strokePath()
            c.setShadow(offset: .zero, blur: 0, color: nil)
            c.addEllipse(in: CGRect(x: x - 9, y: 681, width: 18, height: 18))
            fill(0x211e22)
        }
        for (width, rgb) in [(47, 0xae7650), (45, 0x33272a), (37, 0x0c0d12)] {
            c.setLineWidth(CGFloat(width))
            c.setStrokeColor(color(rgb))
            c.strokeEllipse(in: CGRect(x: 164, y: 499 + CGFloat(47 - width), width: 506, height: 508))
        }
    }
    
    func optics() {
        c.saveGState()
        c.setBlendMode(.screen)
        glow(sun, 510, 255, 30, 0xef8842, 0.23 * (1 - night))
        glow(347, 476, 360, 33, 0xffaa62, 0.09)
        for i in 0..<230 {
            let x = 146 + noise(i) * 900
            let y = 62 + noise(i + 900) * 411
            let r = 0.4 + noise(i + 303) * 1.8
            c.addEllipse(in: CGRect(x: x, y: y, width: r, height: r))
        }
        fill(0xffd699, 0.22)
        c.restoreGState()
        let colors = [color(0, 0), color(0x040511, 0.54)]
        let g = CGGradient(colorsSpace: space, colors: colors as CFArray, locations: nil)!
        let center = CGPoint(x: 600, y: 330)
        c.drawRadialGradient(g, startCenter: center, startRadius: 285, endCenter: center, endRadius: 705, options: [])
    }
}

private struct GlassAtrium: View {
    @Environment(\.scenePhase) private var phase
    @State private var start = Date()
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60, paused: phase != .active)) { tick in
            let seconds = CGFloat(tick.date.timeIntervalSince(start))
            Canvas { context, size in
                context.withCGContext { cg in
                    AtriumRenderer(c: cg, time: seconds).render(size)
                }
            }
        }
    }
}

private struct AtriumRenderer {
    let c: CGContext
    let time: CGFloat
    let space = CGColorSpaceCreateDeviceRGB()
    
    func color(_ hex: Int, _ alpha: CGFloat = 1) -> CGColor {
        CGColor(red: CGFloat(hex >> 16) / 255, green: CGFloat(hex >> 8 & 255) / 255,
                blue: CGFloat(hex & 255) / 255, alpha: alpha)
    }
    
    func noise(_ i: Int) -> CGFloat {
        var n = UInt32(truncatingIfNeeded: i) &* 747796405 &+ 2891336453
        n = ((n >> ((n >> 28) + 4)) ^ n) &* 277803737
        return CGFloat((n >> 22) ^ n) / 4294967296
    }
    
    func paint(_ tint: Int, _ alpha: CGFloat = 1) {
        c.setFillColor(color(tint, alpha))
        c.fillPath()
    }
    
    func line(_ tint: Int, _ width: CGFloat, _ alpha: CGFloat = 1) {
        c.setStrokeColor(color(tint, alpha))
        c.setLineWidth(width)
        c.strokePath()
    }
    
    func polygon(_ points: [(CGFloat, CGFloat)]) {
        c.addLines(between: points.map { CGPoint(x: $0.0, y: $0.1) })
        c.closePath()
    }
    
    func band(_ rect: CGRect, _ colors: [Int], vertical: Bool = false) {
        c.saveGState()
        c.clip(to: rect)
        let g = CGGradient(colorsSpace: space, colors: colors.map { color($0) } as CFArray, locations: nil)!
        let end = CGPoint(x: vertical ? rect.minX : rect.maxX, y: vertical ? rect.maxY : rect.minY)
        c.drawLinearGradient(g, start: rect.origin, end: end, options: [])
        c.restoreGState()
    }
    
    func glow(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ tint: Int, _ alpha: CGFloat) {
        c.saveGState()
        c.translateBy(x: x, y: y)
        c.scaleBy(x: w, y: h)
        let colors = [color(tint, alpha), color(tint, alpha * 0.22), color(tint, 0)]
        let g = CGGradient(colorsSpace: space, colors: colors as CFArray, locations: nil)!
        c.drawRadialGradient(g, startCenter: .zero, startRadius: 0, endCenter: .zero, endRadius: 1, options: [])
        c.restoreGState()
    }
    
    var brass: [Int] { [0x392921, 0xb98744, 0xffeba3, 0x947344, 0x443021, 0xbd9051, 0x453124] }
    
    func rosette(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ tint: Int, _ count: Int) {
        c.saveGState()
        c.translateBy(x: x, y: y)
        for i in 0..<count {
            c.rotate(by: 2 * .pi / CGFloat(count))
            c.move(to: .zero)
            c.addCurve(to: CGPoint(x: 0, y: -r), control1: CGPoint(x: -r * 0.15, y: -r * 0.3),
                       control2: CGPoint(x: -r * 0.34, y: -r * 0.84))
            c.addCurve(to: .zero, control1: CGPoint(x: r * 0.34, y: -r * 0.84),
                       control2: CGPoint(x: r * 0.15, y: -r * 0.28))
            c.setFillColor(color(tint, i.isMultiple(of: 2) ? 0.93 : 0.68))
            c.setStrokeColor(color(0x463533))
            c.setLineWidth(1.4)
            c.drawPath(using: .fillStroke)
            c.addEllipse(in: CGRect(x: -r * 0.04, y: -r * 0.83, width: r * 0.08, height: r * 0.6))
            paint(0xffedbc, 0.65)
        }
        c.addEllipse(in: CGRect(x: -r * 0.12, y: -r * 0.12, width: r * 0.24, height: r * 0.24))
        paint(0xffcf63)
        c.restoreGState()
    }
    
    func skylight() {
        polygon([(164, 0), (1036, 0), (840, 178), (360, 178)])
    }
    
    func sky() {
        c.saveGState()
        skylight()
        c.clip()
        band(CGRect(x: 0, y: 0, width: 1200, height: 180), [0x339bca, 0xb9ebee], vertical: true)
        for i in 0..<42 {
            let speed = 4 + 3 * noise(i + 92)
            let x = (noise(i) * 1160 + time * speed).truncatingRemainder(dividingBy: 1160) + 20
            let y = noise(i + 72) * 180
            glow(x, y, 97, 20 + noise(i + 500) * 36, 0xfffcf2, 0.77)
        }
        c.restoreGState()
    }
    
    func glass() {
        c.saveGState()
        skylight()
        c.clip()
        c.clear(CGRect(x: 0, y: 0, width: 1200, height: 180))
        c.translateBy(x: 600, y: -25)
        c.scaleBy(x: 1, y: 0.58)
        for i in 0..<16 {
            c.rotate(by: .pi / 16)
            c.move(to: .zero)
            c.addLine(to: CGPoint(x: 550, y: 0))
            line(0x46332b, 2.5)
            c.move(to: .zero)
            c.addCurve(to: CGPoint(x: 244, y: 23), control1: CGPoint(x: 88, y: -6), control2: CGPoint(x: 168, y: 3))
            c.addCurve(to: .zero, control1: CGPoint(x: 145, y: 43), control2: CGPoint(x: 73, y: 20))
            c.setStrokeColor(color(0x665137))
            c.setLineWidth(2.4)
            c.setFillColor(color(i.isMultiple(of: 2) ? 0xcfe970 : 0x7bc995, 0.88))
            c.drawPath(using: .fillStroke)
            c.move(to: CGPoint(x: 42, y: 5))
            c.addLine(to: CGPoint(x: 228, y: 22))
            line(0xfff6ab, 4)
        }
        c.rotate(by: -.pi)
        for r: CGFloat in [54, 62, 272, 283, 330, 342] {
            let ring = CGRect(x: -r, y: -r, width: r * 2, height: r * 2)
            c.addEllipse(in: ring)
            line(0x453125, 7)
            c.addEllipse(in: ring)
            line(0xeec361, 3)
        }
        for i in 0..<5 {
            let a = CGFloat(i) * .pi / 4
            let x = cos(a) * 193
            let y = sin(a) * 193
            let tint = i == 2 ? 0x7852bd : 0xe73860
            rosette(x, y, 89, tint, 10)
            rosette(x, y, 61, i == 2 ? 0xb1a2f0 : 0xff8495, 8)
            rosette(x, y, 42, 0xffedbf, 7)
        }
        for i in 0...14 {
            let a = CGFloat(i) * .pi / 14
            rosette(306 * cos(a), 306 * sin(a), 26, i.isMultiple(of: 2) ? 0xf45270 : 0x85c577, 6)
        }
        c.restoreGState()
    }
    
    func arch(_ x: CGFloat, _ y: CGFloat, _ radius: CGFloat, _ floor: CGFloat, _ stretch: CGFloat) {
        c.saveGState()
        c.translateBy(x: x, y: y)
        c.scaleBy(x: 1, y: stretch)
        let h = (floor - y) / stretch
        func outline(_ r: CGFloat) {
            c.move(to: CGPoint(x: -r, y: h))
            c.addArc(center: .zero, radius: r, startAngle: .pi, endAngle: 2 * .pi, clockwise: false)
            c.addLine(to: CGPoint(x: r, y: h))
        }
        outline(radius)
        c.saveGState()
        c.clip()
        band(CGRect(x: -radius, y: -radius, width: 2 * radius, height: h + radius), [0x080b0f, 0x47382c, 0x151619])
        c.restoreGState()
        for (offset, width, tint) in [(5, 17, 0x242021), (5, 12, 0x736352), (8, 2, 0xb69961), (0, 3, 0x392d26), (-5, 1, 0xc39f61)] {
            outline(radius + CGFloat(offset))
            line(tint, CGFloat(width))
        }
        for i in 0...18 {
            let a = CGFloat(i) * .pi / 18
            let r = radius - 8
            c.move(to: CGPoint(x: 0, y: 0))
            c.addLine(to: CGPoint(x: r * cos(a), y: -r * sin(a)))
        }
        line(0x786346, 1.5)
        outline(radius * 0.68)
        c.saveGState()
        c.clip()
        band(CGRect(x: -radius, y: -radius, width: 2 * radius, height: h + radius), [0x090d13, 0x493729, 0x141317], vertical: true)
        c.restoreGState()
        outline(radius * 0.68)
        line(0x977749, 2)
        c.setAlpha(0.34)
        for i in -3...3 {
            let u = CGFloat(i) * radius / 6
            c.move(to: CGPoint(x: u, y: 0))
            c.addLine(to: CGPoint(x: u, y: h))
        }
        line(0x151719, 3)
        c.restoreGState()
    }
    
    func column(_ x: CGFloat, _ y: CGFloat, _ scale: CGFloat, _ lit: Bool) {
        c.saveGState()
        c.translateBy(x: x, y: y)
        c.scaleBy(x: scale, y: scale)
        glow(0, 0, 83, 15, 0x05090b, 0.9)
        let marble = lit ? [0x433931, 0x9a9378, 0xf5dfb6, 0xcac7aa, 0x84725a, 0x39312c] :
                           [0x151816, 0x584937, 0x847460, 0x514b40, 0x292725, 0x151617]
        band(CGRect(x: -22, y: -244, width: 44, height: 212), marble)
        for i in -3...3 {
            c.addRect(CGRect(x: CGFloat(i * 5), y: -230, width: 1.5, height: 192))
        }
        paint(0x2b211b, 0.32)
        for (y, w, h) in [(-34, 45, 32), (-48, 31, 15), (-250, 30, 20), (-268, 43, 20)] {
            band(CGRect(x: -w, y: y, width: w * 2, height: h), marble)
        }
        for (y, w) in [(-3, 48), (-30, 44), (-40, 33), (-48, 29), (-227, 26), (-248, 35), (-265, 47)] {
            band(CGRect(x: -w, y: y, width: w * 2, height: 7), brass, vertical: true)
        }
        rosette(0, -247, 15, 0xc3a565, 8)
        rosette(0, -15, 12, 0xb89149, 6)
        c.restoreGState()
    }
    
    func hall() {
        band(CGRect(x: 0, y: 0, width: 1200, height: 675), [0x1c1c1b, 0x544530, 0x382e28, 0x564535, 0x17191b])
        glass()
        for side in 0...1 {
            c.saveGState()
            if side == 1 {
                c.translateBy(x: 1200, y: 0)
                c.scaleBy(x: -1, y: 1)
            }
            for j in 0..<5 {
                let t = CGFloat(j) * 8
                c.move(to: CGPoint(x: 143 - t, y: 0))
                c.addLine(to: CGPoint(x: 358 - t * 0.3, y: 181 + t))
                c.addLine(to: CGPoint(x: 601, y: 181 + t))
                line(j.isMultiple(of: 2) ? 0xbb9557 : 0x362d25, 4)
            }
            for i in 0..<5 {
                let x = CGFloat(371 + i * 46)
                c.addPath(CGPath(roundedRect: CGRect(x: x, y: 222, width: 39, height: 48),
                                 cornerWidth: 9, cornerHeight: 9, transform: nil))
                line(0xb79558, 2)
                rosette(x + 19, 245, 14, 0xeacb7c, 6)
            }
            arch(15, 304, 100, 555, 2.5)
            arch(211, 334, 77, 532, 1.8)
            arch(332, 356, 38, 509, 1.8)
            arch(427, 375, 47, 499, 1.2)
            for (x, y) in [(130, 143), (289, 240), (372, 296), (484, 309)] {
                rosette(CGFloat(x), CGFloat(y), 17, 0xcaaf76, 9)
            }
            c.restoreGState()
        }
        arch(600, 384, 102, 500, 0.96)
        band(CGRect(x: 0, y: 499, width: 1200, height: 176), [0x393530, 0x9b9276, 0x706154, 0x272625])
        for i in -16...16 {
            c.move(to: CGPoint(x: 600 + i * 32, y: 499))
            c.addLine(to: CGPoint(x: 600 + i * 140, y: 675))
        }
        for y in [504, 514, 530, 556, 598, 666] {
            c.move(to: CGPoint(x: 0, y: y))
            c.addLine(to: CGPoint(x: 1200, y: y))
        }
        line(0x28221f, 2, 0.68)
        for side in [-1, 1] {
            let sign = CGFloat(side)
            for (x, y, s) in [(114.0, 506.0, 0.51), (222, 514, 0.63), (308, 534, 0.79), (477, 571, 1.18)] {
                column(600 + sign * x, y, s, side < 0)
            }
            let x = 600 + sign * 84
            glow(x, 416, 46, 70, 0xffad42, 0.74)
            c.addEllipse(in: CGRect(x: x - 4, y: 404, width: 8, height: 18))
            paint(0xffefb3)
        }
        glow(600, 502, 108, 17, 0x090e11, 0.9)
        for (y, w, h) in [(492, 55, 12), (462, 39, 30), (454, 48, 10), (445, 42, 10)] {
            band(CGRect(x: 600 - w, y: y, width: w * 2, height: h), brass)
        }
        for side in [-1, 1] {
            c.saveGState()
            c.translateBy(x: 600, y: 446)
            c.scaleBy(x: CGFloat(side), y: 1)
            for (width, tint) in [(10, 0x633516), (8, 0xdd9f3e), (3, 0xffed9c)] {
                c.move(to: CGPoint(x: 21, y: -13))
                c.addCurve(to: CGPoint(x: 12, y: -85), control1: CGPoint(x: -15, y: -37), control2: CGPoint(x: 54, y: -75))
                line(tint, CGFloat(width))
            }
            c.addEllipse(in: CGRect(x: 6, y: -90, width: 13, height: 10))
            paint(0xfed075)
            polygon([(8, -87), (0, -81), (9, -82)])
            paint(0xb7752c)
            c.addEllipse(in: CGRect(x: 10, y: -87, width: 2, height: 2))
            paint(0x24150a)
            c.saveGState()
            c.addEllipse(in: CGRect(x: 1, y: -30, width: 49, height: 30))
            c.clip()
            band(CGRect(x: 0, y: -30, width: 51, height: 30), brass, vertical: true)
            c.restoreGState()
            for i in 0..<12 {
                let f = CGFloat(i) / 11
                let tip = CGPoint(x: 66 - f * 22, y: -69 + f * 60)
                c.move(to: CGPoint(x: 14, y: -11))
                c.addQuadCurve(to: tip, control: CGPoint(x: 43, y: tip.y + 31))
                c.addQuadCurve(to: CGPoint(x: 14, y: -11), control: CGPoint(x: 50, y: tip.y + 46))
                c.setFillColor(color(i.isMultiple(of: 2) ? 0xb77122 : 0xd69837))
                c.setStrokeColor(color(0xffdf85))
                c.setLineWidth(1)
                c.drawPath(using: .fillStroke)
            }
            c.restoreGState()
        }
        for i in 0..<18000 {
            c.addRect(CGRect(x: noise(i) * 1200, y: noise(i + 20000) * 675, width: 1.6, height: 1))
            if i % 500 == 499 { paint(0xffecd1, 0.069) }
        }
    }
    
    static let room: CGImage = {
        let b = CGContext(data: nil, width: 2400, height: 1350, bitsPerComponent: 8, bytesPerRow: 0,
                          space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        b.scaleBy(x: 2, y: 2)
        AtriumRenderer(c: b, time: 0).hall()
        return b.makeImage()!
    }()
    
    func light() {
        c.saveGState()
        c.setBlendMode(.screen)
        for i in 0..<26 {
            let x = 268 + noise(i) * 620
            let phase = time * 0.41 + CGFloat(i)
            let end = x - 320 + 26 * sin(phase)
            let w = 9 + 64 * noise(i + 35)
            polygon([(x, 53), (x + w, 53), (end + w * 1.6, 624), (end, 624)])
            paint([0xffcc79, 0x62cbeb, 0xff787e][i % 3], 0.028 + 0.019 * sin(phase))
        }
        for (x, y, w, h) in [(123.0, 298.0, 48.0, 219.0), (292, 355, 32, 140), (378, 369, 26, 113)] {
            c.saveGState()
            c.clip(to: CGRect(x: x - w / 2, y: y, width: w, height: h))
            for i in 0..<9 {
                let v = y + h * CGFloat(i) / 8 + 12 * sin(time * 0.58 + CGFloat(i))
                let tint = [0x15daca, 0x66aaff, 0xff577e, 0xffb83d][i % 4]
                glow(x, v, w, h * 0.23, tint, 0.64)
            }
            c.restoreGState()
        }
        glow(467, 220, 484, 340, 0xffe6ae, 0.25 + 0.04 * sin(time))
        for i in 0..<460 {
            let speed = 3 + 8 * noise(i + 299)
            let x = noise(i + 799) * 1200 + sin(time * 0.53 + CGFloat(i)) * 12
            let y = (noise(i) * 540 + time * speed).truncatingRemainder(dividingBy: 540)
            let r = 0.36 + 1.16 * noise(i + 1500)
            let beam = max(0, 1 - abs(x + y * 0.58 - 620) / 457)
            let a = beam * (0.55 + 0.42 * sin(time * 1.3 + CGFloat(i))) * min(1, (540 - y) / 48)
            if i % 9 == 0 { glow(x, y, 6, 6, 0xffdc88, a * 0.57) }
            c.setFillColor(color(0xffefb7, a))
            c.fillEllipse(in: CGRect(x: x, y: y, width: r, height: r))
        }
        for i in 0..<32 {
            let x = 60 + noise(i) * 432
            let y = 504 + noise(i + 200) * 164
            glow(x + 12 * sin(time * 0.7 + CGFloat(i)), y, 65, 13,
                 [0xf43c65, 0x27edf1, 0xfcce56][i % 3], 0.51)
        }
        c.restoreGState()
    }
    
    func water() {
        let pool: [(CGFloat, CGFloat)] = [(423, 513), (777, 513), (1168, 676), (32, 676)]
        polygon(pool)
        line(0x2c211b, 23)
        polygon(pool)
        line(0xb89957, 16)
        polygon(pool)
        line(0x434033, 11)
        c.saveGState()
        polygon(pool)
        c.clip()
        c.setFillColor(color(0x08272b))
        c.fill(CGRect(x: 0, y: 513, width: 1200, height: 163))
        c.setShouldAntialias(false)
        for j in 0..<163 {
            let v = CGFloat(j)
            let t = v / 162
            let y = 513 + v
            let phase = time * 1.7 + 32 * log(1 + v / 25)
            let wave = sin(phase) + 0.55 * sin(phase * 1.78 - time * 4)
            let drift = sin(v * 0.33 - time * 2) * 6 + wave * 5
            let source = max(1, min(502, 502 - v * 2.85 + (1 + t * 7) * wave))
            let width = 1200 + 120 * (1 - t) + 13 * wave
            if let row = Self.room.cropping(to: CGRect(x: 0, y: 1346 - Int(source * 2), width: 2400, height: 4)) {
                c.setAlpha(0.77 - t * 0.25)
                c.draw(row, in: CGRect(x: (1200 - width) / 2 + drift, y: y, width: width, height: 1))
            }
            c.setAlpha(1)
            let step = 23 + 72 * t
            let offset = drift * -0.72 + 7 * sin(phase + time)
            let depth = 8 * log(1 + v / 26) + wave * 0.19
            for k in -8...8 {
                let ripple = sin(CGFloat(k) * 1.6 + phase * 0.52) * 3
                let x = 600 + CGFloat(k) * step + offset + ripple
                let caustic = sin(x * 0.032 + depth + time) + cos(phase * 0.66 - x * 0.026)
                let bright = pow(max(0, 1 - abs(caustic)), 5)
                let tile = (k + Int(depth)).isMultiple(of: 2) ? 0x289e96 : 0x124e57
                c.setFillColor(color(tile, 0.17 + bright * 0.25))
                c.fill(CGRect(x: x, y: y, width: step - 1, height: 1))
            }
        }
        c.setShouldAntialias(true)
        c.setBlendMode(.screen)
        for i in 0..<145 {
            let y = 514 + noise(i + 310) * 158
            let x = 600 + (noise(i + 80) - 0.5) * (350 + (y - 513) * 4.8)
            let phase = time * 2 + CGFloat(i)
            let w = 3 + noise(i) * 39
            glow(x + 9 * sin(phase), y + 2 * cos(phase), w, 1.45, 0xffedb6, 0.46 * pow(max(0, sin(phase)), 3))
        }
        c.restoreGState()
    }
    
    func render(_ size: CGSize) {
        guard size.width > 0, size.height > 0 else { return }
        let scale = min(size.width / 1200, size.height / 675)
        c.saveGState()
        c.setFillColor(color(0x060909))
        c.fill(CGRect(origin: .zero, size: size))
        c.translateBy(x: (size.width - 1200 * scale) / 2, y: (size.height - 675 * scale) / 2)
        c.scaleBy(x: scale, y: scale)
        let frame = CGRect(x: 0, y: 0, width: 1200, height: 675)
        c.clip(to: frame)
        sky()
        c.draw(Self.room, in: frame)
        light()
        water()
        let vignette = [color(0x060911, 0), color(0x060911, 0.53)]
        let gradient = CGGradient(colorsSpace: space, colors: vignette as CFArray, locations: nil)!
        let center = CGPoint(x: 600, y: 300)
        c.drawRadialGradient(gradient, startCenter: center, startRadius: 300, endCenter: center, endRadius: 730, options: [])
        c.restoreGState()
    }
}
