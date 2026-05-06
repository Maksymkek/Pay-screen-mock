//
//  SubscriptionPlanCard.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import SwiftUI

struct SubscriptionPlanCard: View {
    
    var plan: SubscriptionPlan
    var isSelected: Bool
    
    var body: some View {
        
        HStack(spacing: 8) {
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.blue)
                    .font(.system(size: 20, weight: .semibold))
            }
            else {
                Image(systemName: "circle")
                    .foregroundColor(.lightGray)
                    .bold()
                    .font(.system(size: 20))
            }
            VStack(alignment: .leading, spacing: 2) {
                HStack (spacing: 8){
                    Text(plan.type.title)
                        .font(.system(size: 17, weight: .semibold))
                    if plan.isBestValue {
                        Text("BEST VALUE")
                            .font(.system(size: 10,weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8).padding(.vertical, 2)
                            .background(.green)
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
                Text(plan.subTitle)
                    .font(.system(size: 13))
                    .foregroundStyle(.appGray)
            }
            Spacer()
            Text("\(plan.price.currencyCode)\(plan.price.amount.description)")
                .font(.system(size: 17, weight: .semibold))
        }
        .padding(.all, 12).background(.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.blue, lineWidth: 2).opacity(isSelected ? 1 : 0)
        )
    }
}

#Preview {
    SubscriptionPlanCard(
        plan: SubscriptionPlan(
            id: UUID(),
            type: .yearly,
            billingPeriod: .year,
            price: .init(amount: 129.99, currencyCode: "$"),
            trialPeriod: nil,
            isBestValue: true
        ),
        isSelected: true
    ).frame(width: .infinity, height: .infinity).padding().background(
        Color.gray.opacity(0.5)
    )
}
