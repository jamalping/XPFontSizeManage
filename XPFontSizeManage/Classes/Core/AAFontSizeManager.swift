//
//  AAFontSizeManager.swift
//  AAFontSizeManager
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
open class AAFontSizeManager {
    
    struct Key {
        static let fontSizeKey = "FontSizeKey"
        static let fontSizeChangeNotification = "FontSizeChangeNotification"
    }
    
    fileprivate static var currentFontSize: FontSize = FontSize.init(rawValue: UserDefaults.standard.integer(forKey: Key.fontSizeKey)) ?? FontSize.normal
    
    
    
    /// 设置字体类型
    public static var fontSize: FontSize  {
        get {
            return currentFontSize
        }
        set {
            currentFontSize = newValue
            /// 保存到本地
            UserDefaults.standard.set(newValue.rawValue, forKey: Key.fontSizeKey)
            NotificationCenter.default.post(name: NSNotification.Name.init(rawValue: Key.fontSizeChangeNotification), object: nil)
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
        self.fontSize = currentFontSize == .normal ? .large : .normal
    }
}
