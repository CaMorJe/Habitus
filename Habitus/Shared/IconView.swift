//
//  IconView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 04/12/26.
//

import SwiftUI

struct IconView: View {
    var cardIconName: String
    var cardDiameter: CGFloat
    var padding: CGFloat
    var shape: AnyShape
    var cardIconColorHex: String

    var body: some View {
        Image(systemName: cardIconName)
            .resizable()
            .scaledToFit()
            .frame(width: cardDiameter, height: cardDiameter)
            .foregroundStyle(Color(hex: cardIconColorHex) ?? Color.secondary)
            .padding(padding)
            .background(.ultraThinMaterial, in: shape)
    }
}

#Preview {
    IconView(cardIconName:"figure.mind.and.body", cardDiameter: 80, padding: 24, shape: .init(.rect), cardIconColorHex: "0000FF")
}
