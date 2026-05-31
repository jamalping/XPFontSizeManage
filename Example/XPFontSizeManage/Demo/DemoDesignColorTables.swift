import UIKit
import XPThemeSize

/// 模拟设计稿导出的色板表（light / dark 各一份）
enum DemoDesignColorTables {

    static func table(for appearance: XPAppearance) -> [String: UIColor] {
        appearance == .dark ? dark : light
    }

    private static let light: [String: UIColor] = [
        "background": UIColor(red: 0.96, green: 0.97, blue: 0.98, alpha: 1),
        "textPrimary": UIColor(red: 0.12, green: 0.14, blue: 0.18, alpha: 1),
        "textSecondary": UIColor(red: 0.45, green: 0.48, blue: 0.52, alpha: 1),
        "accent": UIColor(red: 0.20, green: 0.47, blue: 0.95, alpha: 1),
        "separator": UIColor(red: 0.85, green: 0.87, blue: 0.90, alpha: 1),
        "card_bg": UIColor(red: 1.0, green: 0.98, blue: 0.94, alpha: 1),
        "danger": UIColor(red: 0.90, green: 0.22, blue: 0.21, alpha: 1),
        "brand": UIColor(red: 0.45, green: 0.18, blue: 0.72, alpha: 1)
    ]

    private static let dark: [String: UIColor] = [
        "background": UIColor(red: 0.08, green: 0.09, blue: 0.11, alpha: 1),
        "textPrimary": UIColor(red: 0.95, green: 0.96, blue: 0.98, alpha: 1),
        "textSecondary": UIColor(red: 0.65, green: 0.68, blue: 0.72, alpha: 1),
        "accent": UIColor(red: 0.35, green: 0.62, blue: 1.0, alpha: 1),
        "separator": UIColor(red: 0.22, green: 0.24, blue: 0.28, alpha: 1),
        "card_bg": UIColor(red: 0.14, green: 0.16, blue: 0.22, alpha: 1),
        "danger": UIColor(red: 1.0, green: 0.35, blue: 0.33, alpha: 1),
        "brand": UIColor(red: 0.72, green: 0.45, blue: 1.0, alpha: 1)
    ]
}
