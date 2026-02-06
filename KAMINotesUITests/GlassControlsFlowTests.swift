import XCTest

@MainActor
final class GlassControlsFlowTests: XCTestCase {
    func test_liquid_slider_value_persists_after_relaunch() {
        let notePath = Self.uniqueNotePath()

        let app = Self.makeApp(notePath: notePath)
        app.launch()
        XCTAssertTrue(app.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))

        let glassRadio = app.radioButtons["Glass"]
        XCTAssertTrue(glassRadio.waitForExistence(timeout: 4))
        glassRadio.click()

        let slider = Self.findLiquidSlider(in: app)
        XCTAssertTrue(slider.waitForExistence(timeout: 4))
        slider.adjust(toNormalizedSliderPosition: 0.82)
        Thread.sleep(forTimeInterval: 0.7)

        app.terminate()

        let relaunch = Self.makeApp(notePath: notePath)
        relaunch.launch()
        XCTAssertTrue(relaunch.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))

        let relaunchGlassRadio = relaunch.radioButtons["Glass"]
        XCTAssertTrue(relaunchGlassRadio.waitForExistence(timeout: 4))
        relaunchGlassRadio.click()

        let relaunchSlider = Self.findLiquidSlider(in: relaunch)
        XCTAssertTrue(relaunchSlider.waitForExistence(timeout: 4))
        Thread.sleep(forTimeInterval: 0.4)

        let persisted = Self.loadPersistedNote(from: notePath)
        XCTAssertNotNil(persisted)
        XCTAssertGreaterThan((persisted?.glassAmount ?? 0), 0.70)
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
    let glassAmount: Double
}
