import SwiftUI



struct CheckoutView: View {
    @EnvironmentObject var cartModel: CartViewModel
    @State private var deliveryAddress = ""
    @State private var showConfirmation = false
    @State private var showPayment = false
    @State private var showFailureAlert = false
    @State private var failureMessage = ""
    @State private var navigate = false
    @State private var orderType: OrderType = .delivery
    @State private var deliveryFee: Double = 0.0
    @State private var enableConfirmation:Bool = false
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text("Order Type")
                .font(.headline)
            
            Picker("Order Type", selection: $orderType) {
                ForEach(OrderType.allCases) { type in
                    Text(type.rawValue).tag(type)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            
            if orderType == .delivery {
                Text("Delivery Address")
                    .font(.headline)
                
                TextField("Enter address", text: $deliveryAddress)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.bottom)
            }
            
            Text("Items Total: ₹\(cartModel.totalPrice, specifier: "%.2f")")
            
            if orderType == .delivery {
                Text("Delivery Fee: ₹\(deliveryFee, specifier: "%.2f")")
            }
            
            Text("Total Payable: ₹\((cartModel.totalPrice + deliveryFee), specifier: "%.2f")")
                .font(.title2)
                .bold()
            
            Spacer()
            
            Button(action: {
                if cartModel.cartItems.isEmpty {
                    failureMessage = "Your cart is empty."
                    showFailureAlert = true
                } else if orderType == .delivery &&
                            deliveryAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    failureMessage = "Please enter your delivery address."
                    showFailureAlert = true
                } else {
                    if orderType == .delivery {
                        deliveryFee = calculateDeliveryFee(for: deliveryAddress)
                    } else {
                        deliveryFee = 0.0
                    }
                    showPayment = true
                }
            }) {
                Text("Confirm Order")
                    .font(.title3)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        
        .sheet(isPresented: $showPayment) {
            RazorpayView(
                amount: cartModel.totalPrice,
                onSuccess: {
                    print(" Payment successful")
                    print(" Payment successful")
                    showPayment = false
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        navigate = true
                    }
                },
                onFailure: { error in
                    print(" Payment failed: \(error)")
                    failureMessage = error
                    showFailureAlert = true
                }
            )
        }
        
        .alert("Payment Failed", isPresented: $showFailureAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(failureMessage)
        }
        
        NavigationLink(
            destination: OrderConfirmationView(orderType: orderType, address: deliveryAddress),
            isActive: $navigate,
            label: { EmptyView() }
        )
        .hidden()
    }
    
    
    func calculateDeliveryFee(for address: String) -> Double {
        
        let addressLower = address.lowercased()
        if addressLower.contains("near") {
            return 20.0
        } else if addressLower.contains("far") {
            return 50.0
        } else {
            return 30.0
        }
    }
}

#Preview {
    NavigationStack {
        CheckoutView()
            .environmentObject(CartViewModel())
    }
}

