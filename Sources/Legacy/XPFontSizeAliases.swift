import UIKit

@available(*, deprecated, renamed: "XPContentSize")
public typealias FontSize = XPContentSize

public class MixFontType: MixedResource<FontSize> {
    public override init(normal: FontSize, other: FontSize) {
        super.init(normal: normal, other: other)
    }
}
