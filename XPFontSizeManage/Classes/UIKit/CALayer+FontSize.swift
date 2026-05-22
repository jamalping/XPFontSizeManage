//
//  CALayer+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from XPFontSize implementation
//

import UIKit

public extension CALayer {
    struct Key {
        static var aaCornerRadius: Void?
        static var aaBorderWidth: Void?
        
    }
    var aaCornerRadius: MixedResource<CGFloat>? {
        get {
            objc_getAssociatedObject(self, &Key.aaCornerRadius) as?  MixedResource<CGFloat>
        }
        set {
            cornerRadius = newValue?.unfold() ?? 0.0
            masksToBounds = true
            objc_setAssociatedObject(self, &Key.aaCornerRadius, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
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
            objc_getAssociatedObject(self, &Key.aaBorderWidth) as?  MixedResource<CGFloat>
        }
        set {
            borderWidth = newValue?.unfold() ?? 0.0
            
            objc_setAssociatedObject(self, &Key.aaBorderWidth, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateBorderWidth))
        }
    }
    
    @objc func updateBorderWidth() {
        if let aBorderWidth = aaBorderWidth {
            self.borderWidth = aBorderWidth.unfold()
        }
    }
}


