import UIKit

public struct XPColorTokens {
    public var background: UIColor
    public var textPrimary: UIColor
    public var textSecondary: UIColor
    public var accent: UIColor
    public var separator: UIColor

    public init(
        background: UIColor,
        textPrimary: UIColor,
        textSecondary: UIColor,
        accent: UIColor,
        separator: UIColor
    ) {
        self.background = background
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.accent = accent
        self.separator = separator
    }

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

public enum XPTextStyle {
    case body
    case title
    case headline
    case caption
}

public struct XPTypography {
    public let contentSize: XPContentSize

    public init(contentSize: XPContentSize) {
        self.contentSize = contentSize
    }

    public func font(for style: XPTextStyle) -> UIFont {
        let large = contentSize == .large
        switch style {
        case .body:
            return .systemFont(ofSize: large ? 17 : 15)
        case .title:
            if #available(iOS 13.0, *) {
                return .systemFont(ofSize: large ? 22 : 17, weight: .semibold)
            }
            return .boldSystemFont(ofSize: large ? 22 : 17)
        case .headline:
            return .boldSystemFont(ofSize: large ? 24 : 18)
        case .caption:
            return .systemFont(ofSize: large ? 14 : 12)
        }
    }
}

public struct XPThemeSnapshot {
    public let effectiveAppearance: XPAppearance
    public let contentSize: XPContentSize
    public let colors: XPColorTokens
    public let typography: XPTypography
    public let metrics: XPMetrics

    public init(
        effectiveAppearance: XPAppearance,
        contentSize: XPContentSize,
        colors: XPColorTokens,
        typography: XPTypography,
        metrics: XPMetrics
    ) {
        self.effectiveAppearance = effectiveAppearance
        self.contentSize = contentSize
        self.colors = colors
        self.typography = typography
        self.metrics = metrics
    }

    public static func make(appearance: XPAppearance, contentSize: XPContentSize) -> XPThemeSnapshot {
        XPThemeSnapshot(
            effectiveAppearance: appearance,
            contentSize: contentSize,
            colors: appearance == .dark ? .defaultDark : .defaultLight,
            typography: XPTypography(contentSize: contentSize),
            metrics: contentSize == .large ? .large : .normal
        )
    }

    var identity: (XPAppearance, XPContentSize) {
        (effectiveAppearance, contentSize)
    }
}
