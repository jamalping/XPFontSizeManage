import UIKit

public class XPBoldFont: MixFont {
    public convenience init() {
        self.init(normal: UIFont.boldSystemFont(ofSize: 13), other: UIFont.boldSystemFont(ofSize: 16))
    }
}

/// 便捷构造：在原字体基础上按差值放大
public class XPFont: MixFont {
    public convenience init(normal: UIFont = UIFont.systemFont(ofSize: 13), _ delta: CGFloat = 3) {
        let other = UIFont(name: normal.fontName, size: normal.pointSize + delta) ?? normal
        self.init(normal: normal, other: other)
    }
}
