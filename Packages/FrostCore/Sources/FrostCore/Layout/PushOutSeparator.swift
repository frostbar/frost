import CoreGraphics

/// How wide Frost's push-out separators are on macOS 26 (`MenuBarBackend.windowList`).
///
/// Setting `NSStatusItem.length = 10_000` is clamped by macOS to a 5016 pt window (5000 + 16 pt padding), which
/// allocates a ~1728 KB backing store at 2× Retina. On macOS 26, AppKit's status-item hosting leaks old `CAContext`s
/// over time (observable on built-in system menu bar agents too), so sizing the separator to the widest connected
/// display rather than 5016 pt — and keeping the Always Hidden separator compact while the Hidden separator already
/// pushes it off screen — cuts the per-leak backing-store footprint substantially while still pushing every item past
/// every display's left edge.
public enum PushOutSeparator {
    /// Lower bound: strictly at least `SectionKeeper.pushedOutMinWidth` (1000 pt) so `separatorIsReliable` always
    /// recognizes a collapsed separator as pushed out (actual window width is `length + 16`).
    public static let minimumLength: CGFloat = SectionKeeper.pushedOutMinWidth
    /// Upper bound: matches the 5016 pt window width cap macOS imposes (`5000 + 16`).
    public static let maximumLength: CGFloat = 5000

    /// Separator `NSStatusItem.length` needed to push items to its left completely off screen on every display in
    /// `displayWidths`. Falls back to `maximumLength` when no positive display width is available.
    public static func collapseWidth(displayWidths: [CGFloat]) -> CGFloat {
        guard let widest = displayWidths.filter({ $0 > 0 }).max() else { return maximumLength }
        return min(maximumLength, max(minimumLength, ceil(widest)))
    }
}
