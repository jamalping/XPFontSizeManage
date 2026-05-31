import Foundation

public enum XPThemeAppearanceResolver {

    public static func resolve(
        preference: XPAppearancePreference,
        systemStyle: XPSystemInterfaceStyle
    ) -> XPAppearance {
        switch preference {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return appearance(from: systemStyle)
        }
    }

    public static func appearance(from style: XPSystemInterfaceStyle) -> XPAppearance {
        switch style {
        case .dark:
            return .dark
        case .light, .unspecified:
            return .light
        }
    }
}
