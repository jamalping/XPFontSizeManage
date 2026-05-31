import UIKit

extension XPColorTokens: Equatable {
    public static func == (lhs: XPColorTokens, rhs: XPColorTokens) -> Bool {
        guard lhs.background.isEqual(rhs.background),
              lhs.textPrimary.isEqual(rhs.textPrimary),
              lhs.textSecondary.isEqual(rhs.textSecondary),
              lhs.accent.isEqual(rhs.accent),
              lhs.separator.isEqual(rhs.separator),
              lhs.extra.count == rhs.extra.count
        else { return false }
        for (key, color) in lhs.extra {
            guard let other = rhs.extra[key], color.isEqual(other) else { return false }
        }
        return true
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

    public static func tokens(for appearance: XPAppearance) -> XPColorTokens {
        appearance == .dark ? .defaultDark : .defaultLight
    }
}
