//
//  CartManager.swift
//  EnvironmentObject
//
//  Created by Rajeev Dubey on 22/08/25.
//

import Foundation

final class CartManager: ObservableObject{
    
    @Published var cartItems : [Product] = []
    
    func addToCart(_ product: Product) {
        cartItems.append(product)
    }
    
    func removeFromCart(_at offsets: IndexSet) {
        cartItems.remove(atOffsets: offsets)
    }
    
}

class Product : Identifiable{
    var name = ""
    var price:Double = 0.0
    
    init(name: String = "", price: Double) {
        self.name = name
        self.price = price
    }
}
