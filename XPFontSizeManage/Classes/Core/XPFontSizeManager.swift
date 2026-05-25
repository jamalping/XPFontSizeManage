//
//  XPFontSizeManager.swift
//  XPFontSizeManager
//
//  Created by jamalping on 2022/9/13.
//

import Foundation

/// 字体大小枚举
public enum FontSize: Int {
    case normal
    case large
}

/// 字体管理类
open class XPFontSizeManager {
    
    public struct Key {
        public static let fontSizeKey = "FontSizeKey"
        public static let fontSizeChangeNotification = "FontSizeChangeNotification"
    }
    
    /// 字号模式变更通知（`object` 为 `nil`）
    public static let fontSizeDidChangeNotification = Notification.Name(rawValue: Key.fontSizeChangeNotification)
    
    fileprivate static var currentFontSize: FontSize = FontSize(rawValue: UserDefaults.standard.integer(forKey: Key.fontSizeKey)) ?? .normal
    
    /// 设置字体类型
    public static var fontSize: FontSize  {
        get {
            return currentFontSize
        }
        set {
            guard newValue != currentFontSize else { return }
            currentFontSize = newValue
            UserDefaults.standard.set(newValue.rawValue, forKey: Key.fontSizeKey)
            UserDefaults.standard.synchronize()
            NotificationCenter.default.post(name: fontSizeDidChangeNotification, object: nil)
        }
    }
    
    /// 是否为普通字体模式
    public static var isNormalFont: Bool {
        return currentFontSize == .normal
    }
    
    /// 是否为大号字体模式
    public static var isLargeFont: Bool {
        return currentFontSize == .large
    }
    
    /// 切换字体类型
    public static func switchFontSize() {
        fontSize = currentFontSize == .normal ? .large : .normal
    }
}
