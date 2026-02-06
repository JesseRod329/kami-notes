import KeyboardShortcuts
import SwiftUI

struct HotkeySetupView: View {
    let onComplete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Set Your Toggle Hotkey")
                .font(.title2.weight(.semibold))
            Text("Choose a keyboard shortcut for opening and closing KAMI NOTES from anywhere.")
                .foregroundStyle(.secondary)

            KeyboardShortcuts.Recorder(for: HotkeyName.globalToggle)

            HStack {
                Spacer()
                Button("Continue") {
                    onComplete()
                }
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding(20)
        .frame(width: 420)
    }
}
