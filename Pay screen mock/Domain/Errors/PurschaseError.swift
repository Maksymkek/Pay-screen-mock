//
//  PurschaseError.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//
import Foundation

enum PurchaseError: LocalizedError {
    
    case failed
    case noInternet

    var errorDescription: String? {
        switch self {
        case .failed:
            return "Purchase failed"

        case .noInternet:
            return "No internet connection"
        }
    }
}
