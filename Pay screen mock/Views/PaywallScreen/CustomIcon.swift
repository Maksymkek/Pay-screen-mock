//
//  SimpleIcon.swift
//  Pay screen mock
//
//  Created by Максим Грищенков on 06.05.2026.
//
import SwiftUI

struct CustomIcon : View{
    var imageName: String
    var body: some View{
        Image(imageName)
            .renderingMode(.template)
            .foregroundStyle(.blue)
            .frame(width: 32,height: 32)
            .background(Color("custom_icon_background")).clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview{
    CustomIcon(imageName: "done_image")
}
