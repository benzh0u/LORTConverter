//
//  ExchangeRate.swift
//  LOTRConverter
//
//  Created by Ben Zhou on 11/15/25.
//

import SwiftUI

struct ExchangeRate: View  {
    let leftImage: ImageResource
    let rightImage: ImageResource
    let text: String
    
    var body: some View {
        HStack { //x4
            //Left currency image
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(height:33)
            //Exchange text
            Text(text)
            //Right currency image
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(height:33)
        }
    }
}

#Preview {
    ExchangeRate(leftImage: .silverpiece, rightImage: .silverpenny, text: "1 Silver Piece = 4 Silver Pennies")
}

