//
//  FontSize.swift
//  XPFontSizeManage
//
//  Created by jamalping on 2022/9/13.
//

import Foundation

protocol FontSize {
    var font: UIFont? { get set }
    var boldFont: UIFont? { get set}
}

public class SmallFontSize: FontSize {
    var font: UIFont?
    
    var boldFont: UIFont?
}
