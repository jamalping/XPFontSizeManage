//
//  ButtonDemoViewController.swift
//

import UIKit
import XPFontSizeManage

class ButtonDemoViewController: UIViewController {
    private let button = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        layoutUI()
    }
    
    private func layoutUI() {
        button.frame = CGRect(x: 40, y: 140, width: view.bounds.width - 80, height: 48)
        button.autoresizingMask = [.flexibleWidth]
        button.setTitle("普通状态", for: .normal)
        button.setTitle("选中状态", for: .selected)
        button.backgroundColor = .systemBlue
        if #available(iOS 13.0, *) {
            button.setImage(UIImage(systemName: "star"), for: .normal)
        } else {
            // Fallback on earlier versions
        }
        button.tintColor = .yellow
        
        button.aaControlNormalFont = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        button.aaControlSelectedFont = MixFont(normal: .boldSystemFont(ofSize: 16), other: .boldSystemFont(ofSize: 24))
        button.aaControlNormalTitleColor = MixColor(normal: .white, other: .red)
        button.aaControlSelectedTitleColor = MixColor(normal: .white, other: .purple)
        button.aaControlNormalInset = MixImageEdgeInset(normal: .zero, other: UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 0))
        
        button.addTarget(self, action: #selector(tapButton), for: .touchUpInside)
        view.addSubview(button)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "切换字号", style: .plain, target: self, action: #selector(toggle))
    }
    
    @objc private func tapButton() {
        button.isSelected.toggle()
    }
    
    @objc private func toggle() {
        XPFontSizeManager.switchFontSize()
    }
}


