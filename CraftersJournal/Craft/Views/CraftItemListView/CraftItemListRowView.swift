//
//  CraftItemRowView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.09.2026.
//

import Foundation
import SwiftUI

struct CraftItemRowView: View {

    let variant: ItemVariant

    @AppStorage("selectedItemLanguage")
    private var selectedItemLanguage =
        ItemLanguage.english.rawValue

    var body: some View {
        HStack(spacing: 8) {

            AlbionItemImageView(
                uniqueName: variant.uniqueName,
                size: 84
            )

            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(localizedDisplayName)
                    .font(
                        .system(
                            size: 18,
                            weight: .bold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(
                        AppColors.textColor
                    )
                    .lineLimit(1)

                Text(
                    variant.category
                        .replacingOccurrences(
                            of: "_",
                            with: " "
                        )
                        .capitalized
                )
                .font(
                    .system(
                        size: 16,
                        weight: .regular,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )
            }

            Spacer()

            Image(
                systemName: "chevron.right"
            )
            .font(
                .system(
                    size: 16,
                    weight: .semibold
                )
            )
            .foregroundStyle(
                AppColors.textColor.opacity(0.80)
            )
        }
        .padding(.trailing, 24)
        .padding(.leading, 20)
        .padding(.top, 4)
    }


    private var localizedDisplayName: String {

        ItemLocalizationService
            .shared
            .displayName(
                uniqueName:
                    variant.uniqueName,
                languageCode:
                    selectedItemLanguage,
                fallback:
                    variant.displayName
            )
    }
}


#if DEBUG

#Preview {
    CraftItemRowView(
        variant: .preview
    )
}

#endif
