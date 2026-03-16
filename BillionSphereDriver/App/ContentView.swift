import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack {
            
            Image("Bg1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                Button(action: {
                    print("Get Started tapped")
                }) {
                    Text("Create an Account")
                        .font(.appBold(15))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                    
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [
                                    .createAccountLightBlue,
                                    .createAccountDarkBlue,
                                    .createAccountDarkBlue,
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18)
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            .createAccountLightBlueBorder1,
                                            .createAccountLightBlueBorder2,
                                            .createAccountLightBlueBorder3
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1
                                )
                        )
                }
                .frame(height: 50)
                .padding(.horizontal, 33)
                
                HStack(spacing: 4) {
                        Text("Already have an Account?")
                            .foregroundColor(.alreadyHaveAnCoountColor)
                            .font(.appBold(12))
                        
                        Button(action: {
                            print("Login tapped")
                        }) {
                            Text("Login")
                                .foregroundColor(.loginBlueColor)
                                .font(.appBold(12))
                        }
                    }
                    .font(.system(size: 13))
                    .padding(.top, 16)
                    .padding(.bottom, 160)
                }
            }
        }
    }

#Preview {
    ContentView()
}
