//
//  ViewLayerDemoViewController.swift
//

import UIKit
import XPThemeSize

class ViewLayerDemoViewController: UIViewController {
    private let statusLabel = UILabel()
    private let demoView = UIView()
    private let infoLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DemoHelpers.applyDemoBackground(to: view)
        layoutUI()
        DemoHelpers.addToggleButton(to: self, action: #selector(toggle))
        applyCurrentModeAppearance()
    }

    private func layoutUI() {
        let width = view.bounds.width - 80

        statusLabel.frame = CGRect(x: 40, y: 100, width: width, height: 32)
        statusLabel.autoresizingMask = [.flexibleWidth]
        statusLabel.font = .systemFont(ofSize: 14)
        statusLabel.textAlignment = .center
        if #available(iOS 13.0, *) {
            statusLabel.textColor = .secondaryLabel
        } else {
            statusLabel.textColor = .darkGray
        }
        view.addSubview(statusLabel)

        demoView.frame = CGRect(x: 40, y: 148, width: width, height: 88)
        demoView.autoresizingMask = [.flexibleWidth]
        if #available(iOS 13.0, *) {
            demoView.backgroundColor = .systemGreen
        } else {
            demoView.backgroundColor = UIColor(red: 0.2, green: 0.78, blue: 0.35, alpha: 1)
        }
        view.addSubview(demoView)

        demoView.themeChangeCallback = { [weak self] _ in
            self?.applyCurrentModeAppearance()
        }

        demoView.layer.borderColor = UIColor.orange.cgColor
        demoView.layer.xpCornerRadius = MixedResource(normal: 8, other: 20)
        demoView.layer.xpBorderWidth = MixedResource(normal: 2, other: 6)

        infoLabel.frame = CGRect(x: 40, y: 252, width: width, height: 44)
        infoLabel.autoresizingMask = [.flexibleWidth]
        infoLabel.textAlignment = .center
        infoLabel.numberOfLines = 0
        infoLabel.textColor = .white
        infoLabel.font = .systemFont(ofSize: 14)
        view.addSubview(infoLabel)
    }

    private func applyCurrentModeAppearance() {
        let isLarge = XPThemeSizeManager.shared.isLargeContent
        statusLabel.text = "当前模式：\(DemoHelpers.currentModeText)"
        infoLabel.text = "UIView 回调\n透明度：\(isLarge ? "1.0（大号）" : "0.7（普通）")"
        demoView.alpha = isLarge ? 1.0 : 0.7
    }

    @objc private func toggle() {
        XPThemeSizeManager.shared.switchContentSize()
        applyCurrentModeAppearance()
    }
}
