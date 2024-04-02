//
//  UILabel+FontSize.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import UIKit

public extension UILabel {
    struct key {
        static  var font = "font"
    }
    var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self, &key.font) as? MixFont
        }
        set {
            font = newValue?.unfold()
            objc_setAssociatedObject(self, &key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            addObserver { [weak self] _ in
                if let fontSize = self?.fontSize {
                    self?.font = fontSize.unfold()
                }
            }
        }
    }
    
    @objc func updateFontSize() {
        if let fontSize = fontSize {
            self.font = fontSize.unfold()
        }
    }
}

extension XPFontSizeWrapper where Base : UILabel {
     public var fontSize: MixFont? {
        get {
            objc_getAssociatedObject(self.base, &Base.key.font) as? MixFont
        }
        set {
            base.font = newValue?.unfold()
            objc_setAssociatedObject(self.base, &Base.key.font, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    
            base.addObserver {  [weak base = self.base] _ in
                if let fontSize = base?.fontSize {
                    base?.font = fontSize.unfold()
                }
//                self.updateFontSize()
            }
        }
    }
        
    func updateFontSize() {
        if let fontSize = self.base.fontSize {
            self.base.font = fontSize.unfold()
        }
    }
    
    public var font: UIBindingObserver<Base, MixFont> {
        return UIBindingObserver.init(UIElement: base) { label, mixfont in
            label.font = mixfont.unfold()
        }
    }
}

public final class UIBindingObserver<UIElementType, Value>: NSObject where UIElementType: AnyObject {
    public typealias E = Value

    weak var UIElement: UIElementType?

    let binding: (UIElementType, Value) -> Void

    /// Initializes `ViewBindingObserver` using
    public init(UIElement: UIElementType, binding: @escaping (UIElementType, Value) -> Void) {
        self.UIElement = UIElement
        self.binding = binding
    }
    
    deinit {
        print("\(self) deinit")
    }
    
    public func onNext(_ event: Value) {
        self.addObserver { [weak self] _ in
            
            guard let self = self, let element = self.UIElement else { return }
            
            self.binding(element, event)
        }
    }
}


