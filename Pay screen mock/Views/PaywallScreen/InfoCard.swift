//
//  InfoCard.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//

import SwiftUI

struct InfoCard : View {
    var title: String
    var description: String
    var imageName: String
    
    var body: some View{
        HStack(alignment: .top, spacing: 12){
            CustomIcon(imageName: imageName)
            VStack(alignment: .leading, spacing: 0){
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                Text(description)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundStyle(.secondary)
            }
        }
        
    }
}
