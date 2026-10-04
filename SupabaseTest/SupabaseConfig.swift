//
//  SupabaseConfig.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 4.10.2026.
//

import Foundation
import Supabase

enum SupabaseConfig {

    static let client = SupabaseClient(
        supabaseURL: URL(
            string: "https://ifrqnpxtnsesovuxotmb.supabase.co"
        )!,
        supabaseKey: "sb_publishable_BVA-qgtQvRhlI00AhQpyLg_IPrMJ5kS"
    )
}
