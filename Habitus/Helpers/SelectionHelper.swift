//
//  SelectionHelper.swift
//  Habitus
//
//  Created by Cauan de Jesus Nascimento de Morais on 29/11/26.
//

import SwiftUI

/// Returns the border or background color based on selection state.
func cardBackgroundColor(
    isSelected: Bool,
    selectedColor: Color = .green,
    unselectedColor: Color = .white
) -> Color {
    isSelected ? selectedColor : unselectedColor
}

/// Returns the selection color for any `Equatable` item given the currently selected item.
func cardBackgroundColor<T: Equatable>(
    for item: T,
    selectedItem: T?,
    selectedColor: Color = .green,
    unselectedColor: Color = .white
) -> Color {
    cardBackgroundColor(
        isSelected: item == selectedItem,
        selectedColor: selectedColor,
        unselectedColor: unselectedColor
    )
}

/// Returns the selection color for any `Identifiable` item given the currently selected ID.
func cardBackgroundColor<T: Identifiable>(
    for item: T,
    selectedId: T.ID?,
    selectedColor: Color = .green,
    unselectedColor: Color = .white
) -> Color {
    cardBackgroundColor(
        isSelected: item.id == selectedId,
        selectedColor: selectedColor,
        unselectedColor: unselectedColor
    )
}
