import XCTest

@MainActor
final class ExpandCollapseFlowTests: XCTestCase {
    func test_panel_appears_for_ui_testing_argument() {
        let app = XCUIApplication()
        app.launchArguments = ["--ui-testing", "--ui-testing-open-panel"]
        app.launch()

        XCTAssertTrue(app.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))
    }
}
