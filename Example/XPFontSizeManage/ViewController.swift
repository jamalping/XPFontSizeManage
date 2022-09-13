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

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        
        let label = UILabel.init(frame: CGRect.init(x: 100, y: 100, width: 100, height: 30))
        label.text = "label"
        label.fontSize = MixFont.init(normal: UIFont.systemFont(ofSize: 13), night: UIFont.systemFont(ofSize: 20))
        view.addSubview(label)
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        XPFontSizeManage.XPFontSizeManege.switchFontSize()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

}

