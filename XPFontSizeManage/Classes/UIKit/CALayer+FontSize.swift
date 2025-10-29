//
//  CALayer+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from AAFontSize implementation
//

import UIKit

public extension CALayer {
    struct key {
        static var aaCornerRadius: Void?
        static var aaBorderWidth: Void?
        
    }
    var aaCornerRadius: MixedResource<CGFloat>? {
        get {
            objc_getAssociatedObject(self, &key.aaCornerRadius) as?  MixedResource<CGFloat>
        }
        set {
            cornerRadius = newValue?.unfold() ?? 0.0
            masksToBounds = true
            objc_setAssociatedObject(self, &key.aaCornerRadius, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateCornerRadiu))
        }
    }
    
    @objc func updateCornerRadiu() {
        if let aCornerRadius = aaCornerRadius {
            self.cornerRadius = aCornerRadius.unfold()
        }
    }
    
    var aaBorderWidth: MixedResource<CGFloat>? {
        get {
            objc_getAssociatedObject(self, &key.aaBorderWidth) as?  MixedResource<CGFloat>
        }
        set {
            borderWidth = newValue?.unfold() ?? 0.0
            
            objc_setAssociatedObject(self, &key.aaBorderWidth, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateBorderWidth))
        }
    }
    
    @objc func updateBorderWidth() {
        if let aBorderWidth = aaBorderWidth {
            self.borderWidth = aBorderWidth.unfold()
        }
    }
}


