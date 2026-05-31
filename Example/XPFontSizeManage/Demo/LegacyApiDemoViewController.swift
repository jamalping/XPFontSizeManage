import UIKit
import XPThemeSize

/// 验证 1.0 `XPFontSizeManager` / `FontSize` 兼容 API 仍可编译运行。
final class LegacyApiDemoViewController: UIViewController {

    private let statusLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        DemoHelpers.applyDemoBackground(to: view)
        setupUI()
        refreshStatus()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshStatus),
            name: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private func setupUI() {
        statusLabel.numberOfLines = 0
        statusLabel.textAlignment = .center
        statusLabel.font = .systemFont(ofSize: 15)
        if #available(iOS 13.0, *) {
            statusLabel.textColor = .label
        } else {
            statusLabel.textColor = .black
        }
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        let toggleButton = UIButton(type: .system)
        toggleButton.setTitle("XPFontSizeManager.switchFontSize()", for: .normal)
        toggleButton.addTarget(self, action: #selector(legacyToggle), for: .touchUpInside)

        let normalButton = UIButton(type: .system)
        normalButton.setTitle("fontSize = .normal", for: .normal)
        normalButton.addTarget(self, action: #selector(setNormal), for: .touchUpInside)

        let largeButton = UIButton(type: .system)
        largeButton.setTitle("fontSize = .large", for: .normal)
        largeButton.addTarget(self, action: #selector(setLarge), for: .touchUpInside)

        [toggleButton, normalButton, largeButton].forEach { stack.addArrangedSubview($0) }
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            statusLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stack.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 32)
        ])
    }

    @objc private func refreshStatus() {
        let mode: String
        if XPFontSizeManager.isLargeFont {
            mode = "大号 (FontSize.large)"
        } else {
            mode = "普通 (FontSize.normal)"
        }
        statusLabel.text = """
        使用 1.0 兼容层：
        XPFontSizeManager.fontSize → \(mode)
        通知名与 2.0 相同：\(XPFontSizeManager.fontSizeDidChangeNotification.rawValue)
        """
    }

    @objc private func legacyToggle() {
        XPFontSizeManager.switchFontSize()
    }

    @objc private func setNormal() {
        XPFontSizeManager.fontSize = .normal
    }

    @objc private func setLarge() {
        XPFontSizeManager.fontSize = .large
    }
}
