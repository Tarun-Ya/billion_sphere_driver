//
//  SuccessView.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 27/02/26.
//

import SwiftUI

struct SuccessView: View {
    @EnvironmentObject var router: AppIntentRouter
   
    
    var body: some View {
        ZStack {
            
            // Background
            Image("loginBg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                loginCard
                
                Spacer()
                VStack(spacing: 0) {
                            
                            Text("By using Billion sphere, you agree to the ")
                                .foregroundColor(.white)
                                .font(.appRegular(14))
                    HStack {
                        Text("Terms")
                            .foregroundColor(.white)
                            .font(.appSemiBold(14))
                            .onTapGesture {
                                print("termss")
                            }
                        Text("and")
                            .foregroundColor(.white)
                            .font(.appRegular(14))
                        
                        Text("Privacy Policy")
                            .foregroundColor(.white)
                            .font(.appSemiBold(14))
                            .onTapGesture {
                                print("privacy policy")
                            }
                    }
                        }
                .padding(.bottom,100)
            }
            .padding(.horizontal, 20)
        }
        .ignoresSafeArea(.keyboard) // important
      
    }
    
    var loginCard: some View {
        VStack(spacing: 20) {
                
                // Astronaut Image
                Image("rocketMan")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 350)
                    .padding(.top, -160)
                
                // Title
                Text("Congratulations!")
                .font(.appBold(24))
                .foregroundColor(.congratulationsColor)
                    .padding(.top, -25)
                
                // Subtitle
                Text("You have successfully created your account")
                    .font(.appRegular(12))
                    .foregroundColor(.white )
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                
                // Continue Button
                Button {
                    router.navigate(to: .home) // change route if needed
                } label: {
                    Text("Continue")
                        .font(.appSemiBold(16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(
                            LinearGradient(
                                colors: [
                                    .continueBtnColor1,
                                    .continueBtnColor2
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(14)
                }
                .padding(.horizontal, 10)
                .padding(.top, 10)
                
            }
        .padding(25)
        .background(
            Image("LoginFeildsBg")
                .resizable()
                .scaledToFill()
        )
        
    }

    func dismissKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}

#Preview {
    SuccessView()
}
