//
//  AAFontSize.swift
//  AAFontSize
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation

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

