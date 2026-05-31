import Foundation
import UIKit

/// System interface style without requiring iOS 12+ `UIUserInterfaceStyle` in public API.
public enum XPSystemInterfaceStyle {
    case light
    case dark
    case unspecified
}

public final class XPThemeSizeManager {

    public static let shared = XPThemeSizeManager()

    public static var themeSizeDidChangeNotification: Notification.Name { .themeSizeDidChange }

    private enum Key {
        static let contentSize = "XPThemeSize.contentSize"
        static let appearancePreference = "XPThemeSize.appearancePreference"
    }

    private(set) public var currentSnapshot: XPThemeSnapshot

    public var appearancePreference: XPAppearancePreference {
        get { _appearancePreference }
        set { applyAppearancePreference(newValue) }
    }

    public var contentSize: XPContentSize {
        get { currentSnapshot.contentSize }
        set { applyContentSize(newValue) }
    }

    public var effectiveAppearance: XPAppearance {
        currentSnapshot.effectiveAppearance
    }

    public var isLargeContent: Bool {
        contentSize == .large
    }

    private var _appearancePreference: XPAppearancePreference
    private var _resolvedAppearance: XPAppearance
    private var _lastSystemStyle: XPSystemInterfaceStyle = .unspecified

    private static var appearanceResolveFn: ((XPAppearancePreference, XPSystemInterfaceStyle) -> XPAppearance)?

    public static func registerThemeAppearanceResolver(
        _ resolver: @escaping (XPAppearancePreference, XPSystemInterfaceStyle) -> XPAppearance
    ) {
        appearanceResolveFn = resolver
    }

    public typealias XPColorTokensProvider = (XPAppearance) -> XPColorTokens
    public typealias XPTypographyProvider = (XPContentSize) -> XPTypography

    /// 注册全局色板。传 `nil` 恢复内置 `defaultLight` / `defaultDark`。
    public static func registerColorTokensProvider(_ provider: XPColorTokensProvider?) {
        XPThemeTokenRegistry.colorTokensProvider = provider
        shared.rebuildSnapshot()
    }

    /// 注册全局排版。传 `nil` 恢复内置 `XPTypographyScale.default`。
    public static func registerTypographyProvider(_ provider: XPTypographyProvider?) {
        XPThemeTokenRegistry.typographyProvider = provider
        shared.rebuildSnapshot()
    }

    private init() {
        let storedSize = XPContentSize(rawValue: UserDefaults.standard.integer(forKey: Key.contentSize)) ?? .normal
        let storedPref = XPAppearancePreference(rawValue: UserDefaults.standard.integer(forKey: Key.appearancePreference)) ?? .system
        _appearancePreference = storedPref
        _resolvedAppearance = Self.resolvedAppearance(for: storedPref, systemStyle: _lastSystemStyle)
        currentSnapshot = XPThemeSnapshot.make(appearance: _resolvedAppearance, contentSize: storedSize)
    }

    public func switchContentSize() {
        contentSize = contentSize == .normal ? .large : .normal
    }

    public func refreshAppearance(for style: XPSystemInterfaceStyle) {
        _lastSystemStyle = style
        guard _appearancePreference == .system else { return }
        let resolved = Self.appearance(from: style)
        guard resolved != _resolvedAppearance else { return }
        _resolvedAppearance = resolved
        publishSnapshot()
    }

    @available(iOS 12.0, *)
    public func refreshAppearance(for style: UIUserInterfaceStyle) {
        let mapped: XPSystemInterfaceStyle
        switch style {
        case .dark: mapped = .dark
        case .light: mapped = .light
        case .unspecified: mapped = .unspecified
        @unknown default: mapped = .unspecified
        }
        refreshAppearance(for: mapped)
    }

    private func applyAppearancePreference(_ preference: XPAppearancePreference) {
        guard preference != _appearancePreference else { return }
        _appearancePreference = preference
        UserDefaults.standard.set(preference.rawValue, forKey: Key.appearancePreference)
        _resolvedAppearance = Self.resolvedAppearance(for: preference, systemStyle: _lastSystemStyle)
        publishSnapshot()
    }

    private func applyContentSize(_ size: XPContentSize) {
        guard size != currentSnapshot.contentSize else { return }
        UserDefaults.standard.set(size.rawValue, forKey: Key.contentSize)
        publishSnapshot(contentSize: size)
    }

    private func publishSnapshot(contentSize: XPContentSize? = nil) {
        let size = contentSize ?? currentSnapshot.contentSize
        let next = XPThemeSnapshot.make(appearance: _resolvedAppearance, contentSize: size)
        guard next.identity != currentSnapshot.identity else { return }
        currentSnapshot = next
        NotificationCenter.default.post(name: .themeSizeDidChange, object: nil)
    }

    private func rebuildSnapshot() {
        let next = XPThemeSnapshot.make(
            appearance: _resolvedAppearance,
            contentSize: currentSnapshot.contentSize
        )
        let identityChanged = next.identity != currentSnapshot.identity
        let colorsChanged = next.colors != currentSnapshot.colors
        let typographyChanged = next.typography != currentSnapshot.typography
        currentSnapshot = next
        if identityChanged || colorsChanged || typographyChanged {
            NotificationCenter.default.post(name: .themeSizeDidChange, object: nil)
        }
    }

    private static func resolvedAppearance(
        for preference: XPAppearancePreference,
        systemStyle: XPSystemInterfaceStyle
    ) -> XPAppearance {
        if let appearanceResolveFn {
            return appearanceResolveFn(preference, systemStyle)
        }
        switch preference {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return appearance(from: systemStyle)
        }
    }

    private static func appearance(from style: XPSystemInterfaceStyle) -> XPAppearance {
        switch style {
        case .dark:
            return .dark
        case .light, .unspecified:
            return .light
        }
    }

    #if DEBUG
    public static func resetForTesting() {
        UserDefaults.standard.removeObject(forKey: Key.contentSize)
        UserDefaults.standard.removeObject(forKey: Key.appearancePreference)
        XPThemeTokenRegistry.resetForTesting()
        appearanceResolveFn = nil
        shared._appearancePreference = .system
        shared._resolvedAppearance = .light
        shared.currentSnapshot = XPThemeSnapshot.make(appearance: .light, contentSize: .normal)
    }
    #endif
}
