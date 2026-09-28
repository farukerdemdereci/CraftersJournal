//
//  CraftCategorySectionView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct CraftCategorySectionView: View {

    let categories: [String]
    let selectedCategories: Set<String>
    let onSelect: (String) -> Void
    let onClear: () -> Void

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .center, spacing: 2) {

                Button {
                    onClear()
                } label: {
                    ZStack {

                        RoundedRectangle(cornerRadius: 7)
                            .stroke(
                                selectedCategories.isEmpty
                                ? Color.yellow.opacity(0.90)
                                : AppColors.textColor,
                                lineWidth: 1.7
                            )
                            .frame(
                                width: 37,
                                height: 37
                            )
                            .shadow(
                                color: selectedCategories.isEmpty
                                ? Color.yellow.opacity(0.80)
                                : Color.clear,
                                radius: 4
                            )
                            .shadow(
                                color: selectedCategories.isEmpty
                                ? Color.yellow.opacity(0.45)
                                : Color.clear,
                                radius: 8
                            )

                        Image(systemName: "square.grid.2x2")
                            .font(.system(size: 24))
                            .foregroundStyle(AppColors.textColor)
                    }
                    .frame(
                        width: 44,
                        height: 44
                    )
                }
                .buttonStyle(PressableButtonStyle())


                ForEach(categories, id: \.self) { category in

                    Button {
                        onSelect(category)
                    } label: {
                        ZStack {

                            if selectedCategories.contains(category) {
                                selectionGlow
                            }

                            Image(
                                CategoryImageResolver.imageName(
                                    for: category
                                )
                            )
                            .resizable()
                            .frame(
                                width: 44,
                                height: 44
                            )
                        }
                        .frame(
                            width: 44,
                            height: 44
                        )
                    }
                    .buttonStyle(PressableButtonStyle())
                }
            }
            .animation(
                .easeInOut(duration: 0.15),
                value: selectedCategories
            )
        }
        .frame(width: 44)
        .scrollClipDisabled()
        .scrollIndicators(.hidden)
    }

    private var selectionGlow: some View {
        Rectangle()
            .fill(
                Color.yellow.opacity(0.70)
            )
            .frame(
                width: 40,
                height: 40
            )
            .blur(radius: 4)
    }
}

#Preview {
    CraftCategorySectionView(
        categories: AllowedCategories.values.sorted(),
        selectedCategories: [
            "sword",
            "holystaff"
        ],
        onSelect: { _ in },
        onClear: { }
    )
    .padding()
}
