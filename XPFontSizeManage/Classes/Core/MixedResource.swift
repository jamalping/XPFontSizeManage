//
//  MixedResource.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import UIKit

public class MixedResource<T> {
    public let normalResource: T
    public let nightResource: T
    public init(normal: T, night: T) {
        normalResource = normal
        nightResource = night
    }

    public func unfold() -> T {
        switch XPFontSizeManege.fontSize {
        case .normal: return normalResource
        case .large:  return nightResource
        }
    }
}

public class MixColor: MixedResource<UIColor> {
    public override init(normal: UIColor, night: UIColor) {
        super.init(normal: normal, night: night)
    }
}

public class MixFont: MixedResource<UIFont> {
    public override init(normal: UIFont, night: UIFont) {
        super.init(normal: normal, night: night)
    }
}


