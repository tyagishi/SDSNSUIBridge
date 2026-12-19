//
//  NSUICodableFont.swift
//  SDSNSUIBridge
//
//  Created by Tomoaki Yagishita on 2026/12/19.
//

import Foundation

public struct NSUICodableFont: Codable, Sendable {
    let name: String
    let size: CGFloat
    
    public init(_ font: NSUIFont) {
        self.name = font.fontName
        self.size = font.pointSize
    }
    
    public var nsuiFont: NSUIFont {
        NSUIFont(name: name, size: size) ?? .systemFont(ofSize: size)
    }
}
