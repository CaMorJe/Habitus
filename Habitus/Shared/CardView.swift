//
//  CardView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 04/12/26.
//

import SwiftUI

struct CardView: View {
    let cardName: String
    let cardIconColor: String
    let cardIconName: String
    
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text(cardName)
                    .font(.title.bold())
                    .padding(.horizontal, 2)
                
                Spacer()
                
                IconView(cardIconName: cardIconName, cardDiameter: 24, padding: 18, shape: .init(.circle), cardIconColorHex: cardIconColor)
            }
            
            Divider()

            Text("95/100")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Button("Marcar como feito") {
                
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .backgroundStyle(.ultraThinMaterial)
        .overlay {
            RoundedRectangle(cornerRadius: Constants.radius)
                .strokeBorder(.secondary, lineWidth: 1)
        }
        .padding()
    }
}

#Preview {
    CardView(cardName: "Meditation", cardIconColor: "00CCAC", cardIconName: Constants.exerciseIconString)
}
