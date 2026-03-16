//
//  SplashView.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 21/02/26.
//

import SwiftUI

struct SplashView: View {
    @EnvironmentObject var router: AppIntentRouter

    var body: some View {
        ZStack {
            Image("Bg1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                navigateToNextScreen()
            }
        }
    }

    private func navigateToNextScreen() {
        router.navigate(to: .onboarding)
    }
}

#Preview {
    SplashView()
}
struct RootView: View {
    @EnvironmentObject var router: AppIntentRouter
    
    var body: some View {
        switch router.navigatingRoute {
        case .splash:
            SplashView()
        case .onboarding:
            OnboardView()
        case .login:
            LoginView()
        case .signUp:
            SignUpView()
        case .createPasswordView:
            CreatePasswordView()
        case .forgotPasword:
            ForgotPasswordView()
        case .otpView(let email, let mobile,let inputType):
            OTPView(email: email,mobile: mobile)
        case .successView:
            SuccessView()
        case .home:
            BuylaHomeView()
        }
    }
}
