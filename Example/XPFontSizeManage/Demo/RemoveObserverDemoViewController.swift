//
//  RemoveObserverDemoViewController.swift
//

import UIKit
import XPFontSizeManage

class RemoveObserverDemoViewController: UIViewController {
    private let infoLabel = UILabel()
    private let targetLabel = UILabel()
    private let addButton = UIButton(type: .system)
    private let removeButton = UIButton(type: .system)
    private let switchButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if #available(iOS 13.0, *) {
            view.backgroundColor = .systemBackground
        }
        layoutUI()
        bind()
    }
    
    private func layoutUI() {
        infoLabel.frame = CGRect(x: 16, y: 120, width: view.bounds.width - 32, height: 24)
        infoLabel.autoresizingMask = [.flexibleWidth]
        infoLabel.textAlignment = .center
        infoLabel.text = "当前模式：" + (XPFontSizeManager.isLargeFont ? "大号" : "普通")
        view.addSubview(infoLabel)
        
        targetLabel.frame = CGRect(x: 16, y: 160, width: view.bounds.width - 32, height: 40)
        targetLabel.autoresizingMask = [.flexibleWidth]
        targetLabel.textAlignment = .center
        targetLabel.text = "受管控的 UILabel"
        targetLabel.backgroundColor = UIColor(white: 0.95, alpha: 1)
        view.addSubview(targetLabel)
        
        addButton.frame = CGRect(x: 16, y: 220, width: view.bounds.width - 32, height: 44)
        addButton.autoresizingMask = [.flexibleWidth]
        addButton.setTitle("添加监听 (设置 fontSize)", for: .normal)
        view.addSubview(addButton)
        
        removeButton.frame = CGRect(x: 16, y: 272, width: view.bounds.width - 32, height: 44)
        removeButton.autoresizingMask = [.flexibleWidth]
        removeButton.setTitle("移除监听 (fontSize = nil)", for: .normal)
        view.addSubview(removeButton)
        
        switchButton.frame = CGRect(x: 16, y: 324, width: view.bounds.width - 32, height: 44)
        switchButton.autoresizingMask = [.flexibleWidth]
        switchButton.setTitle("切换字号 (普通/大号)", for: .normal)
        view.addSubview(switchButton)
    }
    
    private func bind() {
        addButton.addTarget(self, action: #selector(addObserve), for: .touchUpInside)
        removeButton.addTarget(self, action: #selector(removeObserve), for: .touchUpInside)
        switchButton.addTarget(self, action: #selector(toggleSize), for: .touchUpInside)
        
        // Demo：用 UIView 的回调显示模式变化
        view.fontSizeChangeCallBack = { [weak self] size in
            self?.infoLabel.text = "当前模式：" + (size == .large ? "大号" : "普通")
        }
    }
    
    @objc private func addObserve() {
        targetLabel.fontSize = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
    }
    
    @objc private func removeObserve() {
        targetLabel.fontSize = nil
    }
    
    @objc private func toggleSize() {
        XPFontSizeManager.switchFontSize()
    }
}


