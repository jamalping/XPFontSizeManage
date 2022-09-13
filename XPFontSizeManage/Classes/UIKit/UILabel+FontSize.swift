//
//  UILabel+FontSize.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import UIKit

public extension UILabel {
    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &Keys.font) as? MixFont
        }
        set {
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &Keys.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            
            NotificationCenter.default.addObserver(self, selector: #selector(updateFontSize), name: NSNotification.Name(rawValue: FontSizeChangeNotification), object: nil)
        }
    }
    
    @objc func updateFontSize() {
        if let fontSize = fontSize {
            self.font = fontSize.unfold()
        }
    }
}
