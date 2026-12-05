//
//  ColorExtensionView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 01/12/26.
//

import SwiftUI

extension Color {
/// Creates a color from #RGB, #RGBA, #RRGGBB, or #RRGGBBAA in sRGB.
    init?(hex: String){
        var digits = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if digits.hasPrefix("#"){ digits.removeFirst() }
        if digits.count == 3 || digits.count == 4 {
            digits = digits.map { _ in "($0)($0)" }.joined()
        }
        guard digits.count == 6 || digits.count == 8,
              digits.allSatisfy(\.isHexDigit),
              let value = UInt64(digits, radix: 16) else { return nil }
        
        // #RRGGBB gets full opacity; #RRGGBBAA keeps its alpha byte.
        let rgba = digits.count == 8 ? value : value << 8 | 0xFF
        self.init(.sRGB,
                  red: Double((rgba >> 24) & 0xFF) / 255,
                  green: Double((rgba >> 16 & 0xFF)) / 255,
                  blue: Double((rgba >> 8 & 0xFF)) / 255,
                  opacity: Double((rgba & 0xFF)) / 255
        )
    }
}


