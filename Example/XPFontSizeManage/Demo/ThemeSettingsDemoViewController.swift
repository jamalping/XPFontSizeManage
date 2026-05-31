import UIKit
import XPThemeSize

final class ThemeSettingsDemoViewController: UIViewController {

    private let manager = XPThemeSizeManager.shared
    private let appearanceControl = UISegmentedControl(items: ["跟随系统", "浅色", "深色"])
    private let largeModeSwitch = UISwitch()
    private let largeModeLabel = UILabel()
    private let snapshotLabel = UILabel()
    private let previewView = UIView()
    private let previewTitleLabel = UILabel()
    private let previewBodyLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        XPThemeSizeManager.registerThemeModule()
        DemoHelpers.applyDemoBackground(to: view)
        setupUI()
        syncControlsFromManager()
        refreshSnapshotDisplay()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshSnapshotDisplay),
            name: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private func setupUI() {
        appearanceControl.selectedSegmentIndex = 0
        appearanceControl.addTarget(self, action: #selector(appearanceChanged), for: .valueChanged)

        largeModeLabel.text = "大字模式 (contentSize)"
        largeModeLabel.font = .systemFont(ofSize: 16)
        largeModeSwitch.addTarget(self, action: #selector(largeModeChanged), for: .valueChanged)

        snapshotLabel.numberOfLines = 0
        snapshotLabel.font = .systemFont(ofSize: 14)
        if #available(iOS 13.0, *) {
            snapshotLabel.textColor = .secondaryLabel
        } else {
            snapshotLabel.textColor = .darkGray
        }

        previewView.layer.cornerRadius = 12
        previewView.layer.borderWidth = 1
        previewView.translatesAutoresizingMaskIntoConstraints = false

        previewTitleLabel.text = "预览"
        previewTitleLabel.font = .boldSystemFont(ofSize: 15)
        previewTitleLabel.translatesAutoresizingMaskIntoConstraints = false

        previewBodyLabel.text = "示例正文 · Snapshot 驱动颜色"
        previewBodyLabel.numberOfLines = 0
        previewBodyLabel.font = manager.currentSnapshot.typography.font(for: .body)
        previewBodyLabel.translatesAutoresizingMaskIntoConstraints = false

        previewView.addSubview(previewTitleLabel)
        previewView.addSubview(previewBodyLabel)

        let stack = UIStackView(arrangedSubviews: [
            labeledRow(title: "外观 (appearancePreference)", view: appearanceControl),
            row(label: largeModeLabel, control: largeModeSwitch),
            snapshotLabel,
            previewView
        ])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            previewView.heightAnchor.constraint(greaterThanOrEqualToConstant: 100),
            previewTitleLabel.leadingAnchor.constraint(equalTo: previewView.leadingAnchor, constant: 16),
            previewTitleLabel.trailingAnchor.constraint(equalTo: previewView.trailingAnchor, constant: -16),
            previewTitleLabel.topAnchor.constraint(equalTo: previewView.topAnchor, constant: 16),
            previewBodyLabel.leadingAnchor.constraint(equalTo: previewView.leadingAnchor, constant: 16),
            previewBodyLabel.trailingAnchor.constraint(equalTo: previewView.trailingAnchor, constant: -16),
            previewBodyLabel.topAnchor.constraint(equalTo: previewTitleLabel.bottomAnchor, constant: 8),
            previewBodyLabel.bottomAnchor.constraint(equalTo: previewView.bottomAnchor, constant: -16)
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

    private func syncControlsFromManager() {
        switch manager.appearancePreference {
        case .system: appearanceControl.selectedSegmentIndex = 0
        case .light: appearanceControl.selectedSegmentIndex = 1
        case .dark: appearanceControl.selectedSegmentIndex = 2
        }
        largeModeSwitch.isOn = manager.contentSize == .large
    }

    @objc private func appearanceChanged() {
        switch appearanceControl.selectedSegmentIndex {
        case 1: manager.appearancePreference = .light
        case 2: manager.appearancePreference = .dark
        default: manager.appearancePreference = .system
        }
    }

    @objc private func largeModeChanged() {
        manager.contentSize = largeModeSwitch.isOn ? .large : .normal
    }

    @objc private func refreshSnapshotDisplay() {
        syncControlsFromManager()
        let snap = manager.currentSnapshot
        snapshotLabel.text = DemoHelpers.snapshotDescription(snap)

        previewView.backgroundColor = snap.colors.background
        previewView.layer.borderColor = snap.colors.separator.cgColor
        previewTitleLabel.textColor = snap.colors.textSecondary
        previewBodyLabel.textColor = snap.colors.textPrimary
        previewBodyLabel.font = snap.typography.font(for: .body)
    }
}
