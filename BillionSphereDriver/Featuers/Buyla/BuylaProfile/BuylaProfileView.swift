import SwiftUI

struct BuylaProfileView: View {
    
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
                
                // MARK: - Header (NOW PROPERLY ABOVE CARD)
                HStack {
                    Text("Profile")
                        .font(.appBold(28))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Image("logout")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 28, height: 28)
                        .contentShape(Rectangle())   // makes tap area proper
                        .onTapGesture {
                            print("Print Logout")
                        }
                }
                .padding(.horizontal, 20)
                .padding(.top, 80)
                .padding(.bottom, 80)
                
                // MARK: - Main Grey Section
                VStack(spacing: 20) {
                    
                    // MARK: - Profile Card
                    VStack(spacing: 15) {
                        
                        HStack(spacing: 15) {
                            Image("profileIcon")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Frelenz")
                                    .font(.headline)
                                
                                Text("12345@gmail.com")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        HStack {
                            Text("Wallet")
                                .foregroundColor(.gray)
                            
                            Spacer()
                            
                            Text("$80.50")
                                .font(.headline.bold())
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(30)
                    .shadow(color: .black.opacity(0.08), radius: 10)
                    .offset(y: -60)   // Smooth overlap effect
                    
                    // MARK: - Menu Section
                    VStack(spacing: 0) {
                        ProfileRow(icon: "location", title: "Shipping Address")
                        ProfileRow(icon: "creditcard", title: "Payment Method")
                        ProfileRow(icon: "clock", title: "Order History")
                        ProfileRow(icon: "shield", title: "Privacy Policy")
                        ProfileRow(icon: "doc.text", title: "Terms & Conditions")
                        ProfileRow(icon: "questionmark.circle", title: "FAQs", showDivider: false)
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.05), radius: 5)
                    .padding(.top, -50)
                    Spacer()
                }
                .padding()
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
// MARK: - Profile Row
//////////////////////////////////////////////////////////////

struct ProfileRow: View {
    
    var icon: String
    var title: String
    var showDivider: Bool = true
    
    var body: some View {
        VStack(spacing: 0) {
            
            HStack(spacing: 15) {
                
                Image(systemName: icon)
                    .foregroundColor(.gray)
                    .frame(width: 22)
                
                Text(title)
                    .foregroundColor(.black)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray.opacity(0.6))
            }
            .padding()
            
            if showDivider {
                Divider()
                    .padding(.leading, 50)
            }
        }
    }
}

#Preview {
    BuylaProfileView()
}
