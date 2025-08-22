//
//  CartView.swift
//  EnvironmentObject
//
//  Created by Rajeev Dubey on 22/08/25.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cart : CartManager
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(cart.cartItems){ item in
                    HStack{
                        Text(item.name)
                        Spacer()
                        Text(item.price.formatted()).foregroundStyle(.secondary)
                    }
                }.onDelete(perform: cart.removeFromCart(_at:))
            }.navigationTitle("Your Cart")
        }
    }
}

struct CartView_Previews: PreviewProvider {
    static var previews: some View {
        CartView()
    }
}
