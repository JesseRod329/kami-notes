import XCTest
import KeyboardShortcuts
@testable import KAMINotes

final class HotkeyManagerTests: XCTestCase {
    func test_register_toggle_uses_global_hotkey_name() {
        var receivedName: KeyboardShortcuts.Name?
        var callback: (() -> Void)?

        let manager = HotkeyManager(register: { name, action in
            receivedName = name
            callback = action
        })

        var didCall = false
        manager.registerToggle {
            didCall = true
        }

        XCTAssertEqual(receivedName, HotkeyName.globalToggle)
        callback?()
        XCTAssertTrue(didCall)
    }
}
