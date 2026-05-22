//
//  DemoViewController.swift
//  XPFontSizeManage_Example
//

import UIKit
import XPFontSizeManage

class DemoViewController: UIViewController {
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let demos: [(title: String, vc: UIViewController.Type)] = [
        ("UILabel / UITextView / UITextField 字体切换", LabelFontDemoViewController.self),
        ("UIButton 字体/颜色/图片Insets 切换", ButtonDemoViewController.self),
        ("UIView 回调 & CALayer 圆角/边框 切换", ViewLayerDemoViewController.self),
        ("移除监听测试", RemoveObserverDemoViewController.self)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "XPFontSizeManage Demo"
        if #available(iOS 13.0, *) {
            view.backgroundColor = .systemBackground
        } else {
            // Fallback on earlier versions
        }
        setupTableView()
//        setupToggleItem()
    }
    
    private func setupTableView() {
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
    }
    
//    private func setupToggleItem() {
//        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "切换字号", style: .plain, target: self, action: #selector(toggleSize))
//    }
    
//    @objc private func toggleSize() {
//        XPFontSizeManager.switchFontSize()
//        let msg = XPFontSizeManager.isLargeFont ? "大号" : "普通"
//        print("[Demo] 已切换到: \(msg)")
//        self.tableView.reloadData()
//    }
}

extension DemoViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return demos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = demos[indexPath.row].title
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let vcType = demos[indexPath.row].vc
        let vc = vcType.init()
        vc.title = demos[indexPath.row].title
        navigationController?.pushViewController(vc, animated: true)
    }
}

