//
//  DemoViewController.swift
//  XPFontSizeManage_Example
//

import UIKit
import XPThemeSize

class DemoViewController: UIViewController {
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let demos: [(title: String, subtitle: String, vc: UIViewController.Type)] = [
        ("主题与字号设置", "appearance × contentSize · Snapshot", ThemeSettingsDemoViewController.self),
        ("设计色板 extra", "fromDesignTokens · card_bg / danger", DesignColorTokensDemoViewController.self),
        ("UILabel / UITextView / UITextField", "fontSize · xp.fontSize · XPFont", LabelFontDemoViewController.self),
        ("UIButton", "分状态字体 / 颜色 / imageEdgeInsets", ButtonDemoViewController.self),
        ("UIView & CALayer", "回调 · 圆角 · 边框", ViewLayerDemoViewController.self),
        ("移除监听", "动态绑定与 fontSize = nil", RemoveObserverDemoViewController.self),
        ("1.0 兼容 API", "XPFontSizeManager · FontSize", LegacyApiDemoViewController.self)
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "XPThemeSize"
        DemoHelpers.applyDemoBackground(to: view)
        setupTableView()
        DemoHelpers.addToggleButton(to: self, action: #selector(toggleSize))
        updateModeDisplay()
    }

    private func setupTableView() {
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        tableView.dataSource = self
        tableView.delegate = self
        view.addSubview(tableView)
    }

    private func updateModeDisplay() {
        navigationItem.prompt = DemoHelpers.statusPromptText
        tableView.reloadData()
    }

    @objc private func toggleSize() {
        XPThemeSizeManager.shared.switchContentSize()
        updateModeDisplay()
    }
}

extension DemoViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        demos.count
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        "列表文字随模式放大（已绑定 MixFont）"
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell")
            ?? UITableViewCell(style: .subtitle, reuseIdentifier: "cell")
        let item = demos[indexPath.row]
        cell.textLabel?.text = item.title
        cell.detailTextLabel?.text = item.subtitle
        cell.accessoryType = .disclosureIndicator
        cell.textLabel?.fontSize = DemoHelpers.listCellFont()
        cell.detailTextLabel?.fontSize = MixFont(
            normal: .systemFont(ofSize: 12),
            other: .systemFont(ofSize: 15)
        )
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let item = demos[indexPath.row]
        let vc = item.vc.init()
        vc.title = item.title
        navigationController?.pushViewController(vc, animated: true)
    }
}
