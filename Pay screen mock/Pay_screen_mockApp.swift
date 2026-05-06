//
//  Pay_screen_mockApp.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import SwiftUI

@main
struct Pay_screen_mockApp: App {
    var purchaseService: PurchaseServiceProtocol = MockPurchaseService()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                PaywallScreen(
                    viewModel: PaywallViewModel(
                        purchaseService: purchaseService
                    )
                )
            }
        }
    }
}
