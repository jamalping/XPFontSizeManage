import UIKit
import XPThemeSize

/// 演示 `fromDesignTokens` + `extra` + `color(named:)`
final class DesignColorTokensDemoViewController: UIViewController {

    private let manager = XPThemeSizeManager.shared
    private let designSwitch = UISwitch()
    private let designLabel = UILabel()
    private let appearanceControl = UISegmentedControl(items: ["跟随系统", "浅色", "深色"])
    private let infoLabel = UILabel()
    private let cardView = UIView()
    private let cardTitleLabel = UILabel()
    private let cardBodyLabel = UILabel()
    private let brandChip = UILabel()
    private let dangerLabel = UILabel()
    private let accentBar = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        designSwitch.isOn = true
        setupUI()
        syncControls()
        refreshUI()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshUI),
            name: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private func setupUI() {
        designLabel.text = "使用设计色板表 (fromDesignTokens)"
        designLabel.font = .systemFont(ofSize: 16)
        designSwitch.addTarget(self, action: #selector(designSwitchChanged), for: .valueChanged)

        appearanceControl.addTarget(self, action: #selector(appearanceChanged), for: .valueChanged)

        infoLabel.numberOfLines = 0
        if #available(iOS 13.0, *) {
            infoLabel.font = .monospacedSystemFont(ofSize: 12, weight: .regular)
        } else {
            infoLabel.font = .systemFont(ofSize: 12)
        }

        cardView.layer.cornerRadius = 12
        cardView.layer.borderWidth = 1

        cardTitleLabel.text = "卡片 · token: card_bg"
        cardTitleLabel.font = .boldSystemFont(ofSize: 16)

        cardBodyLabel.text = "主文字 textPrimary · 次要 textSecondary"
        cardBodyLabel.font = .systemFont(ofSize: 14)
        cardBodyLabel.numberOfLines = 0

        brandChip.text = "  brand  "
        brandChip.font = .boldSystemFont(ofSize: 12)
        brandChip.layer.cornerRadius = 6
        brandChip.clipsToBounds = true

        dangerLabel.text = "danger · 错误提示色"
        dangerLabel.font = .systemFont(ofSize: 14)

        accentBar.layer.cornerRadius = 4

        let cardStack = UIStackView(arrangedSubviews: [cardTitleLabel, cardBodyLabel, brandChip, dangerLabel])
        cardStack.axis = .vertical
        cardStack.spacing = 10
        cardStack.alignment = .leading
        cardStack.translatesAutoresizingMaskIntoConstraints = false
        cardView.addSubview(cardStack)

        let root = UIStackView(arrangedSubviews: [
            row(label: designLabel, control: designSwitch),
            labeledRow(title: "外观", view: appearanceControl),
            infoLabel,
            accentBar,
            cardView
        ])
        root.axis = .vertical
        root.spacing = 16
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)

        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            root.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            accentBar.heightAnchor.constraint(equalToConstant: 8),
            cardStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            cardStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            cardStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 16),
            cardStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -16)
        ])
    }

    private func labeledRow(title: String, view: UIView) -> UIStackView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 14)
        if #available(iOS 13.0, *) {
            titleLabel.textColor = .secondaryLabel
        }
        let column = UIStackView(arrangedSubviews: [titleLabel, view])
        column.axis = .vertical
        column.spacing = 8
        return column
    }

    private func row(label: UILabel, control: UIControl) -> UIStackView {
        let h = UIStackView(arrangedSubviews: [label, control])
        h.axis = .horizontal
        h.alignment = .center
        h.distribution = .equalSpacing
        return h
    }

    private func syncControls() {
        switch manager.appearancePreference {
        case .system: appearanceControl.selectedSegmentIndex = 0
        case .light: appearanceControl.selectedSegmentIndex = 1
        case .dark: appearanceControl.selectedSegmentIndex = 2
        }
    }

    @objc private func designSwitchChanged() {
        if designSwitch.isOn {
            DemoDesignColorRegistry.installDesignColorProvider()
        } else {
            XPThemeSizeManager.registerColorTokensProvider(nil)
        }
        refreshUI()
    }

    @objc private func appearanceChanged() {
        switch appearanceControl.selectedSegmentIndex {
        case 1: manager.appearancePreference = .light
        case 2: manager.appearancePreference = .dark
        default: manager.appearancePreference = .system
        }
    }

    @objc private func refreshUI() {
        syncControls()
        let colors = manager.currentSnapshot.colors
        view.backgroundColor = colors.background
        infoLabel.textColor = colors.textSecondary
        infoLabel.text = colorInfoText(colors)

        accentBar.backgroundColor = colors.accent
        cardView.backgroundColor = colors.color(named: "card_bg") ?? colors.background
        cardView.layer.borderColor = colors.separator.cgColor
        cardTitleLabel.textColor = colors.textPrimary
        cardBodyLabel.textColor = colors.textSecondary
        brandChip.backgroundColor = colors.color(named: "brand")
        brandChip.textColor = colors.background
        dangerLabel.textColor = colors.color(named: "danger")
    }

    private func colorInfoText(_ colors: XPColorTokens) -> String {
        let extraKeys = colors.extra.keys.sorted().joined(separator: ", ")
        return """
        设计色板 Demo
        · provider: \(designSwitch.isOn ? "fromDesignTokens" : "内置默认")
        · effectiveAppearance: \(manager.effectiveAppearance == .dark ? "dark" : "light")
        · extra keys: \(extraKeys.isEmpty ? "(无)" : extraKeys)

        取色示例:
        colors.color(named: "card_bg")
        colors.color(named: "danger")
        """
    }
}
