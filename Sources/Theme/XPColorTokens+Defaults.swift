import UIKit

extension XPColorTokens: Equatable {
    public static func == (lhs: XPColorTokens, rhs: XPColorTokens) -> Bool {
        lhs.background.isEqual(rhs.background)
            && lhs.textPrimary.isEqual(rhs.textPrimary)
            && lhs.textSecondary.isEqual(rhs.textSecondary)
            && lhs.accent.isEqual(rhs.accent)
            && lhs.separator.isEqual(rhs.separator)
    }
}

extension XPColorTokens {

    public static let defaultLight = XPColorTokens(
        background: .white,
        textPrimary: .black,
        textSecondary: .darkGray,
        accent: .systemBlue,
        separator: .lightGray
    )

    public static let defaultDark = XPColorTokens(
        background: .black,
        textPrimary: .white,
        textSecondary: .lightGray,
        accent: .systemBlue,
        separator: .darkGray
    )
}
