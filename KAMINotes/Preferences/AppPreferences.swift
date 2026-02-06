import Foundation

final class AppPreferences {
    private let userDefaults: UserDefaults
    private let didShowHotkeySetupKey = "didShowHotkeySetup"

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    var didShowHotkeySetup: Bool {
        get { userDefaults.bool(forKey: didShowHotkeySetupKey) }
        set { userDefaults.set(newValue, forKey: didShowHotkeySetupKey) }
    }

    func reset() {
        userDefaults.removeObject(forKey: didShowHotkeySetupKey)
    }
}
