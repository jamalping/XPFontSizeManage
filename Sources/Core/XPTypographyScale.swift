import UIKit

/// 某一语义样式在 normal / large 下的字号（pt）
public struct XPStyleSizePair: Equatable {
    public let normal: CGFloat
    public let large: CGFloat

    public init(normal: CGFloat, large: CGFloat) {
        self.normal = normal
        self.large = large
    }

    public func pointSize(for contentSize: XPContentSize) -> CGFloat {
        contentSize == .large ? large : normal
    }
}

/// 可注入的排版字号表（body / title / headline / caption）
public struct XPTypographyScale: Equatable {
    public var body: XPStyleSizePair
    public var title: XPStyleSizePair
    public var headline: XPStyleSizePair
    public var caption: XPStyleSizePair

    public init(
        body: XPStyleSizePair,
        title: XPStyleSizePair,
        headline: XPStyleSizePair,
        caption: XPStyleSizePair
    ) {
        self.body = body
        self.title = title
        self.headline = headline
        self.caption = caption
    }

    public static let `default` = XPTypographyScale(
        body: XPStyleSizePair(normal: 15, large: 17),
        title: XPStyleSizePair(normal: 17, large: 22),
        headline: XPStyleSizePair(normal: 18, large: 24),
        caption: XPStyleSizePair(normal: 12, large: 14)
    )
}
