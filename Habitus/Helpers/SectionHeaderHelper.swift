//
//  SectionHeaderView.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 30/11/26.
//

import SwiftUI

struct SectionHeaderView: View {
    var text: String
    var alignment: Alignment
    var body: some View {
        Text(text)
            .font(.headline)
            .bold()
            .frame(maxWidth: .infinity, alignment: alignment)
            .padding(.horizontal)
    }
}


