//
//  WantedPosterView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 26.09.2026.
//

import Foundation
import SwiftUI

struct WantedPosterView: View {

    let portraitImageName: String
    let nickname: String
    let silver: String

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height

            ZStack {
                // MARK: - Base Poster
                Image("wanted3")
                    .resizable()
                    .scaledToFit()

                // MARK: - Portrait
                Image(portraitImageName)
                    .resizable()
                    .scaledToFill()
                    .saturation(0.70)
                    .contrast(0.80)
                    .frame(
                        width: width * 0.77,
                        height: height * 0.37
                    )
                    .clipped()
                    .position(
                        x: width * 0.50,
                        y: height * 0.45
                    )

                // MARK: - Nickname
                Text(nickname)
                    .font(.system(
                        size: width * 0.09,
                        weight: .bold,
                        design: .serif
                    ))
                    .foregroundStyle(
                        Color(red: 0.20, green: 0.18, blue: 0.16)
                            .opacity(0.78)
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.55)
                    .frame(width: width * 0.75)
                    .position(
                        x: width * 0.50,
                        y: height * 0.79
                    )

                // MARK: - Silver Reward
                    Text(silver)
                        .font(.system(
                            size: width * 0.075,
                            weight: .semibold,
                            design: .serif
                        ))
                        .foregroundStyle(
                            Color(red: 0.20, green: 0.18, blue: 0.16)
                                .opacity(0.88)
                        )
                .position(
                    x: width * 0.50,
                    y: height * 0.885
                )
            }
        }
        .aspectRatio(2 / 3, contentMode: .fit)
    }
}

#Preview {
    WantedPosterView(
        portraitImageName: "sectumsempra",
        nickname: "SectumSempra",
        silver: "37.000.000.000"
    )
    .frame(width: 300)
}
