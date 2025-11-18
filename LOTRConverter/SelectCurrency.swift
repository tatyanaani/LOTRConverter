//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Tatyana on 24/08/2025.
//

import SwiftUI

struct SelectCurrency: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var topCurrency: Currency
    @Binding var bottomCurrency: Currency
    
    var body: some View {
        ZStack {
            
            // BG
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack{
                
                // text select 1 currency
                Text("Select the currency you're starting with")
                    .fontWeight(.bold)
                
                // currency icons
                IconGrid (selectedCurrency: $topCurrency)
                
                // text select 2 currency
                Text("Select the currency you'd like to convert to")
                    .fontWeight(.bold)
                    .padding(.top)
                
                // currency icons
                IconGrid (selectedCurrency: $bottomCurrency)

                                
                // button Done
                Button("Done"){
                    dismiss ()
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by:0.2))
                .font(.largeTitle)
                .padding()
                .foregroundStyle(.white)
            }
            .padding(.all,30)
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
            
        }
        
    }
}

#Preview {
    @Previewable @State var topCurrency: Currency = .silverPenny
    @Previewable @State var bottomCurrency: Currency = .goldPenny
    
    SelectCurrency(topCurrency: $topCurrency, bottomCurrency: $bottomCurrency)
}
