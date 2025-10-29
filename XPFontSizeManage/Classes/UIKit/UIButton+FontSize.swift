//
//  UIButton+FontSize.swift
//  XPFontSizeManage
//
//  Referenced from AAFontSize implementation
//

import UIKit

public class AAControlFont {
    var font: MixFont
    var state: UIControl.State
    public init(font: MixFont, state: UIControl.State) {
        self.font = font
        self.state = state
    }
}

public extension UIButton {
    struct Key {
        static var buttonNormalFont: Void?
        static var buttonSelectedFont: Void?
    }
    
    /// 正常状态字体
    var aaControlNormalFont: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.buttonNormalFont) as? MixFont
        }
        set {
            if let font = aaControlNormalFont?.unfold() {
                if self.isSelected == false {
                    self.titleLabel?.font = font
                }
            }
            objc_setAssociatedObject(self, &Key.buttonNormalFont, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextNormalFont))
        }
    }
    
    /// 选中状态字体
    var aaControlSelectedFont: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.buttonSelectedFont) as? MixFont
        }
        set {
            if let font = aaControlSelectedFont?.unfold() {
                if self.isSelected == true {
                    self.titleLabel?.font = font
                }
            }
            objc_setAssociatedObject(self, &Key.buttonSelectedFont, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextSelectedFont))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateTextNormalFont() {
        if let font = aaControlNormalFont?.unfold() {
            if self.state == .normal {
                self.titleLabel?.font = font
            }
        }
    }
    
    @objc fileprivate func updateTextSelectedFont() {
        if let font = aaControlSelectedFont?.unfold() {
            if self.state == .selected {
                self.titleLabel?.font = font
            }
        }
    }
}

public extension UIButton {
    struct InsetKey {
        static var buttonImageEdgeInset: Void?
    }
    
    /// 不同字体模式下的 imageEdgeInsets
    var aaControlNormalInset: MixImageEdgeInset? {
        get {
            objc_getAssociatedObject(self, &InsetKey.buttonImageEdgeInset) as? MixImageEdgeInset
        }
        set {
            self.imageEdgeInsets = newValue?.unfold() ?? .zero
            objc_setAssociatedObject(self, &InsetKey.buttonImageEdgeInset, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateImageInset))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateImageInset() {
        if let inSet = aaControlNormalInset?.unfold() {
            self.imageEdgeInsets = inSet
        }
    }
}

public extension UIButton {
    struct TitleColorKey {
        static var buttonNormalTitleColorKey: Void?
        static var buttonSelectedTitleColorKey: Void?
    }
    
    /// 正常状态标题颜色
    var aaControlNormalTitleColor: MixColor? {
        get {
            objc_getAssociatedObject(self, &TitleColorKey.buttonNormalTitleColorKey) as? MixColor
        }
        set {
            if let color = aaControlNormalTitleColor?.unfold() {
                if self.isSelected == false {
                    self.titleLabel?.textColor = color
                }
            }
            objc_setAssociatedObject(self, &TitleColorKey.buttonNormalTitleColorKey, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextNormalColor))
        }
    }
    
    /// 选中状态标题颜色
    var aaControlSelectedTitleColor: MixColor? {
        get {
            objc_getAssociatedObject(self, &TitleColorKey.buttonSelectedTitleColorKey) as? MixColor
        }
        set {
            if let tColor = aaControlSelectedTitleColor?.unfold() {
                if self.isSelected == true {
                    self.titleLabel?.textColor = tColor
                }
            }
            objc_setAssociatedObject(self, &TitleColorKey.buttonSelectedTitleColorKey, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextSelectedColor))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateTextNormalColor() {
        if let tColor = aaControlNormalTitleColor?.unfold() {
            if self.state == .normal {
                self.titleLabel?.textColor = tColor
            }
        }
    }
    
    @objc fileprivate func updateTextSelectedColor() {
        if let tColor = aaControlSelectedTitleColor?.unfold() {
            if self.state == .selected {
                self.titleLabel?.textColor = tColor
            }
        }
    }
}


