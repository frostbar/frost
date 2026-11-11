import Observation
import Synchronization
import Testing
@testable import FrostCore

@MainActor
@Suite struct PresentationSnapshotTests {
    @Observable final class Source {
        var items = [1, 2, 3]
    }

    @Test func hiddenPresentationDoesNotSubscribeToLiveChanges() {
        let source = Source()
        var snapshot = PresentationSnapshot<[Int]>()
        _ = snapshot.value(isActive: true) { source.items }
        let invalidated = Mutex(false)
        let hidden = withObservationTracking {
            snapshot.value(isActive: false) { source.items }
        } onChange: {
            invalidated.withLock { $0 = true }
        }
        // A hidden editor must not accumulate views as a third-party app recreates its status item.
        for id in 4..<10_000 { source.items = [1, 2, id] }
        #expect(hidden == [1, 2, 3])
        #expect(!invalidated.withLock { $0 })
        #expect(snapshot.value(isActive: true) { source.items } == [1, 2, 9_999])
    }

    @Test func firstHiddenReadIsInitializedAndExplicitFreezeReplacesTheSnapshot() {
        var snapshot = PresentationSnapshot<[Int]>()
        #expect(snapshot.value(isActive: false) { [1] } == [1])
        snapshot.freeze([2])
        #expect(snapshot.value(isActive: false) { Issue.record("read live state while hidden"); return [3] } == [2])
    }
}
