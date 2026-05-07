//
//  SubscriptionPlan.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//
import Foundation

struct SubscriptionPlan: Identifiable, Equatable {
    
    let id: UUID
    let type: PlanType
    let billingPeriod: BillingPeriod
    let price: SubscriptionPrice
    let trialPeriod: TrialPeriod?
    let isBestValue: Bool
    
    struct TrialPeriod: Equatable {

        let value: Int
        let unit: TrialUnit
        
        enum TrialUnit: String {
            case day
            case week
            case month
        }
    }
    
    struct SubscriptionPrice : Equatable {
        
        let amount : Decimal
        let currencyCode : String
    }
    
    enum PlanType: String {
        
        case monthly
        case yearly

        var title: String {
            switch self {
            case .monthly:
                return "Monthly"
            case .yearly:
                return "Yearly"
            }
        }

        var periodTitle: String {
            switch self {
            case .monthly:
                return "/month"
            case .yearly:
                return "/year"
            }
        }
    }
    
    enum BillingPeriod: String {
        
        case month
        case year
    }
}

extension SubscriptionPlan {
    
    var subTitle : String {
        if let trialPeriod {
            return "\(trialPeriod.value)-\(trialPeriod.unit.rawValue)\(trialPeriod.value > 1 ? "s" : "") free trial, then billed \(type.title.lowercased())"
        }
        switch type{
          case .monthly:
                return "Billed monthly"
           case .yearly:
            return "$\((price.amount/12).rounded()) / month | Save 30%"
        }
    }
}
