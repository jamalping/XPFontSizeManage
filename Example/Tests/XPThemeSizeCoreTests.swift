import UIKit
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

    func testColorTokensExtraAndDesignTable() {
        let design: [String: UIColor] = [
            "background": .white,
            "textPrimary": .black,
            "textSecondary": .gray,
            "accent": .blue,
            "separator": .lightGray,
            "card_bg": .cyan,
            "danger": .red
        ]
        let tokens = XPColorTokens.fromDesignTokens(design, fallback: .defaultLight)
        XCTAssertTrue(tokens.background.isEqual(UIColor.white))
        XCTAssertTrue(tokens.extra["card_bg"]?.isEqual(UIColor.cyan) ?? false)
        XCTAssertTrue(tokens.extra["danger"]?.isEqual(UIColor.red) ?? false)
        XCTAssertNil(tokens.extra["background"])

        XCTAssertTrue(tokens.color(named: "card_bg")?.isEqual(UIColor.cyan) ?? false)
        XCTAssertTrue(tokens.color(named: "background")?.isEqual(UIColor.white) ?? false)
    }

    func testRegisterCustomColorTokensProvider() {
        let customDark = XPColorTokens(
            background: .red,
            textPrimary: .yellow,
            textSecondary: .orange,
            accent: .green,
            separator: .gray
        )
        XPThemeSizeManager.registerColorTokensProvider { appearance in
            appearance == .dark ? customDark : .defaultLight
        }
        let manager = XPThemeSizeManager.shared
        manager.appearancePreference = .dark
        XCTAssertEqual(manager.currentSnapshot.colors, customDark)

        XPThemeSizeManager.registerColorTokensProvider(nil)
        manager.appearancePreference = .dark
        XCTAssertEqual(manager.currentSnapshot.colors, .defaultDark)
    }

    func testRegisterCustomTypographyProvider() {
        let customScale = XPTypographyScale(
            body: XPStyleSizePair(normal: 20, large: 28),
            title: XPStyleSizePair(normal: 22, large: 30),
            headline: XPStyleSizePair(normal: 24, large: 32),
            caption: XPStyleSizePair(normal: 11, large: 13)
        )
        XPThemeSizeManager.registerTypographyProvider { size in
            XPTypography(contentSize: size, scale: customScale)
        }
        let manager = XPThemeSizeManager.shared
        manager.contentSize = .normal
        XCTAssertEqual(
            manager.currentSnapshot.typography.font(for: .body).pointSize,
            20,
            accuracy: 0.1
        )
        manager.contentSize = .large
        XCTAssertEqual(
            manager.currentSnapshot.typography.font(for: .body).pointSize,
            28,
            accuracy: 0.1
        )

        XPThemeSizeManager.registerTypographyProvider(nil)
        manager.contentSize = .normal
        XCTAssertEqual(
            manager.currentSnapshot.typography.font(for: .body).pointSize,
            15,
            accuracy: 0.1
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
