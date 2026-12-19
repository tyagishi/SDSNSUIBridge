//
//  NSUICodableColor.swift
//  SDSNSUIBridge
//
//  Created by Tomoaki Yagishita on 2026/12/19.
//

import Foundation

public struct NSUICodableColor: Codable, Sendable {
    public let nsuiColor: NSUIColor
    
    enum CodingKeys: String, CodingKey {
        case red, green, blue
        case opacity
    }
    
    public init(_ color: NSUIColor) {
        self.nsuiColor = color
    }
    
    public func encode(to encoder: any Encoder) throws {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var opacity: CGFloat = 0
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        nsuiColor.getRed(&red, green: &green, blue: &blue, alpha: &opacity)
        try container.encode(red, forKey: .red)
        try container.encode(green, forKey: .green)
        try container.encode(blue, forKey: .blue)
        try container.encode(opacity, forKey: .opacity)
    }
    
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let red = try container.decode(Double.self, forKey: .red)
        let green = try container.decode(Double.self, forKey: .green)
        let blue = try container.decode(Double.self, forKey: .blue)
        let opacity = try container.decode(Double.self, forKey: .opacity)
        self.nsuiColor = NSUIColor(red, green, blue, opacity)
    }
}
