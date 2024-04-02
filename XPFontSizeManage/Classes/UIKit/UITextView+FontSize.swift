//
//  UITextView+FontSize.swift
//  AAFontSize
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation
import UIKit

public extension UITextView {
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
    
            addObserver { [weak self] _ in
                if let fontSize = self?.fontSize {
                    self?.font = fontSize.unfold()
                }
            }
        }
    }
    
    @objc func updateFontSize() {
        if let fontSize = fontSize {
            self.font = fontSize.unfold()
        }
    }
}
