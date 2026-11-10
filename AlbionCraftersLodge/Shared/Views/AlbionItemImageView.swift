//
//  AlbionItemImageView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 12.09.2026.
//

import Foundation
import SwiftUI


struct AlbionItemImageView: View {

    let uniqueName: String
    let size: CGFloat


    @State
    private var retryCount =
        0


    var body: some View {

        AsyncImage(
            url:
                imageURL
        ) { phase in

            switch phase {

            case .success(
                let image
            ):

                image
                    .resizable()
                    .scaledToFit()


            case .failure:

                if retryCount <
                    2 {

                    ProgressView()
                        .task {

                            try? await Task.sleep(
                                for:
                                    .seconds(
                                        2
                                    )
                            )


                            guard
                                !Task.isCancelled
                            else {

                                return
                            }


                            retryCount +=
                                1
                        }

                } else {

                    Image(
                        systemName:
                            "questionmark.square"
                    )
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(
                        AppColors.secondaryTextColor
                    )
                    .padding(
                        size *
                        0.2
                    )
                }


            default:

                ProgressView()
            }
        }
        .frame(
            width:
                size,

            height:
                size
        )
    }


    // MARK: - Image URL

    private var imageURL:
        URL? {

        var components =
            URLComponents(
                string:
                    "https://render.albiononline.com/v1/item/\(uniqueName).png"
            )


        // Retry sırasında URL değişsin ki
        // AsyncImage gerçekten tekrar request atsın.

        if retryCount >
            0 {

            components?
                .queryItems = [
                    URLQueryItem(
                        name:
                            "retry",

                        value:
                            String(
                                retryCount
                            )
                    )
                ]
        }


        return components?
            .url
    }
}
