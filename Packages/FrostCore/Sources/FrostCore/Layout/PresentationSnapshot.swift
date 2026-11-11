/// Keeps a hidden, reusable view from observing live state. Animated removal transitions can otherwise retain
/// obsolete views while the hosting window is off screen and has no render loop to finish those transitions.
public struct PresentationSnapshot<Value> {
    private var frozen: Value?

    public init() {}

    public mutating func value(isActive: Bool, live: () -> Value) -> Value {
        if !isActive, let frozen { return frozen }
        let value = live()
        frozen = value
        return value
    }

    /// Saves the final state after ending an editing session (without pending moves or progress indicators).
    public mutating func freeze(_ value: Value) {
        frozen = value
    }
}

extension PresentationSnapshot: Sendable where Value: Sendable {}
