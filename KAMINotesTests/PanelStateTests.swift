import XCTest
@testable import KAMINotes

@MainActor
final class PanelStateTests: XCTestCase {
    func test_defaults_are_collapsed_and_unfocused() {
        let state = PanelState()
        XCTAssertFalse(state.isExpanded)
        XCTAssertFalse(state.isEditorFocused)
        XCTAssertFalse(state.isPointerInside)
    }

    func test_smart_collapse_uses_empty_note_delay() async {
        let state = PanelState()
        state.noteIsEmptyProvider = { true }

        let collapsed = expectation(description: "collapsed")
        state.autoCollapseHandler = {
            collapsed.fulfill()
        }

        state.requestExpand()
        state.setPointerInside(false)
        state.setEditorFocused(false)

        await fulfillment(of: [collapsed], timeout: 1.0)
        XCTAssertFalse(state.isExpanded)
    }
}
