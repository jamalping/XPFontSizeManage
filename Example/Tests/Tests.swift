import XCTest
import UIKit
import XPFontSizeManage

class Tests: XCTestCase {

    private var savedFontSize: FontSize!

    override func setUp() {
        super.setUp()
        savedFontSize = XPFontSizeManager.fontSize
        XPFontSizeManager.fontSize = .normal
    }

    override func tearDown() {
        XPFontSizeManager.fontSize = savedFontSize
        super.tearDown()
    }

    func testSwitchFontSizeTogglesMode() {
        XPFontSizeManager.fontSize = .normal
        XCTAssertTrue(XPFontSizeManager.isNormalFont)

        XPFontSizeManager.switchFontSize()
        XCTAssertTrue(XPFontSizeManager.isLargeFont)

        XPFontSizeManager.switchFontSize()
        XCTAssertTrue(XPFontSizeManager.isNormalFont)
    }

    func testSettingSameFontSizeDoesNotChangeState() {
        XPFontSizeManager.fontSize = .normal
        XPFontSizeManager.fontSize = .normal
        XCTAssertTrue(XPFontSizeManager.isNormalFont)
    }

    func testMixFontUnfoldReturnsMatchingPointSize() {
        let normal = UIFont.systemFont(ofSize: 14)
        let large = UIFont.systemFont(ofSize: 20)
        let mixFont = MixFont(normal: normal, other: large)

        XPFontSizeManager.fontSize = .normal
        XCTAssertEqual(mixFont.unfold().pointSize, 14, accuracy: 0.1)

        XPFontSizeManager.fontSize = .large
        XCTAssertEqual(mixFont.unfold().pointSize, 20, accuracy: 0.1)
    }

    func testUILabelFontSizeUpdatesWhenModeChanges() {
        let label = UILabel()
        let mixFont = MixFont(
            normal: .systemFont(ofSize: 12),
            other: .systemFont(ofSize: 18)
        )
        label.fontSize = mixFont

        XPFontSizeManager.fontSize = .normal
        XCTAssertEqual(label.font.pointSize, 12, accuracy: 0.1)

        XPFontSizeManager.fontSize = .large
        XCTAssertEqual(label.font.pointSize, 18, accuracy: 0.1)
    }

    func testFontSizeDidChangeNotificationName() {
        XCTAssertEqual(
            XPFontSizeManager.fontSizeDidChangeNotification.rawValue,
            XPFontSizeManager.Key.fontSizeChangeNotification
        )
    }
}
