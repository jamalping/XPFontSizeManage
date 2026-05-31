import Foundation

public enum XPAppearance: Int, Equatable {
    case light
    case dark
}

public enum XPAppearancePreference: Int, Equatable {
    case system
    case light
    case dark
}

public enum XPContentSize: Int, Equatable {
    case normal
    case large
}

extension Notification.Name {
    public static let themeSizeDidChange = Notification.Name("XPThemeSizeDidChangeNotification")
}
