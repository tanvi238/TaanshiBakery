import SwiftUI


struct ProductDetailView: View {
    let product: ProductModel
    @State private var selectedSize: String = "500g"
    @State private var quantity: Int = 1
    @State private var navigateToCart = false
    @EnvironmentObject var cartModel: CartViewModel
   // let sizes = ["500g", "1kg"]
    
    init(product: ProductModel) {
            self.product = product
            _selectedSize = State(initialValue: product.sizes.first ?? "")
        }
    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 15){
                Image(product.image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 400)
                    .cornerRadius(16)
                    .padding(.top)
                
                Text(product.name)
                    .font(.title)
                    .fontWeight(.bold)
                
                if let currentPrice = product.prices[selectedSize] {
                    Text("₹\(currentPrice, specifier: "%.2f")")
                        .font(.title2)
                    .foregroundColor(.gray)
                               }
                
                Text(product.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .padding(.top, 10)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Select Size")
                        .font(.headline)
                    HStack(spacing: 12) {
                        ForEach(product.sizes, id: \.self) { size in
                            Button(action: {
                                selectedSize = size
                            }) {
                                Text(size)
                                    .fontWeight(.medium)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 16)
                                    .background(selectedSize == size ? Color.pink : Color(.systemGray5))
                                    .foregroundColor(selectedSize == size ? .white : .black)
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
                HStack(spacing: 20) {
                    Stepper(value: $quantity, in: 1...10) {
                        Text("Qty: \(quantity)")
                            .font(.headline)
                    }
                    
                    Spacer()
                    
                    if let selectedPrice = product.prices[selectedSize] {
                        Button {
                            cartModel.add(product: product, quantity: quantity, size: selectedSize)
                            navigateToCart = true
                        } label: {
                            Text("Add to Cart")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: 150)
                                .background(Color.pink)
                                .cornerRadius(12)
                        }
                    }
                }
                .padding(.horizontal)
                
                
                
            }.padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToCart) {
            CartView()
        }
        
    }
}




#Preview {
    ProductDetailView(product: ProductModel(name: "Truffle cake", price: 560.00, image: "Truffle", category: "Cakes", description: "Rich, moist chocolate cake with layers of dark chocolate ganache.", sizes: ["500g", "1kg"],prices: ["500g": 800.00, "1kg": 1500.00]))
    
}
