import SwiftUI
struct HomeView: View {
    
    @StateObject var viewModel = SignUpViewModel()
    
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    
    var body: some View {
        
        ZStack {
            
            Image("HomeBg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 25) {
                    
                    headerSection
                    
                    titleSection
                    
                    LazyVGrid(columns: columns, spacing: 100) {
                        
                        ForEach(viewModel.dashboardItems) { item in
                            
                            DashboardCard(
                                imageName: imageName(for: item.id)
                            )
                        }
                    }
                    .padding(.top, 80)
                    
                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
            }
        }
        .onAppear {
            viewModel.getDropDownData(input: DropdownRequest(type: 3))
        }
    }
}

// MARK: - IMAGE MAPPING

extension HomeView {
    
    func imageName(for id: Int) -> String {
        
        switch id {
            
        case 6: return "MARKETIQON"
        case 7: return "BUYLA"
        case 8: return "LEDGIRA"
        case 9: return "TRIPORA"
        case 10: return "FOODELT"
        case 11: return "GAMORAX"
        case 12: return "STOXENOVA"
        case 13: return "CREALOOMA"
            
        default: return "placeholder"
        }
    }
}

// MARK: - HEADER

extension HomeView {
    
    var headerSection: some View {
        
        HStack {
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text("Hi Rohan,")
                    .foregroundColor(.white)
                    .font(.system(size: 20, weight: .medium))
                
                Text("Welcome Back!")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.system(size: 15))
            }
            
            Spacer()
            
            HStack(spacing: 18) {
                
                Image(systemName: "bell.fill")
                    .foregroundColor(.pink)
                    .font(.system(size: 18))
                
                Circle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 42, height: 42)
                    .overlay(
                        Image(systemName: "person.fill")
                            .foregroundColor(.white)
                    )
            }
        }
    }
}

// MARK: - TITLE SECTION

extension HomeView {
    
    var titleSection: some View {
        
        VStack(alignment: .leading, spacing: 2) {
            
            Image("oneBillionSphere")
                .resizable()
                .scaledToFill()
                .frame(height: 60)
                .padding(.top, 15)
                .padding(.bottom, 20)
        }
    }
}

// MARK: - DASHBOARD CARD

struct DashboardCard: View {
    
    var imageName: String
    
    @State private var isPressed = false
    @State private var rotation: Double = 0
    
    var body: some View {
        
        VStack {
            
            Image(imageName)
                .resizable()
                .scaledToFit()
                .rotationEffect(.degrees(rotation))
//                .onAppear {
//                    
//                    withAnimation(
//                        .linear(duration: 6)
//                        .repeatForever(autoreverses: false)
//                    ) {
//                        rotation = 360
//                    }
//                }
            
            Spacer()
        }
//        .scaleEffect(isPressed ? 0.95 : 1)
//        .animation(.easeInOut(duration: 0.15), value: isPressed)
        .onTapGesture {
            
            isPressed = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressed = false
            }
        }
    }
}
