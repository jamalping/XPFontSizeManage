import UIKit

extension XPColorTokens {

    /// 按 token 名取色：先查标准五元组字段名，再查 `extra`。
    public func color(named token: String) -> UIColor? {
        switch token {
        case "background": return background
        case "textPrimary": return textPrimary
        case "textSecondary": return textSecondary
        case "accent": return accent
        case "separator": return separator
        default: return extra[token]
        }
    }

    /// 从设计稿配置表构建：映射标准字段，**未映射的 key 全部进入 `extra`**。
    public static func fromDesignTokens(
        _ design: [String: UIColor],
        mapping: XPColorTokenMapping = .default,
        fallback: XPColorTokens
    ) -> XPColorTokens {
        var remaining = design
        func take(_ key: String, default fallbackColor: UIColor) -> UIColor {
            if let color = remaining.removeValue(forKey: key) {
                return color
            }
            return fallbackColor
        }
        return XPColorTokens(
            background: take(mapping.background, default: fallback.background),
            textPrimary: take(mapping.textPrimary, default: fallback.textPrimary),
            textSecondary: take(mapping.textSecondary, default: fallback.textSecondary),
            accent: take(mapping.accent, default: fallback.accent),
            separator: take(mapping.separator, default: fallback.separator),
            extra: remaining
        )
    }
}
