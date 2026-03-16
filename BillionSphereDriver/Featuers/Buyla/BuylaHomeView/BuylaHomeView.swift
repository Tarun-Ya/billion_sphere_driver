//
//  BuylaHomeView.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 01/03/26.
//

import SwiftUI
import Combine

// MARK: - MAIN VIEW

struct BuylaHomeView: View {
    
    @State private var selectedTab: Tab = .home
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            Group {
                switch selectedTab {
                case .home:
                    HomeContentView()
                case .categories:
//                    CenterScreenView(title: "Categories Screen")
                    CategoriesView()
                case .wishlist:
//                    CenterScreenView(title: "Wishlist Screen")
                    BuylaWishlistView()
                case .profile:
                    BuylaProfileView()
                case .cart:
//                    CenterScreenView(title: "Cart Screen")
                    BuylaCartView()
                }
            }
            .animation(.easeInOut, value: selectedTab)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .ignoresSafeArea()
            
            CustomTabBar(selectedTab: $selectedTab)
        }
    }
}

// MARK: - TAB ENUM

enum Tab {
    case home
    case categories
    case cart
    case wishlist
    case profile
}

// MARK: - HOME CONTENT

struct HomeContentView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                
                HeaderView()
                    .padding(.top, 30)
                SearchBarView()
                BannerSection()
                CategorySection()
                ProductHorizontalSection(title: "Latest Products")
                RecommendedSection()
                BudgetOffersSection()
                BigSavingsSection()
                WishlistSection()
                
                Spacer(minLength: 80)
            }
            .padding()
        }
    }
}

// MARK: - CENTER SCREEN VIEW

struct CenterScreenView: View {
    
    var title: String
    
    var body: some View {
        VStack {
            Spacer()
            
            Text(title)
                .font(.largeTitle)
                .bold()
            
            Spacer()
        }
    }
}

// MARK: - HEADER

struct HeaderView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Deliver to")
                    .font(.caption)
                    .foregroundColor(.gray)
                
                HStack {
                    Image(systemName: "location.fill")
                        .foregroundColor(.green)
                    
                    Text("Sarojini Devi")
                        .fontWeight(.semibold)
                }
            }
            
            Spacer()
            
            Image(systemName: "bell")
            Image(systemName: "cart")
            
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: 32, height: 32)
        }
    }
}

// MARK: - SEARCH BAR

struct SearchBarView: View {
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            Text("Search products")
                .foregroundColor(.gray)
            
            Spacer()
            
            Image(systemName: "mic.fill")
                .foregroundColor(.green)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - PROMO BANNER

// MARK: - AUTO SCROLLING BANNERS

struct BannerSection: View {
    
    let banners: [Color] = [
        .green,
        .blue,
        .orange
    ]
    
    @State private var currentIndex = 0
    
    // Auto scroll timer
    let timer = Timer.publish(every: 3, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack {
            
            TabView(selection: $currentIndex) {
                ForEach(0..<banners.count, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 20)
                        .fill(banners[index].opacity(0.2))
                        .overlay(
                            VStack(alignment: .leading) {
                                Text("30% OFF")
                                    .font(.headline)
                                    .foregroundColor(.green)
                                
                                Text("Exclusive Sale \(index + 1)")
                                    .font(.title2)
                                    .bold()
                                
                                Spacer()
                            }
                            .padding()
                        )
                        .tag(index)
                        .padding(.horizontal)
                }
            }
            .frame(height: 160)
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .onReceive(timer) { _ in
                withAnimation {
                    currentIndex = currentIndex < banners.count - 1 ? currentIndex + 1 : 0
                }
            }
            
            // Page Indicator Dots
            HStack(spacing: 8) {
                ForEach(0..<banners.count, id: \.self) { index in
                    Circle()
                        .fill(currentIndex == index ? Color.green : Color.gray.opacity(0.4))
                        .frame(width: 8, height: 8)
                        .animation(.easeInOut, value: currentIndex)
                }
            }
        }
    }
}

// MARK: - HORIZONTAL CATEGORIES

struct CategorySection: View {
    
    let categories = [
        ("house.fill", "All"),
        ("tshirt.fill", "Fashion"),
        ("laptopcomputer", "Electronics"),
        ("cross.case.fill", "Health"),
        ("gamecontroller.fill", "Gaming"),
        ("watch.fill", "Watches")
    ]
    
    var body: some View {
        VStack(alignment: .leading) {
            
            HStack {
                Text("Categories")
                    .font(.headline)
                Spacer()
                Text("See All")
                    .foregroundColor(.green)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(categories, id: \.1) { item in
                        VStack {
                            Circle()
                                .fill(Color.green.opacity(0.2))
                                .frame(width: 60, height: 60)
                                .overlay(
                                    Image(systemName: item.0)
                                        .foregroundColor(.green)
                                )
                            
                            Text(item.1)
                                .font(.caption)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - HORIZONTAL PRODUCTS

struct ProductHorizontalSection: View {
    
    var title: String
    
    var body: some View {
        VStack(alignment: .leading) {
            
            HStack {
                Text(title)
                    .font(.headline)
                Spacer()
                Text("See All")
                    .foregroundColor(.green)
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(0..<5) { _ in
                        ProductCard()
                    }
                }
            }
        }
    }
}

struct ProductCard: View {
    var body: some View {
        VStack(alignment: .leading) {
            
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .frame(width: 150, height: 120)
                .overlay(
                    Image(systemName: "shoe.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70)
                        .foregroundColor(.gray)
                )
            
            Text("Nike Air Jordan")
                .font(.caption)
                .bold()
            
            Text("₹1999")
                .foregroundColor(.green)
                .fontWeight(.semibold)
        }
        .frame(width: 150)
    }
}

// MARK: - RECOMMENDED

struct RecommendedSection: View {
    var body: some View {
        ProductHorizontalSection(title: "Recommended Deals")
    }
}

// MARK: - BUDGET OFFERS

struct BudgetOffersSection: View {
    
    let prices = ["299", "499", "699"]
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Budget Offers")
                .font(.headline)
            
            HStack(spacing: 20) {
                ForEach(prices, id: \.self) { price in
                    ZStack {
                        Circle()
                            .fill(Color.green)
                            .frame(width: 100, height: 100)
                        
                        VStack {
                            Text("Under")
                                .foregroundColor(.white)
                            
                            Text(price)
                                .foregroundColor(.white)
                                .font(.title2)
                                .bold()
                        }
                    }
                }
            }
        }
    }
}

// MARK: - BIG SAVINGS

struct BigSavingsSection: View {
    var body: some View {
        VStack(alignment: .leading) {
            
            HStack {
                Text("Big Savings For You")
                    .font(.headline)
                Spacer()
                Text("See All")
                    .foregroundColor(.green)
            }
            
            HStack {
                LargeProductCard()
                LargeProductCard()
            }
        }
    }
}

struct LargeProductCard: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color.white)
            .frame(height: 200)
            .overlay(
                VStack {
                    Spacer()
                    Text("₹299")
                        .font(.headline)
                        .padding(6)
                        .background(Color.yellow)
                        .cornerRadius(6)
                }
                .padding()
            )
    }
}

// MARK: - WISHLIST SECTION

struct WishlistSection: View {
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Wishlist")
                .font(.headline)
            
            HStack {
                LargeProductCard()
                LargeProductCard()
            }
        }
    }
}

// MARK: - CUSTOM TAB BAR

struct CustomTabBar: View {
    
    @Binding var selectedTab: Tab
    
    var body: some View {
        HStack {
            
            tabItem(icon: "house.fill", title: "Home", tab: .home)
            Spacer()
            tabItem(icon: "square.grid.2x2.fill", title: "Categories", tab: .categories)
            Spacer()
            tabItem(icon: "cart.fill", title: "My Cart", tab: .cart)
            Spacer()
            tabItem(icon: "heart.fill", title: "Wishlist", tab: .wishlist)
            Spacer()
            tabItem(icon: "person.fill", title: "Profile", tab: .profile)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .padding(.horizontal)
        .shadow(radius: 5)
    }
    
    func tabItem(icon: String, title: String, tab: Tab) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack {
                Image(systemName: icon)
                    .foregroundColor(selectedTab == tab ? .green : .gray)
                
                Text(title)
                    .font(.caption)
                    .foregroundColor(selectedTab == tab ? .green : .gray)
            }
        }
    }
}

#Preview {
    BuylaHomeView()
}
