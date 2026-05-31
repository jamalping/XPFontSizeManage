//
//  DemoHelpers.swift
//  XPFontSizeManage_Example
//

import UIKit
import XPThemeSize

enum DemoHelpers {

    static var currentModeText: String {
        XPThemeSizeManager.shared.isLargeContent ? "大号" : "普通"
    }

    static var statusPromptText: String {
        let manager = XPThemeSizeManager.shared
        return "外观：\(appearanceLabel(manager.appearancePreference)) · 字号：\(currentModeText)"
    }

    static func appearanceLabel(_ preference: XPAppearancePreference) -> String {
        switch preference {
        case .system: return "跟随系统"
        case .light: return "浅色"
        case .dark: return "深色"
        }
    }

    static func snapshotDescription(_ snapshot: XPThemeSnapshot) -> String {
        let appearance = snapshot.effectiveAppearance == .dark ? "dark" : "light"
        let size = snapshot.contentSize == .large ? "large" : "normal"
        return """
        currentSnapshot
        · effectiveAppearance: \(appearance)
        · contentSize: \(size)
        · metrics.largeCorner: \(snapshot.metrics.cornerRadiusLarge)
        """
    }

    static func applyDemoBackground(to view: UIView) {
        if #available(iOS 13.0, *) {
            view.backgroundColor = .systemBackground
        } else {
            view.backgroundColor = .white
        }
    }

    static func statusLabel(frame: CGRect) -> UILabel {
        let label = UILabel(frame: frame)
        label.autoresizingMask = [.flexibleWidth]
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .center
        label.numberOfLines = 0
        if #available(iOS 13.0, *) {
            label.textColor = .secondaryLabel
        } else {
            label.textColor = .darkGray
        }
        label.text = "当前模式：\(currentModeText)"
        return label
    }

    static func addToggleButton(to viewController: UIViewController, action: Selector) {
        viewController.navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "切换字号",
            style: .plain,
            target: viewController,
            action: action
        )
    }

    static func listCellFont() -> MixFont {
        MixFont(normal: .systemFont(ofSize: 16), other: .systemFont(ofSize: 20))
    }
}
