import CoreGraphics
import Testing
@testable import FrostCore

@Suite struct PushOutSeparatorTests {
    @Test func usesWidestDisplayWidthRoundedUp() {
        #expect(PushOutSeparator.collapseWidth(displayWidths: [1512]) == 1512)
        #expect(PushOutSeparator.collapseWidth(displayWidths: [1512, 2560]) == 2560)
        #expect(PushOutSeparator.collapseWidth(displayWidths: [1728.2]) == 1729)
    }

    @Test func clampsToMinimumReliableWidthAndMaximumCap() {
        #expect(PushOutSeparator.collapseWidth(displayWidths: [800]) == PushOutSeparator.minimumLength)
        #expect(PushOutSeparator.collapseWidth(displayWidths: [6000]) == PushOutSeparator.maximumLength)
    }

    @Test func fallsBackToMaximumWhenNoPositiveDisplayWidths() {
        #expect(PushOutSeparator.collapseWidth(displayWidths: []) == PushOutSeparator.maximumLength)
        #expect(PushOutSeparator.collapseWidth(displayWidths: [0, -100]) == PushOutSeparator.maximumLength)
    }

    @Test func minimumCollapsedWidthAndOffScreenCompactSeparatorAreReliable() {
        let display = CGRect(x: 0, y: 0, width: 1512, height: 982)
        let hidden = MenuBarItem(windowID: 1,
                                 frame: CGRect(x: -1016, y: 0, width: PushOutSeparator.minimumLength + 16, height: 39),
                                 isOnScreen: false, windowTitle: "FrostHiddenSeparator",
                                 bundleID: "dev.frost.Frost", pid: 1, axDescription: nil)
        let compactAlwaysHidden = MenuBarItem(windowID: 2,
                                              frame: CGRect(x: -1032, y: 0, width: 16, height: 39),
                                              isOnScreen: false, windowTitle: "FrostAlwaysHiddenSeparator",
                                              bundleID: "dev.frost.Frost", pid: 1, axDescription: nil)
        #expect(SectionKeeper.separatorIsReliable(hidden, displayBounds: display))
        #expect(SectionKeeper.separatorIsReliable(compactAlwaysHidden, displayBounds: display))
    }
}
