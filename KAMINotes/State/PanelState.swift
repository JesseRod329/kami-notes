import Foundation

@MainActor
final class PanelState: ObservableObject {
    @Published var isExpanded = false
    @Published var isPointerInside = false
    @Published var isEditorFocused = false
    @Published var lastInteractionAt = Date()

    var noteIsEmptyProvider: (() -> Bool)?
    var autoCollapseHandler: (() -> Void)?

    private var collapseTask: DispatchWorkItem?

    func requestExpand() {
        cancelAutoCollapse()
        isExpanded = true
        markInteraction()
    }

    func requestCollapse() {
        cancelAutoCollapse()
        isExpanded = false
        markInteraction()
    }

    func toggle() {
        isExpanded ? requestCollapse() : requestExpand()
    }

    func setPointerInside(_ inside: Bool) {
        isPointerInside = inside
        markInteraction()

        if inside {
            cancelAutoCollapse()
        } else {
            scheduleSmartCollapseIfNeeded()
        }
    }

    func setEditorFocused(_ focused: Bool) {
        isEditorFocused = focused
        markInteraction()

        if focused {
            cancelAutoCollapse()
        } else {
            scheduleSmartCollapseIfNeeded()
        }
    }

    func contentDidChange() {
        markInteraction()
        scheduleSmartCollapseIfNeeded()
    }

    func scheduleSmartCollapseIfNeeded() {
        cancelAutoCollapse()

        guard isExpanded, !isPointerInside, !isEditorFocused else {
            return
        }

        let noteIsEmpty = noteIsEmptyProvider?() ?? false
        let delay: TimeInterval = noteIsEmpty ? 0.5 : 1.2

        let task = DispatchWorkItem { [weak self] in
            guard let self else { return }
            guard self.isExpanded, !self.isPointerInside, !self.isEditorFocused else { return }
            self.isExpanded = false
            self.markInteraction()
            self.autoCollapseHandler?()
        }
        collapseTask = task

        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: task)
    }

    func cancelAutoCollapse() {
        collapseTask?.cancel()
        collapseTask = nil
    }

    private func markInteraction() {
        lastInteractionAt = Date()
    }
}
