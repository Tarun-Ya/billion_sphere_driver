import SwiftUI

// MARK: - MODEL
struct WishlistItem: Identifiable {
    let id = UUID()
    var name: String
    var price: Double
    var image: String
}

// MARK: - MAIN VIEW
struct BuylaWishlistView: View {
    
    @State private var wishlist: [WishlistItem] = [
        WishlistItem(name: "Nike Air Max", price: 120, image: "shoe"),
        WishlistItem(name: "Apple Watch", price: 299, image: "watch"),
        WishlistItem(name: "Headphones", price: 89, image: "headphones"),
        WishlistItem(name: "Backpack", price: 59, image: "bag")
    ]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            
            // MARK: - Background Gradient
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
                    Text("Wishlist")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Image(systemName: "heart.fill")
                        .foregroundColor(.white)
                        .font(.title2)
                }
                .padding(.horizontal, 20)
                .padding(.top, 70)
                .padding(.bottom, 30)
                
                // MARK: - Content Section
                VStack {
                    
                    if wishlist.isEmpty {
                        EmptyWishlistView()
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 20) {
                                ForEach(wishlist) { item in
                                    WishlistCard(item: item) {
                                        withAnimation {
                                            wishlist.removeAll { $0.id == item.id }
                                        }
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                    
                    Spacer()
                }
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
// MARK: - Wishlist Card
//////////////////////////////////////////////////////////////

struct WishlistCard: View {
    
    var item: WishlistItem
    var onRemove: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            
            ZStack(alignment: .topTrailing) {
                
                Image(systemName: "photo") // Replace with Image(item.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .padding()
                
                Button {
                    onRemove()
                } label: {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Color.white)
                        .clipShape(Circle())
                        .shadow(radius: 3)
                }
                .padding(8)
            }
            
            Text(item.name)
                .font(.subheadline)
                .lineLimit(1)
            
            Text("$\(item.price, specifier: "%.2f")")
                .font(.headline.bold())
            
            Button {
                print("Add to cart tapped")
            } label: {
                Text("Add to Cart")
                    .font(.footnote)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color.green)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.06), radius: 8)
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Empty State
//////////////////////////////////////////////////////////////

struct EmptyWishlistView: View {
    var body: some View {
        VStack(spacing: 20) {
            
            Image(systemName: "heart.slash")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.6))
            
            Text("Your Wishlist is Empty")
                .font(.headline)
            
            Text("Start adding products you love ❤️")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding(.top, 100)
    }
}

#Preview {
    BuylaWishlistView()
}
