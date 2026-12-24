#if os(Linux) || os(Windows)
@testable import LoomDesktop
import LoomCompiler
import LoomCore
import LoomNavigation
import LoomUI
import XCTest

final class UnconsumedWheelStageTests: XCTestCase {
    private struct Heard: Equatable {
        var dy: CGFloat = 0
        var phase: LoomEventPhase = []
        var momentum: LoomEventPhase = []
        var precise = true
    }

    private let size = CGSize(width: 400, height: 300)
    private let plain = "Rect().fillWidth().fillHeight()"
    private let list = "ScrollView { VStack(spacing: 0) { for i in range(40) { Rect().frame(height: 40) } } }.fillWidth().fillHeight().id(\"list\")"
    private var window: LoomViewWindow!
    private var stage: DesktopStage!
    private var heard: [Heard] = []

    override func setUpWithError() throws {
        try super.setUpWithError()
        DesktopStage.install()
        window = LoomViewWindow(size: size)
        stage = try DesktopStage(window, title: "Loom")
        stage.show()
    }

    override func tearDown() {
        (Desktop.layers, Desktop.screen, Desktop.back, Desktop.stage) = ([], nil, nil, nil)
        LoomView.makeSurface = nil
        LoomHostMotion.now = { LoomHostClock.now }
        LoomHostMotion.onNeedsFrame = nil
        (window, stage, heard) = (nil, nil, [])
        super.tearDown()
    }

    private func show(_ source: String, frame area: CGRect? = nil) throws -> LoomView {
        let view = LoomView(document: try LoomCompiler.compile(source), context: LoomUIContext(theme: .light, localize: { $0 }), frame: area ?? window.root.bounds, trust: .app)
        window.root.addSubview(view)
        view.updateNow()
        draw()
        return view
    }

    private func draw() {
        for _ in 0..<2 {
            _ = RunLoop.main.run(mode: .default, before: .distantPast)
            Desktop.ahead += 0.5
            frame(Float(size.width), Float(size.height), 1, LoomHostClock.now)
        }
    }

    private func listen(_ view: LoomView, _ answer: Bool = true) {
        view.onUnconsumedScrollWheel = { [weak self] event in
            self?.heard.append(Heard(dy: event.scrollingDeltaY, phase: event.eventPhase, momentum: event.eventMomentum, precise: event.hasPreciseScrollingDeltas))
            return answer
        }
    }

    private func wheel(_ dy: Float, precise: Bool) { scroll(100, 100, 0, dy, precise) }
    private func glide(_ dy: Double) -> Bool { stage.screen.glide(CGPoint(x: 100, y: 100), dx: 0, dy: dy) }

    func testANotchNothingScrollsReachesTheFallbackOnceInLines() throws {
        let view = try show(plain, frame: CGRect(x: 20, y: 30, width: 300, height: 200))
        var places: [CGPoint] = []
        view.onUnconsumedScrollWheel = { [weak self] event in
            places.append(event.locationInWindow)
            self?.heard.append(Heard(dy: event.scrollingDeltaY, phase: event.eventPhase, momentum: event.eventMomentum, precise: event.hasPreciseScrollingDeltas))
            return true
        }
        wheel(-40, precise: false)
        XCTAssertEqual(heard, [Heard(dy: -1, precise: false)])
        XCTAssertEqual(places, [CGPoint(x: 100, y: 100)])
    }

    func testAGestureAndItsGlideReachTheFallbackWithTheirPhases() throws {
        listen(try show(plain))
        wheel(-3, precise: true)
        wheel(-4, precise: true)
        XCTAssertFalse(stage.endScroll(.ended))
        XCTAssertTrue(glide(-5))
        XCTAssertTrue(glide(-2))
        XCTAssertFalse(glide(0))
        XCTAssertEqual(heard, [
            Heard(dy: -3, phase: .began), Heard(dy: -4, phase: .changed), Heard(phase: .ended),
            Heard(dy: -5, momentum: .began), Heard(dy: -2, momentum: .changed), Heard(momentum: .ended),
        ])
    }

    func testTheFallbackHearsTheHeldKeysAsTheKeyHandlersDo() throws {
        let view = try show(plain)
        var held: [LoomModifierFlags] = []
        view.onUnconsumedScrollWheel = { held.append($0.eventModifiers); return true }
        for mask: UInt32 in [0, 1, 4, 2 | 16, 2] { Desktop.wheel(CGPoint(x: 100, y: 100), dx: 0, dy: -40, precise: false, modifiers: mask) }
        XCTAssertEqual(held, [[], .shift, .option, .command, .control])
    }

    func testADecliningFallbackHearsAWheelOnceAndLeavesItToTheViewBelow() throws {
        let below = try show(list), above = LoomView(document: try LoomCompiler.compile("Rect().onTap { emit(\"tapped\") }.fillWidth().fillHeight()"),
                                                     context: LoomUIContext(theme: .light, localize: { $0 }), frame: window.root.bounds, trust: .app)
        above.passesThroughNonInteractive = true
        window.root.addSubview(above)
        draw()
        let area = try XCTUnwrap(below.element(id: "list"))
        listen(above, false)
        wheel(-40, precise: false)
        XCTAssertEqual(heard, [Heard(dy: -1, precise: false)])
        XCTAssertEqual(area.scrollOffset.y, 40)
        above.onUnconsumedScrollWheel = nil
        wheel(-40, precise: false)
        XCTAssertEqual(area.scrollOffset.y, 80)
        listen(above)
        wheel(-40, precise: false)
        XCTAssertEqual(area.scrollOffset.y, 80)
        XCTAssertEqual(heard.count, 2)
    }

    func testAListKeepsItsWheelsEvenAtItsEnd() throws {
        let view = try show(list), area = try XCTUnwrap(view.element(id: "list"))
        listen(view)
        wheel(40, precise: false)
        wheel(9, precise: true)
        XCTAssertLessThanOrEqual(area.scrollOffset.y, 0)
        _ = stage.endScroll(.ended)
        wheel(-40, precise: false)
        XCTAssertEqual(area.scrollOffset.y, 40)
        XCTAssertEqual(heard, [])
    }

    func testTheHostHandlerRunsFirstAndCanKeepTheWheel() throws {
        let view = try show(plain)
        var order: [String] = [], keeps = false
        view.onHostScrollWheel = { _ in order.append("host"); return keeps }
        view.onUnconsumedScrollWheel = { _ in order.append("fallback"); return true }
        wheel(-3, precise: true)
        XCTAssertEqual(order, ["host", "fallback"])
        keeps = true
        wheel(-3, precise: true)
        XCTAssertEqual(order, ["host", "fallback", "host"])
    }

    func testASwallowedOrRefusedWheelIsNotOffered() throws {
        let swallowing = try show("Rect().fillWidth().fillHeight().swallowsScroll()")
        listen(swallowing)
        wheel(-3, precise: true)
        wheel(-40, precise: false)
        swallowing.removeFromSuperview()
        let refusing = try show(plain)
        refusing.shouldScroll = { _ in false }
        listen(refusing)
        wheel(-3, precise: true)
        wheel(-40, precise: false)
        XCTAssertEqual(heard, [])
    }

    func testAFallbackCanScrollThePageAroundIt() throws {
        let page = try show(list), row = try show(plain, frame: CGRect(x: 0, y: 50, width: 400, height: 100))
        let area = try XCTUnwrap(page.element(id: "list"))
        var forwarded = 0
        row.onUnconsumedScrollWheel = { event in
            forwarded += 1
            page.scrollWheel(with: event)
            return true
        }
        wheel(-40, precise: false)
        XCTAssertEqual(area.scrollOffset.y, 40)
        wheel(-7, precise: true)
        XCTAssertEqual(area.scrollOffset.y, 47)
        XCTAssertTrue(glide(-5))
        XCTAssertEqual(area.scrollOffset.y, 52)
        XCTAssertEqual(forwarded, 3)
    }
}
#endif
