//
//  Currency.swift
//  LOTRConverter
//
//  Created by Ben Zhou on 11/18/25.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    
    case etherum = 800
    case copperPenny = 6400
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1
    
    var id: Currency { self }
    
    //the var below are computed values that differ depending on which case is true for Currency for this instance
    
    var image: ImageResource {
        switch self {
        case .etherum:
                .etherumCrypto
        case .copperPenny:
                .copperpenny
        case .silverPenny:
                .silverpenny
        case .silverPiece:
                .silverpiece
        case .goldPenny:
                .goldpenny
        case .goldPiece:
                .goldpiece
        }
    }
    
    var name: String {
        switch self {
        case .etherum:
            "Etherum"
        case .copperPenny:
            "Copper Penny"
        case .silverPenny:
            "Silver Penny"
        case .silverPiece:
            "Silver Piece"
        case .goldPenny:
            "Gold Penny"
        case .goldPiece:
            "Gold Piece"
        }
    }
    
    //for func convert(_ amountString: String, currency: Currency)
    //apple lets us put in two names for our parameter. "_" is used when we call the function, so we can leave it empty
    //amountString, after "_", is used to specify the name
    //this way, it reads more intuitively in ContentView
    
    func convert(_ amountString: String, to currency: Currency) -> String {
        guard let doubleAmount = Double(amountString) else {
            return ""
        }
        
        let convertedAmount = (doubleAmount / self.rawValue) * currency.rawValue
        
        return String(format: "%.2f", convertedAmount)
    }
}
