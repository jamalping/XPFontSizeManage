//
//  LabelFontDemoViewController.swift
//

import UIKit
import XPThemeSize

class LabelFontDemoViewController: UIViewController {
    private let statusLabel = UILabel()
    private let directLabel = UILabel()
    private var xpLabel = UILabel()
    private let deltaLabel = UILabel()
    private let textField = UITextField()
    private let textView = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()
        DemoHelpers.applyDemoBackground(to: view)
        layoutUI()
        DemoHelpers.addToggleButton(to: self, action: #selector(toggle))
        refreshModeStatus()
    }

    private func layoutUI() {
        let width = view.bounds.width - 40
        var y: CGFloat = 100

        statusLabel.frame = CGRect(x: 20, y: y, width: width, height: 36)
        statusLabel.autoresizingMask = [.flexibleWidth]
        statusLabel.font = .systemFont(ofSize: 14)
        statusLabel.textAlignment = .center
        if #available(iOS 13.0, *) {
            statusLabel.textColor = .secondaryLabel
        } else {
            statusLabel.textColor = .darkGray
        }
        view.addSubview(statusLabel)
        y += 44

        directLabel.frame = CGRect(x: 20, y: y, width: width, height: 28)
        directLabel.autoresizingMask = [.flexibleWidth]
        directLabel.text = "label.fontSize（直接属性）"
        directLabel.fontSize = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        view.addSubview(directLabel)
        y += 36

        xpLabel.frame = CGRect(x: 20, y: y, width: width, height: 28)
        xpLabel.autoresizingMask = [.flexibleWidth]
        xpLabel.text = "label.xp.fontSize（命名空间）"
        xpLabel.xp.fontSize = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        view.addSubview(xpLabel)
        y += 36

        deltaLabel.frame = CGRect(x: 20, y: y, width: width, height: 28)
        deltaLabel.autoresizingMask = [.flexibleWidth]
        deltaLabel.text = "XPFont(normal:, +3pt)"
        deltaLabel.fontSize = XPFont(normal: .systemFont(ofSize: 14), 3)
        view.addSubview(deltaLabel)
        y += 44

        textField.frame = CGRect(x: 20, y: y, width: width, height: 36)
        textField.autoresizingMask = [.flexibleWidth]
        textField.borderStyle = .roundedRect
        textField.placeholder = "UITextField"
        textField.fontSize = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
        view.addSubview(textField)
        y += 48

        textView.frame = CGRect(x: 20, y: y, width: width, height: 100)
        textView.autoresizingMask = [.flexibleWidth]
        if #available(iOS 13.0, *) {
            textView.backgroundColor = .secondarySystemBackground
        } else {
            textView.backgroundColor = UIColor(white: 0.95, alpha: 1)
        }
        textView.text = "UITextView\n右上角切换字号查看效果"
        textView.fontSize = MixFont(normal: .systemFont(ofSize: 13), other: .systemFont(ofSize: 19))
        view.addSubview(textView)
    }

    private func refreshModeStatus() {
        statusLabel.text = "当前模式：\(DemoHelpers.currentModeText)"
    }

    @objc private func toggle() {
        XPThemeSizeManager.shared.switchContentSize()
        refreshModeStatus()
    }
}
