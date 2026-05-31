import XCTest
import XPThemeSize

final class XPThemeSizeLegacyTests: XCTestCase {

    override func setUp() {
        super.setUp()
        XPThemeSizeManager.resetForTesting()
        XPThemeSizeManager.registerThemeModule()
    }

    func testLegacyFontSizeShim() {
        XPFontSizeManager.fontSize = .normal
        XCTAssertTrue(XPFontSizeManager.isNormalFont)
        XPFontSizeManager.switchFontSize()
        XCTAssertTrue(XPFontSizeManager.isLargeFont)
        XCTAssertEqual(XPFontSizeManager.fontSize, .large)
    }

    func testLegacyNotificationMatchesThemeNotification() {
        XCTAssertEqual(
            XPFontSizeManager.fontSizeDidChangeNotification,
            XPThemeSizeManager.themeSizeDidChangeNotification
        )
    }

    func testMixFontTypeUnfold() {
        let mix = MixFontType(normal: .normal, other: .large)
        XPThemeSizeManager.shared.contentSize = .normal
        XCTAssertEqual(mix.unfold(), .normal)
        XPThemeSizeManager.shared.contentSize = .large
        XCTAssertEqual(mix.unfold(), .large)
    }
}
