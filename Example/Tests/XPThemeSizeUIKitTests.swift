import XCTest
import UIKit
import XPThemeSize

final class XPThemeSizeUIKitTests: XCTestCase {

    private var savedContentSize: XPContentSize!

    override func setUp() {
        super.setUp()
        XPThemeSizeManager.resetForTesting()
        XPThemeSizeManager.registerThemeModule()
        savedContentSize = XPThemeSizeManager.shared.contentSize
        XPThemeSizeManager.shared.contentSize = .normal
    }

    override func tearDown() {
        XPThemeSizeManager.shared.contentSize = savedContentSize
        super.tearDown()
    }

    func testSwitchContentSizeTogglesMode() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .normal
        XCTAssertFalse(manager.isLargeContent)

        manager.switchContentSize()
        XCTAssertTrue(manager.isLargeContent)

        manager.switchContentSize()
        XCTAssertFalse(manager.isLargeContent)
    }

    func testSettingSameContentSizeDoesNotChangeState() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .normal
        manager.contentSize = .normal
        XCTAssertFalse(manager.isLargeContent)
    }

    func testMixFontUnfoldReturnsMatchingPointSize() {
        let manager = XPThemeSizeManager.shared
        let normal = UIFont.systemFont(ofSize: 14)
        let large = UIFont.systemFont(ofSize: 20)
        let mixFont = MixFont(normal: normal, other: large)

        manager.contentSize = .normal
        XCTAssertEqual(mixFont.unfold().pointSize, 14, accuracy: 0.1)

        manager.contentSize = .large
        XCTAssertEqual(mixFont.unfold().pointSize, 20, accuracy: 0.1)
    }

    func testUILabelFontSizeUpdatesWhenModeChanges() {
        let manager = XPThemeSizeManager.shared
        let label = UILabel()
        let mixFont = MixFont(
            normal: .systemFont(ofSize: 12),
            other: .systemFont(ofSize: 18)
        )
        label.fontSize = mixFont

        manager.contentSize = .normal
        XCTAssertEqual(label.font.pointSize, 12, accuracy: 0.1)

        manager.contentSize = .large
        XCTAssertEqual(label.font.pointSize, 18, accuracy: 0.1)
    }

    func testThemeSizeDidChangeNotificationName() {
        XCTAssertEqual(
            XPThemeSizeManager.themeSizeDidChangeNotification,
            Notification.Name.themeSizeDidChange
        )
    }
}
