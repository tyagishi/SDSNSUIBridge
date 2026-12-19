//
//  NSUIColor+Extension.swift
//
//  Created by : Tomoaki Yagishita on 2022/10/15
//  © 2022  SmallDeskSoftware
//

import Foundation

#if os(macOS)
import AppKit
#elseif os(iOS)
import UIKit
#endif

extension NSUIColor {
#if os(macOS)
    public convenience init(_ red: Double,_ green: Double,_ blue: Double,_ alpha: Double = 1.0) {
        self.init(srgbRed: red, green: green, blue: blue, alpha: alpha)
    }
#elseif os(iOS)
    public convenience init(_ red: Double,_ green: Double,_ blue: Double,_ alpha: Double = 1.0) {
        self.init(cgColor: CGColor(red: red, green: green, blue: blue, alpha: alpha))
    }
#endif

    public static var labelElementColor: NSUIColor {
#if os(macOS)
        return NSColor.labelColor
#elseif os(iOS)
        return UIColor.label
#endif
    }

#if os(iOS)
    public static var textColor: NSUIColor {
        return UIColor.label
    }
#endif
}
