//
//  UIView+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from AAFontSize implementation
//

import UIKit
    
public extension UIView {
    struct Key {
        static var fontSizeChange: Void?
    }
    typealias  FontSizeChangeCallBack = ((FontSize) -> Void)
    
    var fontSizeChangeCallBack: FontSizeChangeCallBack? {
        get {
            objc_getAssociatedObject(self, &Key.fontSizeChange) as? FontSizeChangeCallBack
        }
        set {
            if newValue == nil {
                objc_setAssociatedObject(self, &Key.fontSizeChange, nil, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                removeFontSizeSelectorObserver()
                return
            }
            objc_setAssociatedObject(self, &Key.fontSizeChange, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)

            addObserver(#selector(viewUpdateFontSize))
        }
    }
    
    @objc func viewUpdateFontSize() {
        self.fontSizeChangeCallBack?(AAFontSizeManager.fontSize)
    }
}


