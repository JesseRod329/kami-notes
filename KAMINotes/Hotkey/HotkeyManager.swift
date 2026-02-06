import KeyboardShortcuts

final class HotkeyManager {
    typealias Register = (_ name: KeyboardShortcuts.Name, _ action: @escaping () -> Void) -> Void

    private let registerBlock: Register

    init(register: @escaping Register = { name, action in
        KeyboardShortcuts.onKeyUp(for: name, action: action)
    }) {
        registerBlock = register
    }

    func registerToggle(action: @escaping () -> Void) {
        registerBlock(HotkeyName.globalToggle, action)
    }
}
