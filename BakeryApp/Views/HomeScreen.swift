//
//  HomeScreen.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 03/07/25.
//

import SwiftUI

struct HomeScreen: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var selectedProduct: ProductModel? = nil
    @State private var navigateToCart = false
    @State private var showToast = false
    @State private var toastMessage = ""

        var body: some View {
            NavigationStack {
                ZStack {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            
                            // 🔖 Banner Section
                            ZStack(alignment: .leading) {
                                Image("blondies")
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 250)
                                    .cornerRadius(15)

                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Get special discount ")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)

                                    Text("Up to 50%")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)

                                    NavigationLink(destination: CartView()) {
                                        Text("Get Now")
                                            .fontWeight(.semibold)
                                            .padding(.vertical, 8)
                                            .padding(.horizontal, 16)
                                            .foregroundColor(.brown)
                                            .background(.white)
                                            .cornerRadius(12)
                                    }

                                }.padding()
                            }
                            .padding(.horizontal)

                            // 🔎 Search
                            TextField("Search Here", text: $viewModel.searchText)
                                .textFieldStyle(.roundedBorder)
                                .padding(12)

                            // 🏷️ Categories
                            Text("Categories")
                                .font(.title2)
                                .bold()
                                .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(viewModel.categories, id: \.self) { category in
                                        Button(action: {
                                            viewModel.selectedCategory = category
                                        }) {
                                            Text(category)
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 10)
                                                .background(viewModel.selectedCategory == category ? Color.gray : Color.pink.opacity(0.2))
                                                .cornerRadius(20)
                                        }
                                    }
                                }
                            }.padding(.horizontal, 12)

                            // 🔥 Popular Items
                            Text("Popular Items")
                                .font(.title2)
                                .bold()
                                .padding(.horizontal)

                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                ForEach(viewModel.filteredItems) { product in
                                    NavigationLink(destination: ProductDetailView(product: product)) {
                                        ProductCardView(product: product) {
                                            toastMessage = "\(product.name) added to cart!"
                                            showToast = true
                                        }
                                    }
                                }
                            }.padding(.horizontal, 16)
                        }
                    }

                    // 🍞 Toast
                    if showToast {
                        VStack {
                            Spacer()
                            Text(toastMessage)
                                .padding(.vertical, 10)
                                .padding(.horizontal, 20)
                                .background(Color.pink.opacity(0.85))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                                .shadow(radius: 10)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                                .padding(.bottom, 40)
                        }
                        .animation(.easeInOut(duration: 0.3), value: showToast)
                    }
                }
                .onChange(of: showToast) { visible in
                    if visible {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            showToast = false
                        }
                    }
                }

                // Navigation to Cart
                NavigationLink(destination: CartView(), isActive: $navigateToCart) {
                    EmptyView()
                }.hidden()

                // 🧾 Sticky Summary
                CartSummaryView()
            }
        }
        
    }
    
    


#Preview {
    HomeScreen()
}

struct ProductCardView: View {
    let product: ProductModel
    @EnvironmentObject var cartModel:CartViewModel
    var onAddToCart: () -> Void
    //let onTap: () -> Void
    
    var body: some View {
        let displaySize = product.sizes.first ?? ""
        let displayPrice = product.prices[displaySize] ?? 0.0
        
        VStack(spacing:
                8) {
            Image(product.image)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(height: 120)
            .frame(maxWidth: .infinity)
            .clipped()
            .cornerRadius(12)
            
            Text(product.name)
            .font(.headline)
            .multilineTextAlignment(.center)
            .padding(.horizontal)
            
            Text(" ₹\(displayPrice, specifier: "%.2f")")
                            .foregroundColor(.gray)
              
            
            // ➕ Add Button
            HStack {
                Spacer()
                Button(action: {
                    let selectedSize = product.sizes.first ?? ""
                    cartModel.add(product: product, quantity: 1, size: selectedSize)
                    onAddToCart()
                }) {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.brown)
                        .clipShape(Circle())
                }            }
            
            
        }.background(Color(.systemGray6))
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        
    }
}
