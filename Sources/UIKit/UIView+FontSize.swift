import UIKit

public extension UIView {

    struct Key {
        static var themeChange: Void?
    }

    public typealias ThemeChangeCallback = (XPContentSize) -> Void

    /// 主题/字号变化回调（当前 `contentSize`）
    var themeChangeCallback: ThemeChangeCallback? {
        get {
            objc_getAssociatedObject(self, &Key.themeChange) as? ThemeChangeCallback
        }
        set {
            if newValue == nil {
                objc_setAssociatedObject(self, &Key.themeChange, nil, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                removeFontSizeSelectorObserver()
                return
            }
            objc_setAssociatedObject(self, &Key.themeChange, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            addObserver(#selector(viewUpdateThemeSize))
        }
    }

    @available(*, deprecated, renamed: "themeChangeCallback")
    var fontSizeChangeCallBack: ThemeChangeCallback? {
        get { themeChangeCallback }
        set { themeChangeCallback = newValue }
    }

    @objc func viewUpdateThemeSize() {
        themeChangeCallback?(XPThemeSizeManager.shared.contentSize)
    }

    @available(*, deprecated, renamed: "viewUpdateThemeSize")
    @objc func viewUpdateFontSize() {
        viewUpdateThemeSize()
    }
}
