//
//  NSObject+FontType.swift
//  XPFontSize
//
//  Created by lixiaoping on 2022/9/28.
//

import Foundation

//public extension NSObject {
//    struct key {
//        static  var mixfontType = "mixfontType"
//        static  var fontType = "fontType"
//    }
//    var mixFontType: MixFontType? {
//        get {
//            objc_getAssociatedObject(self, &key.mixfontType) as? MixFontType
//        }
//        set {
//            fontType = newValue?.unfold()
//            objc_setAssociatedObject(self, &key.mixfontType, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
//    
//            addObserver(#selector(updateFontType))
//        }
//    }
//    
//    var fontType: FontType? {
//        get {
//            objc_getAssociatedObject(self, &key.fontType) as? FontType
//        }
//        set {
//            objc_setAssociatedObject(self, &key.fontType, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
//        }
//    }
//    
//    @objc func updateFontType() {
//        if let mixFontType = mixFontType {
//            self.fontType = mixFontType.unfold()
//        }
//    }
//}
