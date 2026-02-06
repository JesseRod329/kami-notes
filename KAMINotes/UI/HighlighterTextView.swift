import AppKit
import SwiftUI

struct HighlighterTextView: NSViewRepresentable {
    @Binding var text: String
    let highlighterPreset: HighlighterPreset
    let onFocusChange: (Bool) -> Void

    func makeCoordinator() -> HighlighterTextViewCoordinator {
        HighlighterTextViewCoordinator(parent: self)
    }

    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSScrollView(frame: .zero)
        scrollView.borderType = .noBorder
        scrollView.hasVerticalScroller = true
        scrollView.autohidesScrollers = true
        scrollView.drawsBackground = false

        let textView = NSTextView(frame: .zero)
        textView.delegate = context.coordinator
        textView.backgroundColor = .clear
        textView.drawsBackground = false
        textView.isRichText = true
        textView.importsGraphics = false
        textView.isAutomaticDataDetectionEnabled = false
        textView.isAutomaticLinkDetectionEnabled = false
        textView.isAutomaticQuoteSubstitutionEnabled = false
        textView.isAutomaticDashSubstitutionEnabled = false
        textView.isAutomaticTextReplacementEnabled = false
        textView.isAutomaticSpellingCorrectionEnabled = false
        textView.allowsUndo = true
        textView.font = NSFont.systemFont(ofSize: NSFont.systemFontSize)
        textView.textContainerInset = NSSize(width: 2, height: 8)
        textView.textContainer?.widthTracksTextView = true
        textView.autoresizingMask = [.width]
        textView.string = text

        scrollView.documentView = textView
        context.coordinator.attach(textView: textView)
        context.coordinator.applyPresetStyling()

        DispatchQueue.main.async {
            textView.window?.makeFirstResponder(textView)
            onFocusChange(true)
        }

        return scrollView
    }

    func updateNSView(_ scrollView: NSScrollView, context: Context) {
        context.coordinator.parent = self
        guard let textView = scrollView.documentView as? NSTextView else { return }

        if textView.string != text {
            context.coordinator.withProgrammaticUpdate {
                textView.string = text
                context.coordinator.applyPresetStyling()
            }
        } else if context.coordinator.lastPreset != highlighterPreset {
            context.coordinator.withProgrammaticUpdate {
                context.coordinator.applyPresetStyling()
            }
        }
    }
}

@MainActor
final class HighlighterTextViewCoordinator: NSObject, NSTextViewDelegate {
    var parent: HighlighterTextView
    private weak var textView: NSTextView?
    private var isProgrammaticUpdate = false
    var lastPreset: HighlighterPreset?

    init(parent: HighlighterTextView) {
        self.parent = parent
    }

    func attach(textView: NSTextView) {
        self.textView = textView
    }

    func withProgrammaticUpdate(_ block: () -> Void) {
        isProgrammaticUpdate = true
        block()
        isProgrammaticUpdate = false
    }

    func textDidBeginEditing(_ notification: Notification) {
        parent.onFocusChange(true)
    }

    func textDidEndEditing(_ notification: Notification) {
        parent.onFocusChange(false)
    }

    func textDidChange(_ notification: Notification) {
        guard !isProgrammaticUpdate, let textView else { return }
        withProgrammaticUpdate {
            applyPresetStyling()
        }
        parent.text = textView.string
    }

    func applyPresetStyling() {
        guard let textView, let textStorage = textView.textStorage else { return }

        let selectedRange = textView.selectedRange()
        let fullRange = NSRange(location: 0, length: textStorage.length)
        let attributes = baseTypingAttributes(for: parent.highlighterPreset)

        textStorage.beginEditing()
        textStorage.setAttributes(attributes, range: fullRange)
        textStorage.endEditing()

        textView.typingAttributes = attributes
        textView.setSelectedRange(selectedRange)
        lastPreset = parent.highlighterPreset
    }

    private func baseTypingAttributes(for preset: HighlighterPreset) -> [NSAttributedString.Key: Any] {
        var attributes: [NSAttributedString.Key: Any] = [
            .font: NSFont.systemFont(ofSize: NSFont.systemFontSize),
            .foregroundColor: NSColor.labelColor,
            .backgroundColor: preset.nsEditorHighlightColor
        ]

        if #available(macOS 15.0, *) {
            attributes[NSAttributedString.Key.textHighlightStyle] = NSAttributedString.TextHighlightStyle.default
            attributes[NSAttributedString.Key.textHighlightColorScheme] = preset.textHighlightColorScheme
        }

        return attributes
    }
}
