import UIKit

public class XPControlFont {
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

    var xpControlNormalFont: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.buttonNormalFont) as? MixFont
        }
        set {
            if let font = newValue?.unfold(), isSelected == false {
                titleLabel?.font = font
            }
            objc_setAssociatedObject(self, &Key.buttonNormalFont, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextNormalFont))
        }
    }

    var xpControlSelectedFont: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.buttonSelectedFont) as? MixFont
        }
        set {
            if let font = newValue?.unfold(), isSelected == true {
                titleLabel?.font = font
            }
            objc_setAssociatedObject(self, &Key.buttonSelectedFont, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateTextSelectedFont))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateTextNormalFont() {
        if let font = xpControlNormalFont?.unfold(), state == .normal {
            titleLabel?.font = font
        }
    }

    @objc fileprivate func updateTextSelectedFont() {
        if let font = xpControlSelectedFont?.unfold(), state == .selected {
            titleLabel?.font = font
        }
    }
}

public extension UIButton {
    struct InsetKey {
        static var buttonImageEdgeInset: Void?
    }

    var xpControlNormalInset: MixImageEdgeInset? {
        get {
            objc_getAssociatedObject(self, &InsetKey.buttonImageEdgeInset) as? MixImageEdgeInset
        }
        set {
            imageEdgeInsets = newValue?.unfold() ?? .zero
            objc_setAssociatedObject(self, &InsetKey.buttonImageEdgeInset, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(updateImageInset))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateImageInset() {
        if let inSet = xpControlNormalInset?.unfold() {
            imageEdgeInsets = inSet
        }
    }
}

public extension UIButton {
    struct TitleColorKey {
        static var buttonNormalTitleColorKey: Void?
        static var buttonSelectedTitleColorKey: Void?
    }

    var xpControlNormalTitleColor: MixColor? {
        get {
            objc_getAssociatedObject(self, &TitleColorKey.buttonNormalTitleColorKey) as? MixColor
        }
        set {
            if let color = newValue?.unfold(), isSelected == false {
                titleLabel?.textColor = color
            }
            objc_setAssociatedObject(
                self,
                &TitleColorKey.buttonNormalTitleColorKey,
                newValue,
                objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
            addObserver(#selector(updateTextNormalColor))
        }
    }

    var xpControlSelectedTitleColor: MixColor? {
        get {
            objc_getAssociatedObject(self, &TitleColorKey.buttonSelectedTitleColorKey) as? MixColor
        }
        set {
            if let tColor = newValue?.unfold(), isSelected == true {
                titleLabel?.textColor = tColor
            }
            objc_setAssociatedObject(
                self,
                &TitleColorKey.buttonSelectedTitleColorKey,
                newValue,
                objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
            addObserver(#selector(updateTextSelectedColor))
        }
    }
}

extension UIButton {
    @objc fileprivate func updateTextNormalColor() {
        if let tColor = xpControlNormalTitleColor?.unfold(), state == .normal {
            titleLabel?.textColor = tColor
        }
    }

    @objc fileprivate func updateTextSelectedColor() {
        if let tColor = xpControlSelectedTitleColor?.unfold(), state == .selected {
            titleLabel?.textColor = tColor
        }
    }
}
