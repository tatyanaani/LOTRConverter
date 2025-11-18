//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Tatyana on 24/08/2025.
//

import SwiftUI

struct IconGrid: View {
    @Binding var selectedCurrency: Currency
    
    var body: some View {
        
                LazyVGrid(columns: [GridItem(),GridItem(),GridItem()]){
                    ForEach(Currency.allCases) { Currency in
                        if selectedCurrency == Currency {
                        CurrencyIcon(currencyImage: Currency.image, currencyName: Currency.name)
                            .shadow(color: .black, radius: 10)
                            .overlay {
                                RoundedRectangle (cornerRadius: 25)
                                    .stroke (lineWidth: 2)
                                    .opacity(0.25)
                            }
                        } else {
                            CurrencyIcon(currencyImage: Currency.image, currencyName: Currency.name)
                                .onTapGesture {
                                selectedCurrency = Currency
                            }
                        }
                    }
                }
        }
        
    }

#Preview {
    @Previewable @State var selectedCurrency: Currency = .silverPiece
    
    IconGrid(selectedCurrency: $selectedCurrency)
}
