import CoreGraphics

/// Layout-editor geometry for current tiles only. Removed tiles may still send geometry callbacks during their
/// exit transitions; neither their frames nor copies held by drop delegates should accumulate across relaunches.
public struct TileFrameMemory: Sendable {
    public private(set) var frames: [UInt32: CGRect] = [:]
    private var live: Set<UInt32> = []

    public init(ids: Set<UInt32> = []) {
        live = ids
    }

    public mutating func retain(_ ids: Set<UInt32>) {
        guard live != ids else { return }
        live = ids
        if frames.keys.contains(where: { !ids.contains($0) }) {
            frames = frames.filter { ids.contains($0.key) }
        }
    }

    public mutating func record(_ frame: CGRect, for id: UInt32) {
        guard live.contains(id), frames[id] != frame else { return }
        frames[id] = frame
    }
}
