import XCTest

@MainActor
final class MarkdownToggleFlowTests: XCTestCase {
    func test_editor_visible_on_launch_in_edit_mode() {
        let app = XCUIApplication()
        app.launchArguments = ["--ui-testing", "--ui-testing-open-panel"]
        app.launch()

        XCTAssertTrue(app.windows["KAMI NOTES UI Test"].waitForExistence(timeout: 4))
        XCTAssertTrue(app.textViews.firstMatch.waitForExistence(timeout: 4))
    }
}
