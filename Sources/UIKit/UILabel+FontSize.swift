import UIKit

public extension UILabel {
    struct Key {
        static var font: Void?
    }

    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &Key.font) as? MixFont
        }
        set {
            if newValue == nil {
                objc_setAssociatedObject(self, &Key.font, nil, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                removeFontSizeCallbackObserver()
                return
            }
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &Key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)

            addObserver { [weak self] in
                if let fontSize = self?.fontSize {
                    self?.font = fontSize.unfold()
                }
            }
        }
    }

    @objc func updateFontSize() {
        if let fontSize = fontSize {
            font = fontSize.unfold()
        }
    }
}

extension XPFontSizeWrapper where Base: UILabel {
    public var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(base, &Base.Key.font) as? MixFont
        }
        set {
            if newValue == nil {
                objc_setAssociatedObject(base, &Base.Key.font, nil, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                base.removeFontSizeCallbackObserver()
                return
            }
            base.font = newValue?.unfold()
            objc_setAssociatedObject(base, &Base.Key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)

            base.addObserver { [weak base] in
                if let fontSize = base?.fontSize {
                    base?.font = fontSize.unfold()
                }
            }
        }
    }

    public var font: UIBindingObserver<Base, MixFont> {
        UIBindingObserver(UIElement: base) { label, mixfont in
            label.font = mixfont.unfold()
        }
    }
}

public final class UIBindingObserver<UIElementType, Value>: NSObject where UIElementType: AnyObject {
    public typealias E = Value

    weak var UIElement: UIElementType?

    let binding: (UIElementType, Value) -> Void

    public init(UIElement: UIElementType, binding: @escaping (UIElementType, Value) -> Void) {
        self.UIElement = UIElement
        self.binding = binding
    }

    public func onNext(_ event: Value) {
        addObserver { [weak self] in
            guard let self = self, let element = self.UIElement else { return }
            self.binding(element, event)
        }
    }
}
