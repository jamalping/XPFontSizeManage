//
//  UILabel+FontSize.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import UIKit

public extension UILabel {
    struct key {
        static  var font = "font"
    }
    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &key.font) as? MixFont
        }
        set {
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateFontSize))
        }
    }
    
    @objc func updateFontSize() {
        if let fontSize = fontSize {
            self.font = fontSize.unfold()
        }
    }
}

extension XPFontSizeCompatiable where Self : UILabel {
    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &key.font) as? MixFont
        }
        set {
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateFontSize))
        }
    }
    
    @objc func updateFontSize() {
        if let fontSize = fontSize {
            self.font = fontSize.unfold()
        }
    }
}

