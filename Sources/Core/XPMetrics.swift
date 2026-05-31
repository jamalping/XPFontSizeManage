import CoreGraphics

public struct XPMetrics: Equatable {
    public let cornerRadiusSmall: CGFloat
    public let cornerRadiusLarge: CGFloat
    public let borderWidthThin: CGFloat
    public let borderWidthThick: CGFloat

    public static let normal = XPMetrics(
        cornerRadiusSmall: 8,
        cornerRadiusLarge: 8,
        borderWidthThin: 1,
        borderWidthThick: 2
    )

    public static let large = XPMetrics(
        cornerRadiusSmall: 8,
        cornerRadiusLarge: 20,
        borderWidthThin: 2,
        borderWidthThick: 6
    )
}
