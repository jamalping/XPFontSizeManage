import Foundation

extension XPThemeSizeManager {

    public static func registerThemeModule() {
        registerThemeAppearanceResolver(XPThemeAppearanceResolver.resolve)
    }
}
