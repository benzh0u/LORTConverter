//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Ben Zhou on 11/15/25.
//

import SwiftUI

struct IconGrid: View  {
    @Binding var currency: Currency

    var body: some View {
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem()]) {
            ForEach(Currency.allCases) { currency in //loop can be named anything. BUT if it's named _ we are simply saying we don't need the value and the number can keep running
                if self.currency == currency {
                    CurrencyIcon(currencyImage:
                                    currency.image, currencyName:
                                    currency.name)
                    .shadow(color: .black, radius: 10)
                    .overlay {
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(lineWidth: 3)
                            .opacity(0.5)
                    }
                } else {
                    CurrencyIcon(currencyImage:
                                    currency.image, currencyName:
                                    currency.name)
                    .onTapGesture {
                        self.currency = currency
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var currency: Currency = .silverPiece
    
    IconGrid(currency: $currency)
}

