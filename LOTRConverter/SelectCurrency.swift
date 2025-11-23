//
//  ExchangeRate.swift
//  LOTRConverter
//
//  Created by Ben Zhou on 11/15/25.
//

import SwiftUI

struct SelectCurrency: View  {
    @Environment(\.dismiss) var dismiss
    @Binding var topCurrency: Currency
    @Binding var bottomCurrency: Currency

    var body: some View {
        ZStack {
            //parchment background image
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            VStack {
                //text
                Text("Select the currency you are starting with:")
                    .fontWeight(.bold)
                    .padding(.bottom)
                IconGrid(currency: $topCurrency)
                
                //text
                Text("Select the currency you would like to convert to:")
                    .fontWeight(.bold)
                    .padding(.top)
                    .padding(.bottom)
                    
                IconGrid(currency: $bottomCurrency)
                
                HStack {
                    
                }
                
                //done button
                Button("Done"){
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    @Previewable @State var topCurrency: Currency =
        .silverPenny
    @Previewable @State var bottomCurrency: Currency =
        .goldPenny
    
    SelectCurrency(topCurrency: $topCurrency,
                   bottomCurrency: $bottomCurrency)
}

