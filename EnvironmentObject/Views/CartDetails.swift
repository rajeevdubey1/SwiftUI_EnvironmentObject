//
//  CartDetails.swift
//  EnvironmentObject
//
//  Created by Rajeev Dubey on 22/08/25.
//

import SwiftUI

struct CartDetails: View {
    @EnvironmentObject var cart: CartManager
    var body: some View {
        Text("Total Products : \(cart.cartItems.count)")
    }
}

struct CartDetails_Previews: PreviewProvider {
    static var previews: some View {
        CartDetails()
    }
}
