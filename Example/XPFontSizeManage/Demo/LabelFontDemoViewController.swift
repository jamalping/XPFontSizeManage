//
//  LabelFontDemoViewController.swift
//

import UIKit
import XPFontSizeManage

class LabelFontDemoViewController: UIViewController {
    private var label = UILabel()
    private let textField = UITextField()
    private let textView = UITextView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        layoutUI()
    }
    
    private func layoutUI() {
        label.frame = CGRect(x: 20, y: 120, width: view.bounds.width - 40, height: 30)
        label.autoresizingMask = [.flexibleWidth]
        label.text = "UILabel 字体跟随模式变化"
        view.addSubview(label)
        /// 方式： 1
//        label.fontSize = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        /// 方式： 2
        label.xp.fontSize = MixFont(normal: .systemFont(ofSize: 15), other: .systemFont(ofSize: 22))
        
        textField.frame = CGRect(x: 20, y: 170, width: view.bounds.width - 40, height: 36)
        textField.autoresizingMask = [.flexibleWidth]
        textField.borderStyle = .roundedRect
        textField.placeholder = "UITextField 字体跟随模式变化"
        textField.fontSize = MixFont(normal: .systemFont(ofSize: 14), other: .systemFont(ofSize: 20))
        view.addSubview(textField)
        
        textView.frame = CGRect(x: 20, y: 220, width: view.bounds.width - 40, height: 120)
        textView.autoresizingMask = [.flexibleWidth]
        textView.backgroundColor = UIColor.white
        textView.text = "UITextView 字体跟随模式变化\n点击右上角“切换字号”查看效果"
        textView.fontSize = MixFont(normal: .systemFont(ofSize: 13), other: .systemFont(ofSize: 19))
        view.addSubview(textView)
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "切换字号", style: .plain, target: self, action: #selector(toggle))
    }
    
    @objc private func toggle() {
        XPFontSizeManager.switchFontSize()
    }
}


