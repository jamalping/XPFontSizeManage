import XCTest
import XPThemeSize

final class XPThemeSizeCoreTests: XCTestCase {

    override func setUp() {
        super.setUp()
        XPThemeSizeManager.resetForTesting()
        XPThemeSizeManager.registerThemeModule()
    }

    func testDefaultSnapshotIsLightNormal() {
        let manager = XPThemeSizeManager.shared
        XCTAssertEqual(manager.currentSnapshot.effectiveAppearance, .light)
        XCTAssertEqual(manager.currentSnapshot.contentSize, .normal)
    }

    func testContentSizeChangeUpdatesSnapshot() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .large
        XCTAssertEqual(manager.currentSnapshot.contentSize, .large)
        XCTAssertEqual(manager.currentSnapshot.metrics, .large)
    }

    func testAppearancePreferenceDark() {
        let manager = XPThemeSizeManager.shared
        manager.appearancePreference = .dark
        XCTAssertEqual(manager.currentSnapshot.effectiveAppearance, .dark)
        XCTAssertEqual(manager.currentSnapshot.colors, XPColorTokens.defaultDark)
    }

    func testAppearanceResolverSystemDark() {
        XCTAssertEqual(
            XPThemeAppearanceResolver.resolve(preference: .system, systemStyle: .dark),
            .dark
        )
    }

    func testSameContentSizeDoesNotPostDuplicateNotification() {
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .large
        let exp = expectation(description: "notify once")
        exp.isInverted = true
        let token = NotificationCenter.default.addObserver(
            forName: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil,
            queue: nil
        ) { _ in exp.fulfill() }
        manager.contentSize = .large
        wait(for: [exp], timeout: 0.3)
        NotificationCenter.default.removeObserver(token)
    }
}
