//
//  PaywallViewModel.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import Foundation
internal import Combine

@MainActor
final class PaywallViewModel: ObservableObject {

    @Published var state: PaywallViewState
    private let purchaseService: PurschaseServiceProtocol

    init(purchaseService: PurschaseServiceProtocol, state: PaywallViewState) {
        self.purchaseService = purchaseService
        self.state = state
    }

    func selectPlan(_ plan: SubscriptionPlan){}

    func purchase(){}

    func restorePurchases(){}

    func openTerms(){}

    func openPrivacy(){}
}
