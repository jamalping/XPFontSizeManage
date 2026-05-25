//
//  CALayer+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from XPFontSize implementation
//

import UIKit

public extension CALayer {
    struct Key {
        static var xpCornerRadius: Void?
        static var xpBorderWidth: Void?
        
    }
    var xpCornerRadius: MixedResource<CGFloat>? {
        get {
            objc_getAssociatedObject(self, &Key.xpCornerRadius) as?  MixedResource<CGFloat>
        }
        set {
            cornerRadius = newValue?.unfold() ?? 0.0
            masksToBounds = true
            objc_setAssociatedObject(self, &Key.xpCornerRadius, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateCornerRadius))
        }
    }
    
    @objc func updateCornerRadius() {
        if let mixedCornerRadius = xpCornerRadius {
            self.cornerRadius = mixedCornerRadius.unfold()
        }
    }
    
    var xpBorderWidth: MixedResource<CGFloat>? {
        get {
            objc_getAssociatedObject(self, &Key.xpBorderWidth) as?  MixedResource<CGFloat>
        }
        set {
            borderWidth = newValue?.unfold() ?? 0.0
            
            objc_setAssociatedObject(self, &Key.xpBorderWidth, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver(#selector(updateBorderWidth))
        }
    }
    
    @objc func updateBorderWidth() {
        if let mixedBorderWidth = xpBorderWidth {
            self.borderWidth = mixedBorderWidth.unfold()
        }
    }
}

