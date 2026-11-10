//
//  CraftCategorySectionView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 28.09.2026.
//

import Foundation
import SwiftUI

struct OpportunityCategorySectionView: View {

    let categories: [String]
    let selectedCategories: Set<String>
    let onSelect: (String) -> Void
    let onClear: () -> Void

    var body: some View {
        ScrollView {
            VStack(
                alignment: .center,
                spacing: 2
            ) {

                Button {
                    onClear()
                } label: {
                    ZStack {

                        RoundedRectangle(cornerRadius: 7)
                            .stroke(
                                selectedCategories.isEmpty
                                ? Color.white.opacity(0.90)
                                : AppColors.textColor,
                                lineWidth: 1.7
                            )
                            .frame(
                                width: 37,
                                height: 37
                            )
                            .shadow(
                                color:
                                    selectedCategories.isEmpty
                                    ? Color.white.opacity(0.70)
                                    : Color.clear,
                                radius: 2
                            )

                        Image(systemName: "square.grid.2x2")
                            .font(
                                .system(size: 24)
                            )
                            .foregroundStyle(
                                AppColors.textColor
                            )
                    }
                    .frame(
                        width: 44,
                        height: 44
                    )
                    .scaleEffect(
                        selectedCategories.isEmpty
                        ? 0.94
                        : 1
                    )
                    .animation(
                        .easeInOut(duration: 0.15),
                        value: selectedCategories.isEmpty
                    )
                }
                .buttonStyle(.plain)


                ForEach(
                    categories,
                    id: \.self
                ) { category in

                    Button {
                        onSelect(category)
                    } label: {
                        ZStack {

                            if selectedCategories.contains(category) {
                                selectionGlow
                            }

                            Image(
                                OpportunityCategoryImageResolver
                                    .imageName(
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
                        .scaleEffect(
                            selectedCategories.contains(category)
                            ? 0.94
                            : 1
                        )
                        .animation(
                            .easeInOut(duration: 0.15),
                            value:
                                selectedCategories.contains(category)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(width: 44)
        .scrollClipDisabled()
        .scrollIndicators(.hidden)
    }


    // MARK: - Selection

    private var selectionGlow: some View {
        Rectangle()
            .fill(
                Color.white.opacity(0.80)
            )
            .frame(
                width: 40,
                height: 40
            )
            .blur(radius: 2)
    }
}


#Preview {
    OpportunityCategorySectionView(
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
