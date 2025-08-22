//
//  HomeView.swift
//  EnvironmentObject
//
//  Created by Rajeev Dubey on 22/08/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject var cart = CartManager()
    @State private var userName: String = ""
    @State private var price: String = ""
    @State private var showCart: Bool = false
    @State private var showView: Bool = false
    
    var body: some View {
        NavigationStack{
            VStack(spacing:25){
                TextField("Enter product name", text: $userName).textFieldStyle(.roundedBorder)
                TextField("Enter price", text: $price).textFieldStyle(.roundedBorder)
                
                Button("Add"){
                    cart.addToCart(Product(name: userName, price: Double(price) ?? 0))
                    
                }.buttonStyle(.borderedProminent)
                Spacer()
            }
            .navigationTitle("Product \(cart.cartItems.count)")
            .toolbar {
                    // Trailing button (right side)
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            showCart = true
                        }) {
                            Image(systemName: "cart") // Hamburger icon
                        }
                    }
                    
                    // Trailing button (right side)
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            showView = true
                        }) {
                            Image(systemName: "location") // Plus icon
                        }
                    }
            }.navigationDestination(isPresented: $showCart) {
                CartView()
            }
            .navigationDestination(isPresented: $showView) {
                CartDetails()
            }
        }.environmentObject(cart)
            
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
