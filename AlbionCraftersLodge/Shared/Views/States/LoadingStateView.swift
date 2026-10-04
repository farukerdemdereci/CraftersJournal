//
//  LoadingStateView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 22.09.2026.
//

import SwiftUI
import SDWebImageSwiftUI

struct LoadingStateView: View {
    let text: String

    var body: some View {
        VStack(spacing: 12) {
            AnimatedImage(name: "mammoth_loading.gif")
                .resizable()
                .scaledToFit()
                .frame(width: 80)

            Text(text)
                .font(
                    .system(size: 15, design: .serif)
                )
                .foregroundStyle(AppColors.secondaryTextColor)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .center
        )
    }
}
