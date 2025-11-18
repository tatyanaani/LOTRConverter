//
//  Currency.swift
//  LOTRConverter
//
//  Created by Tatyana on 24/08/2025.
//
import SwiftUI

enum Currency: String , CaseIterable, Identifiable {
        
    case copperPenny
    case silverPenny
    case silverPiece
    case goldPenny
    case goldPiece
    
    var id: Currency { self }
    
    var rate: Double {
        switch self {
        case .copperPenny: 6400
        case .silverPenny: 64
        case .silverPiece: 16
        case .goldPenny: 4
        case .goldPiece: 1
        }
    }
    
    var image: ImageResource {
        switch self {
        case . copperPenny:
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
    
    func convert(_ amountString: String, to currency: Currency) -> String {
        guard let doubleAmount = Double(amountString) else {
            return " "
        }
        
        let convertedAmount = (doubleAmount / self.rate) * currency.rate
        
        return String(format: "%.2f", convertedAmount)
    }
}
