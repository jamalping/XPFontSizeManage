//
//  ViewLayerDemoViewController.swift
//

import UIKit
import XPFontSizeManage

class ViewLayerDemoViewController: UIViewController {
    private let demoView = UIView()
    private let infoLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        layoutUI()
    }
    
    private func layoutUI() {
        demoView.frame = CGRect(x: 40, y: 140, width: view.bounds.width - 80, height: 80)
        demoView.autoresizingMask = [.flexibleWidth]
        demoView.backgroundColor = .systemGreen
        view.addSubview(demoView)
        
        // UIView 回调
        demoView.fontSizeChangeCallBack = { [weak self] size in
            guard let self = self else { return }
            self.infoLabel.text = "模式：" + (size == .large ? "大号" : "普通")
            self.demoView.alpha = (size == .large ? 1.0 : 0.7)
        }
        
        // CALayer 多模式圆角/边框
        demoView.layer.borderColor = UIColor.orange.cgColor
        demoView.layer.xpCornerRadius = MixedResource(normal: 8, other: 20)
        demoView.layer.xpBorderWidth = MixedResource(normal: 2, other: 6)
        
        infoLabel.frame = CGRect(x: 40, y: 240, width: view.bounds.width - 80, height: 24)
        infoLabel.autoresizingMask = [.flexibleWidth]
        infoLabel.textAlignment = .center
        infoLabel.textColor = .white
        view.addSubview(infoLabel)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "切换字号", style: .plain, target: self, action: #selector(toggle))
    }
    
    @objc private func toggle() {
        XPFontSizeManager.switchFontSize()
    }
}


