import Darwin

/// Returns unused fragmented pages from malloc zones back to macOS after burst allocations (captures, panel / window
/// teardown) so idle physical footprint doesn't retain empty heap regions.
public enum MemoryRelief {
    public static func releaseUnusedHeap() {
        malloc_zone_pressure_relief(nil, 0)
    }
}
