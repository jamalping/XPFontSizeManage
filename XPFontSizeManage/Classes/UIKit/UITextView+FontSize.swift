//
//  UITextView+FontSize.swift
//  AAFontSize
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation
import UIKit

public extension UITextView {
    struct Key {
        static var font: Void?
    }
    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.font) as? MixFont
        }
        set {
            if newValue == nil {
                objc_setAssociatedObject(self, &Key.font, nil, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                removeFontSizeCallbackObserver()
                return
            }
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &Key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver { [weak self] in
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
