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

    var body: some View {
        AsyncImage(
            url: URL(string: "https://render.albiononline.com/v1/item/\(uniqueName).png")
        ) { image in
            image
                .resizable()
                .scaledToFit()

        } placeholder: {
            ProgressView()
        }
        .frame(width: size, height: size)
    }
}
