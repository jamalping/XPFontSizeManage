//
//  RemoveObserverDemoViewController.swift
//

import UIKit
import XPThemeSize

class RemoveObserverDemoViewController: UIViewController {
    private let infoLabel = UILabel()
    private let targetLabel = UILabel()
    private let addButton = UIButton(type: .system)
    private let removeButton = UIButton(type: .system)
    private let switchButton = UIButton(type: .system)
    private let hintLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DemoHelpers.applyDemoBackground(to: view)
        layoutUI()
        bind()
        refreshModeStatus()
    }

    private func layoutUI() {
        let width = view.bounds.width - 32
        var y: CGFloat = 100

        infoLabel.frame = CGRect(x: 16, y: y, width: width, height: 24)
        infoLabel.autoresizingMask = [.flexibleWidth]
        infoLabel.textAlignment = .center
        infoLabel.font = .systemFont(ofSize: 14)
        if #available(iOS 13.0, *) {
            infoLabel.textColor = .secondaryLabel
        } else {
            infoLabel.textColor = .darkGray
        }
        view.addSubview(infoLabel)
        y += 36

        targetLabel.frame = CGRect(x: 16, y: y, width: width, height: 44)
        targetLabel.autoresizingMask = [.flexibleWidth]
        targetLabel.textAlignment = .center
        targetLabel.text = "受管控的 UILabel（未绑定 fontSize）"
        if #available(iOS 13.0, *) {
            targetLabel.backgroundColor = .secondarySystemBackground
        } else {
            targetLabel.backgroundColor = UIColor(white: 0.95, alpha: 1)
        }
        view.addSubview(targetLabel)
        y += 56

        addButton.frame = CGRect(x: 16, y: y, width: width, height: 44)
        addButton.autoresizingMask = [.flexibleWidth]
        addButton.setTitle("添加监听（设置 fontSize）", for: .normal)
        view.addSubview(addButton)
        y += 52

        removeButton.frame = CGRect(x: 16, y: y, width: width, height: 44)
        removeButton.autoresizingMask = [.flexibleWidth]
        removeButton.setTitle("移除监听（fontSize = nil）", for: .normal)
        view.addSubview(removeButton)
        y += 52

        switchButton.frame = CGRect(x: 16, y: y, width: width, height: 44)
        switchButton.autoresizingMask = [.flexibleWidth]
        switchButton.setTitle("切换字号", for: .normal)
        view.addSubview(switchButton)
        y += 52

        hintLabel.frame = CGRect(x: 16, y: y, width: width, height: 60)
        hintLabel.autoresizingMask = [.flexibleWidth]
        hintLabel.numberOfLines = 0
        hintLabel.font = .systemFont(ofSize: 12)
        hintLabel.textAlignment = .center
        if #available(iOS 13.0, *) {
            hintLabel.textColor = .tertiaryLabel
        } else {
            hintLabel.textColor = .gray
        }
        hintLabel.text = "移除监听后切换字号，下方 Label 字号不再变化"
        view.addSubview(hintLabel)
    }

    private func bind() {
        addButton.addTarget(self, action: #selector(addObserve), for: .touchUpInside)
        removeButton.addTarget(self, action: #selector(removeObserve), for: .touchUpInside)
        switchButton.addTarget(self, action: #selector(toggleSize), for: .touchUpInside)

        view.themeChangeCallback = { [weak self] _ in
            self?.refreshModeStatus()
        }
    }

    private func refreshModeStatus() {
        infoLabel.text = "当前模式：\(DemoHelpers.currentModeText)"
    }

    @objc private func addObserve() {
        targetLabel.fontSize = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
        targetLabel.text = "已绑定 fontSize，切换字号会生效"
    }

    @objc private func removeObserve() {
        targetLabel.fontSize = nil
        targetLabel.font = .systemFont(ofSize: 14)
        targetLabel.text = "已移除监听，切换字号不再影响此 Label"
    }

    @objc private func toggleSize() {
        XPThemeSizeManager.shared.switchContentSize()
        refreshModeStatus()
    }
}
