//
//  Theme.swift
//  MyApp
//
//  Created by Nyeisha Page on 11/24/26.
//

import SwiftUI

extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

enum Theme {
    static let background = Color(hex: 0xFBF8FD) //background baby pink
    static let accent = Color(hex: 0x533794)
    static let tabTrack = Color(hex: 0xFAC7E1)
    static let text = Color(hex: 0x533794)
    
    static let tileSize: CGFloat = 124
    static let imageRadius: CGFloat = 12
    static let imageBorderWidth: CGFloat = 1.5
    static let screenPadding: CGFloat = 16
    static let tileSpacing: CGFloat = 12
    static let smallTracking: CGFloat = 1
    static let sectionTan = Color(hex: 0xE9B97A)
}
