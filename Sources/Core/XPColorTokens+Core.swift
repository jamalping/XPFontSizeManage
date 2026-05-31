import UIKit

extension XPColorTokens {

    static func colors(for appearance: XPAppearance) -> XPColorTokens {
        switch appearance {
        case .dark:
            return XPColorTokens(
                background: .black,
                textPrimary: .white,
                textSecondary: .lightGray,
                accent: .systemBlue,
                separator: .darkGray
            )
        case .light:
            return XPColorTokens(
                background: .white,
                textPrimary: .black,
                textSecondary: .darkGray,
                accent: .systemBlue,
                separator: .lightGray
            )
        }
    }
}
