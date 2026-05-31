import UIKit
import XPThemeSize

enum DemoDesignColorRegistry {

    static func installDesignColorProvider() {
        XPThemeSizeManager.registerColorTokensProvider { appearance in
            makeTokens(for: appearance)
        }
    }

    static func makeTokens(for appearance: XPAppearance) -> XPColorTokens {
        let table = DemoDesignColorTables.table(for: appearance)
        let fallback = appearance == .dark ? XPColorTokens.defaultDark : XPColorTokens.defaultLight
        return XPColorTokens.fromDesignTokens(table, mapping: .default, fallback: fallback)
    }
}
