import Foundation

/// 全局 Snapshot 色板 / 排版解析（由 `XPThemeSizeManager` 注册 API 写入）
enum XPThemeTokenRegistry {

    static var colorTokensProvider: ((XPAppearance) -> XPColorTokens)?
    static var typographyProvider: ((XPContentSize) -> XPTypography)?

    static func resolveColors(for appearance: XPAppearance) -> XPColorTokens {
        if let colorTokensProvider {
            return colorTokensProvider(appearance)
        }
        return XPColorTokens.tokens(for: appearance)
    }

    static func resolveTypography(for contentSize: XPContentSize) -> XPTypography {
        if let typographyProvider {
            return typographyProvider(contentSize)
        }
        return XPTypography(contentSize: contentSize)
    }

    static func resetForTesting() {
        colorTokensProvider = nil
        typographyProvider = nil
    }
}
