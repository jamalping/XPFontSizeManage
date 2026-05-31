import UIKit

public final class XPThemeSizeAppearanceObserver {

    private static var installedWindows = NSHashTable<UIWindow>.weakObjects()

    public static func install(on window: UIWindow) {
        XPThemeSizeManager.registerThemeModule()
        guard !installedWindows.contains(window) else { return }
        installedWindows.add(window)

        let probe = TraitCollectionProbeView(frame: .zero)
        probe.isUserInteractionEnabled = false
        probe.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        probe.frame = window.bounds
        window.addSubview(probe)

        if #available(iOS 12.0, *) {
            XPThemeSizeManager.shared.refreshAppearance(for: window.traitCollection.userInterfaceStyle)
        } else {
            XPThemeSizeManager.shared.refreshAppearance(for: .unspecified)
        }
    }
}

private final class TraitCollectionProbeView: UIView {

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard #available(iOS 12.0, *) else { return }
        let previousStyle = previousTraitCollection?.userInterfaceStyle ?? .unspecified
        guard traitCollection.userInterfaceStyle != previousStyle else { return }
        XPThemeSizeManager.shared.refreshAppearance(for: traitCollection.userInterfaceStyle)
    }
}
