//
//  ErrorStateView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 21.09.2026.
//

import Foundation
import SwiftUI

struct ErrorStateView: View {

    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 10) {
            Spacer()

            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 30))
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )

            Text(title)
                .font(
                    .system(
                        size: 20,
                        weight: .bold,
                        design: .serif
                    )
                )
                .foregroundStyle(
                    AppColors.textColor
                )

            Text(message)
                .font(
                    .system(
                        size: 13,
                        design: .serif
                    )
                )
                .multilineTextAlignment(.center)
                .foregroundStyle(
                    AppColors.secondaryTextColor
                )

            Spacer()
        }
        .padding()
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }
}
