import Foundation

public typealias XPThemeCallback = () -> Void

/// 通知管理类，自动移除通知
class NotificationManager {
    var selectorToBoolMap: [Selector: Bool] = [:]
    weak var observer: NSObject?

    var callback: XPThemeCallback?
    var tokens: [NSObjectProtocol] = []

    init(observer: NSObject) {
        self.observer = observer
    }

    deinit {
        tokens.forEach { NotificationCenter.default.removeObserver($0) }
        tokens.removeAll()
        if let observer = observer {
            NotificationCenter.default.removeObserver(
                observer,
                name: XPThemeSizeManager.themeSizeDidChangeNotification,
                object: nil
            )
        }
    }
}

extension NSObject {

    struct Key {
        static var notificationManageKey: Void?
    }

    var noti: NotificationManager {
        get {
            if let manage =
                objc_getAssociatedObject(self, &Key.notificationManageKey) as? NotificationManager {
                return manage
            }
            let notificationManager = NotificationManager(observer: self)
            objc_setAssociatedObject(
                self,
                &Key.notificationManageKey,
                notificationManager,
                objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
            return notificationManager
        }
        set {
            objc_setAssociatedObject(
                self,
                &Key.notificationManageKey,
                newValue,
                objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
        }
    }

    func addObserver(_ selector: Selector) {
        if let bool = noti.selectorToBoolMap[selector], bool {
            return
        }
        noti.selectorToBoolMap[selector] = true
        NotificationCenter.default.addObserver(
            self,
            selector: selector,
            name: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil
        )
    }

    func addObserver(callBack: XPThemeCallback? = nil) {
        if noti.callback != nil {
            return
        }
        noti.callback = callBack
        let token = NotificationCenter.default.addObserver(
            forName: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil,
            queue: nil
        ) { [weak self] _ in
            self?.noti.callback?()
        }
        noti.tokens.append(token)
    }

    /// 移除“选择器方式”的主题/字号监听（当前对象）
    func removeFontSizeSelectorObserver() {
        NotificationCenter.default.removeObserver(
            self,
            name: XPThemeSizeManager.themeSizeDidChangeNotification,
            object: nil
        )
        noti.selectorToBoolMap.removeAll()
    }

    /// 移除“闭包方式”的主题/字号监听（当前对象）
    func removeFontSizeCallbackObserver() {
        noti.tokens.forEach { NotificationCenter.default.removeObserver($0) }
        noti.tokens.removeAll()
        noti.callback = nil
    }

    /// 一次性移除当前对象所有主题/字号监听
    func removeAllFontSizeObservers() {
        removeFontSizeSelectorObserver()
        removeFontSizeCallbackObserver()
    }
}
