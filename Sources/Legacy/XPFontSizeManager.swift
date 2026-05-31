import Foundation

@available(*, deprecated, renamed: "XPThemeSizeManager")
public enum XPFontSizeManager {

    public struct Key {
        public static let fontSizeKey = "FontSizeKey"
        public static let fontSizeChangeNotification = "FontSizeChangeNotification"
    }

    public typealias FontSize = XPContentSize

    public static var fontSize: FontSize {
        get { XPThemeSizeManager.shared.contentSize }
        set { XPThemeSizeManager.shared.contentSize = newValue }
    }

    public static var fontSizeDidChangeNotification: Notification.Name {
        XPThemeSizeManager.themeSizeDidChangeNotification
    }

    public static func switchFontSize() {
        XPThemeSizeManager.shared.switchContentSize()
    }

    public static var isNormalFont: Bool {
        XPThemeSizeManager.shared.contentSize == .normal
    }

    public static var isLargeFont: Bool {
        XPThemeSizeManager.shared.isLargeContent
    }
}
