import CoreGraphics
import Foundation
import Testing
@testable import FrostCore

@Suite struct PixelCopyVisibilityTests {
    private static func image(width: Int, height: Int, draw: (CGContext) -> Void) -> CGImage {
        let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: width * 4,
                                space: CGColorSpaceCreateDeviceRGB(),
                                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        draw(context)
        return context.makeImage()!
    }

    /// A capture of a window caught mid-move (or not drawn yet) is fully transparent: it must not replace a tile's
    /// image (the tile would go blank).
    @Test func fullyTransparentCapturesHaveNoVisiblePixels() throws {
        let blank = Self.image(width: 8, height: 4) { _ in }
        #expect(try #require(PixelCopy(blank)).hasVisiblePixels == false)
    }

    @Test func aSingleVisiblePixelCounts() throws {
        let dot = Self.image(width: 8, height: 4) { context in
            context.setFillColor(CGColor(red: 0, green: 0, blue: 0, alpha: 0.2))
            context.fill(CGRect(x: 7, y: 3, width: 1, height: 1))
        }
        #expect(try #require(PixelCopy(dot)).hasVisiblePixels)
    }

    @Test func alphaIsTheLastByteOfEachPixel() {
        #expect(PixelCopy.hasVisiblePixels(Data([255, 255, 255, 0, 255, 255, 255, 0])) == false)
        #expect(PixelCopy.hasVisiblePixels(Data([0, 0, 0, 0, 0, 0, 0, 1])))
    }

    @Test func fingerprintMatchesIdenticalPixelsAndDistinguishesChangesAndShape() throws {
        let a = try #require(PixelCopy(Self.image(width: 4, height: 2) { context in
            context.setFillColor(CGColor(red: 1, green: 0, blue: 0, alpha: 1))
            context.fill(CGRect(x: 0, y: 0, width: 4, height: 2))
        }))
        let same = try #require(PixelCopy(Self.image(width: 4, height: 2) { context in
            context.setFillColor(CGColor(red: 1, green: 0, blue: 0, alpha: 1))
            context.fill(CGRect(x: 0, y: 0, width: 4, height: 2))
        }))
        let differentColor = try #require(PixelCopy(Self.image(width: 4, height: 2) { context in
            context.setFillColor(CGColor(red: 0, green: 1, blue: 0, alpha: 1))
            context.fill(CGRect(x: 0, y: 0, width: 4, height: 2))
        }))
        let differentShape = try #require(PixelCopy(Self.image(width: 2, height: 4) { context in
            context.setFillColor(CGColor(red: 1, green: 0, blue: 0, alpha: 1))
            context.fill(CGRect(x: 0, y: 0, width: 2, height: 4))
        }))
        #expect(ItemImageCapturer.PixelFingerprint(a) == ItemImageCapturer.PixelFingerprint(same))
        #expect(ItemImageCapturer.PixelFingerprint(a) != ItemImageCapturer.PixelFingerprint(differentColor))
        #expect(ItemImageCapturer.PixelFingerprint(a) != ItemImageCapturer.PixelFingerprint(differentShape))
    }
}
