//
//  MixedResource.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import UIKit

public class MixedResource<T> {
    public let normalResource: T
    public let otherResource: T
    public init(normal: T, other: T) {
        normalResource = normal
        otherResource = other
    }

    public func unfold() -> T {
        switch AAFontSizeManager.fontSize {
        case .normal: return normalResource
        case .large:  return otherResource
        }
    }
}

/// 暂时没用
//public class MixColor: MixedResource<UIColor> {
//    public override init(normal: UIColor, other: UIColor) {
//        super.init(normal: normal, other: other)
//    }
//}

public class MixFont: MixedResource<UIFont> {
    public override init(normal: UIFont, other: UIFont) {
        super.init(normal: normal, other: other)
    }
}

//public class MixFontType: MixedResource<FontType> {
//    public override init(normal: FontType, other: FontType) {
//        super.init(normal: normal, other: other)
//    }
//}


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
