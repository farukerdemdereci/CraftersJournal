//
//  SupabaseTestView.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.10.2026.
//

import Supabase
import SwiftUI

struct SupabaseTestView: View {

    @State private var prices: [SupabaseMarketPrice] = []
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 12) {

            if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)

            } else if prices.isEmpty {
                ProgressView()

            } else {
                ForEach(prices, id: \.itemID) { price in
                    VStack {
                        Text(price.itemID)
                            .bold()

                        Text(price.city)

                        Text("Quality: \(price.quality)")
                        Text("Sell: \(price.sellPriceMin)")
                        Text("Sell Tarihi: \(price.sellPriceMinDate)")
                        Text("Buy: \(price.buyPriceMax)")
                        Text("Sell Tarihi: \(price.buyPriceMaxDate)")
                        
                    }
                }
            }
        }
        .task {
            await loadPrices()
        }
    }

    private func loadPrices() async {
        do {
            prices = try await SupabaseConfig.client
                .from("market_price_current")
                .select()
                .execute()
                .value

            print("SUPABASE PRICES:", prices)

        } catch {
            errorMessage = error.localizedDescription
            print("SUPABASE ERROR:", error)
        }
    }
}

#Preview {
    SupabaseTestView()
}
