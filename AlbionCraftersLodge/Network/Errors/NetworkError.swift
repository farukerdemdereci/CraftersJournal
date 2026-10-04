//
//  NetworkError.swift
//  AlbionCraftersLodge
//
//  Created by Faruk on 15.09.2026.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case rateLimited
    case serverError
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Geçersiz URL."
            
        case .invalidResponse:
            return "Sunucudan geçersiz yanıt alındı."
            
        case .rateLimited:
            return "Çok fazla istek gönderildi. Biraz sonra tekrar deneyin."
            
        case .serverError:
            return "Sunucu hatası oluştu."
            
        case .unknown:
            return "Bir hata oluştu."
        }
    }
}
