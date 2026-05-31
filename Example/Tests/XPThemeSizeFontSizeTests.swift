import XCTest
import XPThemeSize

final class XPThemeSizeFontSizeTests: XCTestCase {

    override func setUp() {
        super.setUp()
        XPThemeSizeManager.resetForTesting()
    }

    func testMixFontUnfoldUsesContentSize() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .normal
        let mix = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
        XCTAssertEqual(mix.unfold().pointSize, 14, accuracy: 0.1)
        manager.contentSize = .large
        XCTAssertEqual(mix.unfold().pointSize, 20, accuracy: 0.1)
    }

    func testXPFontDeltaUnfold() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .normal
        let font = XPFont(normal: .systemFont(ofSize: 13), 3)
        XCTAssertEqual(font.unfold().pointSize, 13, accuracy: 0.1)
        manager.contentSize = .large
        XCTAssertEqual(font.unfold().pointSize, 16, accuracy: 0.1)
    }
}
