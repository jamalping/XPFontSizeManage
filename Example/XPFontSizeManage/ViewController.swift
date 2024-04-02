//
//  ViewController.swift
//  XPFontSizeManage
//
//  Created by jamalping on 09/13/2022.
//  Copyright (c) 2022 jamalping. All rights reserved.
//

import UIKit
import XPFontSizeManage

class ViewController: UIViewController {

    var label: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        
        label = UILabel.init(frame: CGRect.init(x: 100, y: 100, width: 100, height: 30))
        label.text = "label"
//        label.fontSize = AAFont()
        view.addSubview(label)
        label.isUserInteractionEnabled = true
        label.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(tap)))
        
        let label1 = UILabel.init(frame: CGRect.init(x: 100, y: 200, width: 100, height: 30))
        label1.text = "label"
        label1.fontSize = AAFont()
        view.addSubview(label1)
        /// 第一种方式
        label.fontSize = MixFont(normal: UIFont.systemFont(ofSize: 23), other: UIFont.systemFont(ofSize: 25))
        /// 第二种方式
//        label.xp.fontSize = MixFont(normal: UIFont.systemFont(ofSize: 13), other: UIFont.systemFont(ofSize: 15))

//        label.xp.fontSize = MixFont(normal: UIFont.systemFont(ofSize: 23), other: UIFont.systemFont(ofSize: 25))
        /// 第三种方式。目前不完善，对象一创建就释放了
//        label.xp.font.onNext(MixFont(normal: UIFont.systemFont(ofSize: 23), other: UIFont.systemFont(ofSize: 25)))

        
        view.addGestureRecognizer(UITapGestureRecognizer.init(target: self, action: #selector(tap)))
    }
    
    
    @objc func tap() {
        AAFontSizeManager.switchFontSize()
    }
    
    @objc func viewTap() {
        let navigation = UINavigationController.init(rootViewController: ViewController())
        self.present(navigation, animated: true, completion: nil)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
//        let navigation = UINavigationController.init(rootViewController: ViewController())
        
//        self.present(navigation, animated: true, completion: nil)
//        self.navigationController?.pushViewController(ViewController(), animated: true)
//        if event?.touches(for: self.view)?.first?.tapCount == 2 {
//            
//            
//        }else {        
//            XPFontSizeManage.XPFontSizeManege.switchFontSize()
//        }
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    deinit {
//        print("释放了吗\(self.label.noti.observer)")
//        NotificationCenter.default.removeObserver(self.label)
    }
}

