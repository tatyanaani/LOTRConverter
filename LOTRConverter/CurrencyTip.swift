//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Tatyana on 31/08/2025.
//

import TipKit

struct CurrencyTip: Tip {
    var title = Text ("Change Currency")
    
    var message: Text? = Text("You can tap on currency to bring up currency selection screen")
    
    var image: Image? = Image (systemName: "hand.tap.fill")
    
}
