//
//  NotificationManage.swift
//  XPFontSizeManage
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation

typealias AAFontCallback = (() -> Void)
/// 通知管理类，自动移除通知
class NotificationManager {
    var selectorToBoolMap: [Selector: Bool] = [:]
    weak var observer: NSObject?
    
    var callback: AAFontCallback?
    
    init(observer: NSObject) {
        self.observer = observer
    }
    
    deinit {
        if let observer = observer {
            debugPrint("移除观察者")
            NotificationCenter.default.removeObserver(observer)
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
            NotificationCenter.default.addObserver(self, selector: selector, name: NSNotification.Name.init(rawValue: AAFontSizeManager.Key.fontSizeChangeNotification), object: nil)
        }
    }
    
    func addObserver(callBack: AAFontCallback? = nil) {

        /// 存在就不加了
        if let _ = noti.callback {
            return
        }
        noti.callback = callBack
        NotificationCenter.default.addObserver(forName: NSNotification.Name.init(rawValue: AAFontSizeManager.Key.fontSizeChangeNotification), object: nil, queue: nil) { notification in
            self.noti.callback?()
        }
    }
}
