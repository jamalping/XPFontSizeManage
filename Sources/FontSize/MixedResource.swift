import UIKit

public class MixedResource<T> {
    public let normalResource: T
    public let otherResource: T

    public init(normal: T, other: T) {
        normalResource = normal
        otherResource = other
    }

    public func unfold() -> T {
        switch XPThemeSizeManager.shared.currentSnapshot.contentSize {
        case .normal: return normalResource
        case .large: return otherResource
        }
    }
}

public class MixColor: MixedResource<UIColor> {
    public override init(normal: UIColor, other: UIColor) {
        super.init(normal: normal, other: other)
    }
}

public class MixFont: MixedResource<UIFont> {
    public override init(normal: UIFont, other: UIFont) {
        super.init(normal: normal, other: other)
    }
}

public class MixImageEdgeInset: MixedResource<UIEdgeInsets> {
    public override init(normal: UIEdgeInsets, other: UIEdgeInsets) {
        super.init(normal: normal, other: other)
    }
}
