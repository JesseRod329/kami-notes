import KeyboardShortcuts
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var noteStore: NoteStore

    var body: some View {
        TabView {
            Form {
                Section("Global Hotkey") {
                    KeyboardShortcuts.Recorder(for: HotkeyName.globalToggle)
                }

                Section("Visual Mode") {
                    Picker("Mode", selection: $noteStore.visualMode) {
                        Text("Classic Sticky").tag(NoteVisualMode.sticky)
                        Text("Go Glass").tag(NoteVisualMode.glass)
                    }
                    .pickerStyle(.segmented)
                }

                Section("Accent") {
                    Picker("Color", selection: $noteStore.accent) {
                        ForEach(NoteAccent.allCases, id: \.self) { accent in
                            Text(accent.rawValue.capitalized).tag(accent)
                        }
                    }
                }

                Section("Glass Amount") {
                    Slider(value: $noteStore.glassAmount, in: 0...1, step: 0.01)
                        .accessibilityIdentifier("settings-glass-amount-slider")
                    Text("\(Int(noteStore.glassAmount * 100))% liquid")
                        .font(.callout.monospacedDigit())
                        .foregroundStyle(.secondary)
                }

                Section("Highlighter Typing Preset") {
                    Picker("Preset", selection: $noteStore.highlighterPreset) {
                        ForEach(HighlighterPreset.allCases, id: \.self) { preset in
                            Text(preset.displayName).tag(preset)
                        }
                    }
                    .accessibilityIdentifier("settings-highlighter-preset-picker")
                }

                Section("Auto-Close") {
                    Text("Smart hybrid: closes when unfocused and pointer is outside. Delay is 1.2s for non-empty notes and 0.5s for empty notes.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(16)
            .tabItem { Text("General") }

            AboutView()
                .tabItem { Text("About") }
        }
        .frame(width: 560, height: 460)
    }
}
