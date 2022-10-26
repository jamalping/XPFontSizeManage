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
