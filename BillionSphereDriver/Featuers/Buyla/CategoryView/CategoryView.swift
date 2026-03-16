import SwiftUI

struct CategoriesView: View {
    
       @State private var selectedCategory = "Furniture"
       
       let categories = [
           "Furniture", "Mobiles", "Electronics",
           "Stationery", "Groceries",
           "Home Decors", "Fashion",
           "Applications", "Health"
       ]
       
       let products = [
           "Realme", "iPhone", "Google",
           "OnePlus", "Motorola", "Poco"
       ]
       
       var body: some View {
           VStack(spacing: 0) {
               
               // MARK: - Header
               HStack {
                   Text("All Categories")
                       .font(.title2.bold())
                   
                   Spacer()
               }
               .padding(.horizontal)
               .padding(.top)
               
               // MARK: - Search Bar
               HStack(spacing: 10) {
                   Image(systemName: "magnifyingglass")
                       .foregroundColor(.gray)
                   
                   Text("Search")
                       .foregroundColor(.gray)
                   
                   Spacer()
               }
               .padding(12)
               .background(Color(.systemGray6))
               .cornerRadius(12)
               .padding(.horizontal)
               .padding(.vertical, 10)
               
               Divider()
               
               // MARK: - Main Layout
               HStack(spacing: 0) {
                   
                   // LEFT SIDE CATEGORIES
                   ScrollView(showsIndicators: false) {
                       VStack(spacing: 0) {
                           ForEach(categories, id: \.self) { category in
                               CategorySidebarItem(
                                   title: category,
                                   isSelected: selectedCategory == category
                               )
                               .onTapGesture {
                                   withAnimation(.easeInOut) {
                                       selectedCategory = category
                                   }
                               }
                           }
                       }
                   }
                   .frame(width: 110)
                   .background(Color(.systemGray6))
                   
                   // RIGHT SIDE GRID
                   ScrollView(showsIndicators: false) {
                       LazyVGrid(
                           columns: [
                               GridItem(.flexible()),
                               GridItem(.flexible())
                           ],
                           spacing: 16
                       ) {
                           ForEach(products, id: \.self) { item in
                               CategoryProductCard(title: item)
                           }
                       }
                       .padding()
                   }
                   .background(Color.white)
               }
           }
           .background(Color.white)
       }
   }

   //////////////////////////////////////////////////////////////
   // MARK: - Sidebar Category Item
   //////////////////////////////////////////////////////////////

   struct CategorySidebarItem: View {
       
       var title: String
       var isSelected: Bool
       
       var body: some View {
           VStack {
               Text(title)
                   .font(.caption)
                   .multilineTextAlignment(.center)
                   .foregroundColor(isSelected ? .green : .black)
                   .padding(.vertical, 18)
                   .frame(maxWidth: .infinity)
                   .background(
                       isSelected ?
                       Color.white :
                       Color.clear
                   )
           }
           .overlay(
               Rectangle()
                   .fill(isSelected ? Color.green : Color.clear)
                   .frame(width: 4),
               alignment: .leading
           )
       }
   }

   //////////////////////////////////////////////////////////////
   // MARK: - Product Card
   //////////////////////////////////////////////////////////////

   struct CategoryProductCard: View {
       
       var title: String
       
       var body: some View {
           VStack(spacing: 10) {
               
               RoundedRectangle(cornerRadius: 16)
                   .fill(Color(.systemGray6))
                   .frame(height: 120)
                   .overlay(
                       Image(systemName: "iphone")
                           .resizable()
                           .scaledToFit()
                           .frame(width: 50)
                           .foregroundColor(.gray)
                   )
               
               Text(title)
                   .font(.subheadline)
                   .fontWeight(.medium)
                   .foregroundColor(.black)
           }
       }
   }

#Preview {
    CategoriesView()
}
