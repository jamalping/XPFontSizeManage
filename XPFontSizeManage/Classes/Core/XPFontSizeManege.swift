//
//  XPFontSizeManege.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import Foundation

public let FontSizeChangeNotification = "FontSizeChangeNotification"
private let FontSizeKey = "FontSizeKey"

/// 字体管理类
open class XPFontSizeManege {
    
    fileprivate static var currentFontSize: FontSize = FontSize.init(rawValue: UserDefaults.standard.integer(forKey: FontSizeKey)) ?? FontSize.normal
    
    public enum FontSize: Int {
        case normal
        case large
    }
    
    /// 设置字体类型
    public static var fontSize: FontSize  {
        get {
            return currentFontSize
        }
        set {
            currentFontSize = newValue
            /// 保存到本地
            UserDefaults.standard.set(newValue.rawValue, forKey: FontSizeKey)
            NotificationCenter.default.post(name: NSNotification.Name.init(rawValue: FontSizeChangeNotification), object: nil)
        }
    }
    
    /// 切换字体类型
    public static func switchFontSize() {
        self.fontSize = currentFontSize == .normal ? .large : .normal
    }
}
