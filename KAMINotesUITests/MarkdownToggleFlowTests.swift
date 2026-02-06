import XCTest

@MainActor
final class MarkdownToggleFlowTests: XCTestCase {
    func test_editor_visible_on_launch_in_edit_mode() {
        let notePath = Self.uniqueNotePath()
        let app = Self.makeApp(notePath: notePath)
        app.launch()

        XCTAssertTrue(app.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))
        XCTAssertTrue(app.textViews.firstMatch.waitForExistence(timeout: 4))
    }

    func test_controls_render_and_highlighter_persists_across_relaunch() {
        let notePath = Self.uniqueNotePath()

        let app = Self.makeApp(notePath: notePath)
        app.launch()
        XCTAssertTrue(app.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))

        XCTAssertTrue(app.popUpButtons.firstMatch.waitForExistence(timeout: 4))
        XCTAssertTrue(Self.selectHighlighterPreset("Purple", in: app))

        let glassRadio = app.radioButtons["Glass"]
        XCTAssertTrue(glassRadio.waitForExistence(timeout: 4))
        glassRadio.click()

        let liquidSlider = Self.findLiquidSlider(in: app)
        XCTAssertTrue(liquidSlider.waitForExistence(timeout: 4))
        Thread.sleep(forTimeInterval: 0.7)

        app.terminate()

        let relaunch = Self.makeApp(notePath: notePath)
        relaunch.launch()
        XCTAssertTrue(relaunch.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))

        XCTAssertTrue(relaunch.popUpButtons.count >= 1)
        let persisted = Self.loadPersistedNote(from: notePath)
        XCTAssertEqual(persisted?.highlighterPreset, "purple")
    }

    private static func makeApp(notePath: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["--ui-testing", "--ui-testing-open-panel"]
        app.launchEnvironment["KAMINOTES_NOTE_PATH"] = notePath
        return app
    }

    private static func uniqueNotePath() -> String {
        let base = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        return base.appendingPathComponent("kaminotes-ui-\(UUID().uuidString).json").path
    }

    private static func selectHighlighterPreset(_ name: String, in app: XCUIApplication) -> Bool {
        let panelWindow = app.windows["KAMI NOTES UI Test"]
        for picker in panelWindow.descendants(matching: .popUpButton).allElementsBoundByIndex {
            guard picker.waitForExistence(timeout: 1) else { continue }
            picker.click()
            let targetItem = app.menuItems[name]
            if targetItem.waitForExistence(timeout: 1) {
                targetItem.click()
                return true
            }
            app.typeKey(.escape, modifierFlags: [])
        }
        return false
    }

    private static func findLiquidSlider(in app: XCUIApplication) -> XCUIElement {
        let byIdentifier = app.sliders["glass-amount-slider"]
        if byIdentifier.exists {
            return byIdentifier
        }
        return app.sliders.firstMatch
    }

    private static func loadPersistedNote(from path: String) -> PersistedNote? {
        let url = URL(fileURLWithPath: path)
        guard let data = try? Data(contentsOf: url) else {
            return nil
        }
        return try? JSONDecoder().decode(PersistedNote.self, from: data)
    }
}

private struct PersistedNote: Decodable {
    let highlighterPreset: String
}
