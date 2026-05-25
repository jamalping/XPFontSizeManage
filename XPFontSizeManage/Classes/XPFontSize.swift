//
//  XPFontSize.swift
//  XPFontSizeManage
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation
import UIKit

public struct XPFontSizeWrapper<Base> {
    public let base: Base
    public init(base: Base) {
        self.base = base
    }
}

public protocol XPFontSizeCompatiable {}

extension XPFontSizeCompatiable {
    public var xp: XPFontSizeWrapper<Self> {
        get { XPFontSizeWrapper(base: self) }
        set {}
    }
    
    public static var xp: XPFontSizeWrapper<Self>.Type {
        get { XPFontSizeWrapper<Self>.self }
        set {}
    }
}

extension UILabel: XPFontSizeCompatiable{}
extension UITextView: XPFontSizeCompatiable{}
extension UITextField: XPFontSizeCompatiable{}

// 便捷构造：在原字体基础上按差值放大
public class XPFont: MixFont {
    public convenience init(normal: UIFont = UIFont.systemFont(ofSize: 13), _ delta: CGFloat = 3) {
        let other = UIFont(name: normal.fontName, size: normal.pointSize + delta) ?? normal
        self.init(normal: normal, other: other)
    }
}
