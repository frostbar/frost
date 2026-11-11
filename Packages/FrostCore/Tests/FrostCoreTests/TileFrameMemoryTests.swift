import CoreGraphics
import Testing
@testable import FrostCore

@Suite struct TileFrameMemoryTests {
    @Test func recreatedItemsDoNotAccumulateFramesAndLateCallbacksAreIgnored() {
        var memory = TileFrameMemory()
        let frame = CGRect(x: 10, y: 0, width: 20, height: 32)
        for id in UInt32(1)...10_000 {
            memory.retain([id])
            memory.record(frame, for: id)
            if id > 1 { memory.record(frame, for: id - 1) }
            #expect(memory.frames == [id: frame])
        }
        memory.retain([])
        #expect(memory.frames.isEmpty)
    }

    @Test func retainedItemsKeepTheirGeometry() {
        var memory = TileFrameMemory()
        memory.retain([1, 2])
        let frame = CGRect(x: 10, y: 0, width: 20, height: 32)
        memory.record(frame, for: 1)
        memory.record(frame, for: 2)
        memory.retain([2, 3])
        #expect(memory.frames == [2: frame])
    }
}
