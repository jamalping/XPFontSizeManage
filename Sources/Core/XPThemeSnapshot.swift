import UIKit

public struct XPColorTokens {
    public var background: UIColor
    public var textPrimary: UIColor
    public var textSecondary: UIColor
    public var accent: UIColor
    public var separator: UIColor
    /// 设计稿扩展 token（如 `card_bg`、`danger`），与标准五元组并存
    public var extra: [String: UIColor]

    public init(
        background: UIColor,
        textPrimary: UIColor,
        textSecondary: UIColor,
        accent: UIColor,
        separator: UIColor,
        extra: [String: UIColor] = [:]
    ) {
        self.background = background
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.accent = accent
        self.separator = separator
        self.extra = extra
    }
}

/// 设计配置表 key → 标准五元组字段名（可按设计稿命名修改）
public struct XPColorTokenMapping {
    public var background: String
    public var textPrimary: String
    public var textSecondary: String
    public var accent: String
    public var separator: String

    public init(
        background: String = "background",
        textPrimary: String = "textPrimary",
        textSecondary: String = "textSecondary",
        accent: String = "accent",
        separator: String = "separator"
    ) {
        self.background = background
        self.textPrimary = textPrimary
        self.textSecondary = textSecondary
        self.accent = accent
        self.separator = separator
    }

    public static let `default` = XPColorTokenMapping()
}

public enum XPTextStyle {
    case body
    case title
    case headline
    case caption
}

public struct XPTypography: Equatable {
    public let contentSize: XPContentSize
    public let scale: XPTypographyScale

    public init(contentSize: XPContentSize, scale: XPTypographyScale = .default) {
        self.contentSize = contentSize
        self.scale = scale
    }

    public func font(for style: XPTextStyle) -> UIFont {
        switch style {
        case .body:
            return .systemFont(ofSize: scale.body.pointSize(for: contentSize))
        case .title:
            let size = scale.title.pointSize(for: contentSize)
            if #available(iOS 13.0, *) {
                return .systemFont(ofSize: size, weight: .semibold)
            }
            return .boldSystemFont(ofSize: size)
        case .headline:
            return .boldSystemFont(ofSize: scale.headline.pointSize(for: contentSize))
        case .caption:
            return .systemFont(ofSize: scale.caption.pointSize(for: contentSize))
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
            colors: XPThemeTokenRegistry.resolveColors(for: appearance),
            typography: XPThemeTokenRegistry.resolveTypography(for: contentSize),
            metrics: contentSize == .large ? .large : .normal
        )
    }

    var identity: (XPAppearance, XPContentSize) {
        (effectiveAppearance, contentSize)
    }
}
