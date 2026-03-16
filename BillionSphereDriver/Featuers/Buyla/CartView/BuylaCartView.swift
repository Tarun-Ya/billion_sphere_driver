import SwiftUI

// MARK: - MODEL
struct CartItem: Identifiable {
    let id = UUID()
    var name: String
    var price: Double
    var quantity: Int
    var image: String
}

// MARK: - MAIN VIEW
struct BuylaCartView: View {
    
    @State private var cartItems: [CartItem] = [
        CartItem(name: "Nike Air Max", price: 120, quantity: 1, image: "shoe"),
        CartItem(name: "Apple Watch", price: 299, quantity: 1, image: "watch"),
        CartItem(name: "Headphones", price: 89, quantity: 2, image: "headphones")
    ]
    
    // MARK: - Calculations
    var subtotal: Double {
        cartItems.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }
    
    var delivery: Double { 10 }
    
    var total: Double {
        subtotal + delivery
    }
    
    var body: some View {
        ZStack {
            
            // MARK: - Background
            LinearGradient(
                colors: [
                    Color.green.opacity(0.85),
                    Color.green.opacity(0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // MARK: - Header
                HStack {
                    Text("My Cart")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Image(systemName: "cart.fill")
                        .foregroundColor(.white)
                        .font(.title2)
                }
                .padding(.horizontal, 20)
                .padding(.top, 70)
                .padding(.bottom, 30)
                
                // MARK: - Content
                VStack {
                    
                    if cartItems.isEmpty {
                        EmptyCartView()
                    } else {
                        ScrollView {
                            VStack(spacing: 20) {
                                
                                // MARK: - Cart Items
                                ForEach($cartItems) { $item in
                                    CartItemRow(item: $item)
                                        .transition(.move(edge: .trailing))
                                }
                                
                                // MARK: - Summary Card
                                VStack(spacing: 15) {
                                    
                                    SummaryRow(title: "Subtotal", value: subtotal)
                                    SummaryRow(title: "Delivery", value: delivery)
                                    
                                    Divider()
                                    
                                    SummaryRow(title: "Total", value: total, isBold: true)
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(20)
                                .shadow(color: .black.opacity(0.05), radius: 8)
                                .padding(.top)
                                
                                // MARK: - Checkout Button
                                Button {
                                    print("Proceed to Checkout")
                                } label: {
                                    Text("Proceed to Checkout")
                                        .foregroundColor(.white)
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.green)
                                        .cornerRadius(16)
                                }
                                .padding(.top)
                            }
                            .padding()
                        }
                    }
                    
                    Spacer()
                }
                .padding(.bottom, 100)
                .background(
                    Color(.systemGray6)
                        .clipShape(
                            RoundedRectangle(
                                cornerRadius: 30,
                                style: .continuous
                            )
                        )
                )
            }
        }
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Cart Item Row
//////////////////////////////////////////////////////////////

struct CartItemRow: View {
    
    @Binding var item: CartItem
    
    var body: some View {
        HStack(spacing: 15) {
            
            Image(systemName: "photo") // Replace with Image(item.image)
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .padding(8)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(item.name)
                    .font(.headline)
                
                Text("$\(item.price, specifier: "%.2f")")
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Quantity Controls
            HStack(spacing: 10) {
                
                Button {
                    if item.quantity > 1 {
                        item.quantity -= 1
                    }
                } label: {
                    Image(systemName: "minus")
                        .frame(width: 28, height: 28)
                        .background(Color.gray.opacity(0.1))
                        .clipShape(Circle())
                }
                
                Text("\(item.quantity)")
                    .font(.headline)
                    .frame(width: 25)
                
                Button {
                    item.quantity += 1
                } label: {
                    Image(systemName: "plus")
                        .frame(width: 28, height: 28)
                        .background(Color.green.opacity(0.15))
                        .clipShape(Circle())
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 8)
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Summary Row
//////////////////////////////////////////////////////////////

struct SummaryRow: View {
    
    var title: String
    var value: Double
    var isBold: Bool = false
    
    var body: some View {
        HStack {
            Text(title)
                .font(isBold ? .headline : .subheadline)
            
            Spacer()
            
            Text("$\(value, specifier: "%.2f")")
                .font(isBold ? .headline.bold() : .subheadline)
        }
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Empty Cart View
//////////////////////////////////////////////////////////////

struct EmptyCartView: View {
    var body: some View {
        VStack(spacing: 10) {
            
            Image(systemName: "cart.badge.minus")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.6))
            
            Text("Your Cart is Empty")
                .font(.headline)
            
            Text("Add some products to start shopping 🛍️")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding(.top, 80)
    }
}

#Preview {
    BuylaCartView()
}
