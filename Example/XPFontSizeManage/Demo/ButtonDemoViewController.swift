//
//  ButtonDemoViewController.swift
//

import UIKit
import XPThemeSize

class ButtonDemoViewController: UIViewController {
    private let statusLabel = UILabel()
    private let button = UIButton(type: .system)
    private let hintLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DemoHelpers.applyDemoBackground(to: view)
        layoutUI()
        DemoHelpers.addToggleButton(to: self, action: #selector(toggle))
        refreshModeStatus()
    }

    private func layoutUI() {
        let width = view.bounds.width - 40

        statusLabel.frame = CGRect(x: 20, y: 100, width: width, height: 36)
        statusLabel.autoresizingMask = [.flexibleWidth]
        statusLabel.font = .systemFont(ofSize: 14)
        statusLabel.textAlignment = .center
        if #available(iOS 13.0, *) {
            statusLabel.textColor = .secondaryLabel
        } else {
            statusLabel.textColor = .darkGray
        }
        view.addSubview(statusLabel)

        button.frame = CGRect(x: 40, y: 150, width: view.bounds.width - 80, height: 52)
        button.autoresizingMask = [.flexibleWidth]
        button.setTitle("普通状态", for: .normal)
        button.setTitle("选中状态", for: .selected)
        if #available(iOS 13.0, *) {
            button.backgroundColor = .systemBlue
            button.setImage(UIImage(systemName: "star"), for: .normal)
        } else {
            button.backgroundColor = UIColor(red: 0.0, green: 0.48, blue: 1.0, alpha: 1)
        }
        button.tintColor = .yellow

        button.xpControlNormalFont = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        button.xpControlSelectedFont = MixFont(normal: .boldSystemFont(ofSize: 16), other: .boldSystemFont(ofSize: 24))
        button.xpControlNormalTitleColor = MixColor(normal: .white, other: UIColor(white: 1.0, alpha: 0.92))
        button.xpControlSelectedTitleColor = MixColor(normal: .white, other: UIColor(white: 0.95, alpha: 1))
        button.xpControlNormalInset = MixImageEdgeInset(
            normal: .zero,
            other: UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 0)
        )

        button.addTarget(self, action: #selector(tapButton), for: .touchUpInside)
        view.addSubview(button)

        hintLabel.frame = CGRect(x: 20, y: 220, width: width, height: 48)
        hintLabel.autoresizingMask = [.flexibleWidth]
        hintLabel.numberOfLines = 0
        hintLabel.font = .systemFont(ofSize: 12)
        hintLabel.textAlignment = .center
        if #available(iOS 13.0, *) {
            hintLabel.textColor = .tertiaryLabel
        } else {
            hintLabel.textColor = .gray
        }
        hintLabel.text = "点击按钮切换选中；颜色为大号模式下略浅的白色（非主题色切换）"
        view.addSubview(hintLabel)
    }

    private func refreshModeStatus() {
        statusLabel.text = "当前模式：\(DemoHelpers.currentModeText)"
    }

    @objc private func tapButton() {
        button.isSelected.toggle()
    }

    @objc private func toggle() {
        XPThemeSizeManager.shared.switchContentSize()
        refreshModeStatus()
    }
}
