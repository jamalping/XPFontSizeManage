//
//  UIView+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from AAFontSize implementation
//

import UIKit
    
public extension UIView {
    struct key {
        static var fontSizeChange = ""
    }
    typealias  FontSizeChangeCallBack = ((FontSize) -> Void)
    
    var fontSizeChangeCallBack: FontSizeChangeCallBack? {
        get {
            objc_getAssociatedObject(self, &key.fontSizeChange) as? FontSizeChangeCallBack
        }
        set {
            objc_setAssociatedObject(self, &key.fontSizeChange, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)

            addObserver(#selector(viewUpdateFontSize))
        }
    }
    
    @objc func viewUpdateFontSize() {
        self.fontSizeChangeCallBack?(AAFontSizeManager.fontSize)
    }
}


