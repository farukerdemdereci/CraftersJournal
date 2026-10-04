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
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(
                    .system(size: 32)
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

            Button {
                onRetry()
            } label: {
                Text("Try Again")
                    .font(
                        .system(
                            size: 16,
                            weight: .semibold,
                            design: .serif
                        )
                    )
                    .foregroundStyle(AppColors.parchmentColor)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 11)
                    .background {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(AppColors.selectedBrown)
                    }
            }
            .buttonStyle(.plain)
        }
        .multilineTextAlignment(.center)
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .center
        )
    }
}
