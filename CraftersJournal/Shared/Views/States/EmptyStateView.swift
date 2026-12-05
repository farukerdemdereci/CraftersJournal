//
//  EmptyStateView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 2.10.2026.
//

import Foundation
import SwiftUI

struct EmptyStateView: View {

    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: systemImage)
                .font(
                    .system(size: 30)
                )
                .foregroundStyle(AppColors.secondaryTextColor)

            Text(title)
                .font(
                    .system(
                        size: 20,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(AppColors.textColor)

            Text(message)
                .font(
                    .system(size: 13, design: .serif)
                )
                .multilineTextAlignment(.center)
                .foregroundStyle(AppColors.secondaryTextColor)
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .center
        )
    }
}
