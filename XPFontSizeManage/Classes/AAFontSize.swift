//
//  AAFontSize.swift
//  AAFontSize
//
//  Created by lixiaoping on 2022/9/14.
//

import Foundation

public class AAFont: MixFont {
    public convenience init() {
        self.init(normal: UIFont.systemFont(ofSize: 13), other: UIFont.systemFont(ofSize: 16))
    }
}

public class AABoldFont: MixFont {
    public convenience init() {
        self.init(normal: UIFont.boldSystemFont(ofSize: 13), other: UIFont.boldSystemFont(ofSize: 16))
    }
}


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
        get { XPFontSizeWrapper(base: Self).self }
        set {}
    }
}

