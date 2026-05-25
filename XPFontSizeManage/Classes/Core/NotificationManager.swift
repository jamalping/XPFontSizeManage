//
//  NotificationManage.swift
//  XPFontSizeManage
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation

typealias XPFontCallback = (() -> Void)
/// 通知管理类，自动移除通知
class NotificationManager {
    var selectorToBoolMap: [Selector: Bool] = [:]
    weak var observer: NSObject?
    
    var callback: XPFontCallback?
    var tokens: [NSObjectProtocol] = []
    
    init(observer: NSObject) {
        self.observer = observer
    }
    
    deinit {
        if let observer = observer {
            debugPrint("移除观察者")
            NotificationCenter.default.removeObserver(observer)
        }
        tokens.forEach { NotificationCenter.default.removeObserver($0) }
        tokens.removeAll()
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
//            return NotificationManage.init(observer: self)
            let notificationManager = NotificationManager.init(observer: self)

            objc_setAssociatedObject(self, &Key.notificationManageKey, notificationManager, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            return notificationManager
        }
        set {
            objc_setAssociatedObject(self, &Key.notificationManageKey, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
    
    func addObserver(_ selector: Selector) {
        /// 已经存在就不加了
        if let bool = noti.selectorToBoolMap[selector] {
            if bool {
                return
            }
        }else {
            noti.selectorToBoolMap[selector] = true
            NotificationCenter.default.addObserver(self, selector: selector, name: NSNotification.Name.init(rawValue: XPFontSizeManager.Key.fontSizeChangeNotification), object: nil)
        }
    }
    
    func addObserver(callBack: XPFontCallback? = nil) {

        /// 存在就不加了
        if let _ = noti.callback {
            return
        }
        noti.callback = callBack
        let token = NotificationCenter.default.addObserver(forName: NSNotification.Name.init(rawValue: XPFontSizeManager.Key.fontSizeChangeNotification), object: nil, queue: nil) { [weak self] _ in
            self?.noti.callback?()
        }
        noti.tokens.append(token)
    }
    
    /// 移除“选择器方式”的字体大小监听（当前对象）
    func removeFontSizeSelectorObserver() {
        NotificationCenter.default.removeObserver(self, name: NSNotification.Name.init(rawValue: XPFontSizeManager.Key.fontSizeChangeNotification), object: nil)
        noti.selectorToBoolMap.removeAll()
    }
    
    /// 移除“闭包方式”的字体大小监听（当前对象）
    func removeFontSizeCallbackObserver() {
        noti.tokens.forEach { NotificationCenter.default.removeObserver($0) }
        noti.tokens.removeAll()
        noti.callback = nil
    }
    
    /// 一次性移除当前对象所有字体大小监听
    func removeAllFontSizeObservers() {
        removeFontSizeSelectorObserver()
        removeFontSizeCallbackObserver()
    }
}
