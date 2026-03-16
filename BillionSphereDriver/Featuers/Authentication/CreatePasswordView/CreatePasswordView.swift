//
//  CreatePasswordView.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 26/02/26.
//

import SwiftUI

struct CreatePasswordView: View {
    @EnvironmentObject var router: AppIntentRouter
    @State private var reEnterPassword = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var keyboardHeight: CGFloat = 0
    @StateObject private var vm = CreatePaswwordViewViewModel()
    var body: some View {
        ZStack {
            
            // Background
            Image("Bg1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                loginCard
                    .offset(y: -keyboardHeight / 2)   // 👈 KEY FIX
                    .animation(.easeOut(duration: 0.25), value: keyboardHeight)
                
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
        .onChange(of: vm.isSuccess) { success in
            if success {
                router.navigate(to: .successView)
            }
        }
        .onAppear {
            addKeyboardObservers()
        }
    }
    
    var loginCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Reset Password")
                .foregroundColor(.white)
                .font(.appBold(38))
                .padding(.top, -20)
            Text("Enter Password")
                .font(.appSemiBold(14))
                .foregroundColor(.white)
                .padding(.top, 5)
            
            HStack {
                Image("keyIcon")
                    .foregroundColor(.white.opacity(0.7))
                
                if showPassword {
                    TextField("Password", text: $password)
                        .foregroundColor(.white)
                        .onChange(of: password) { newValue in
                                password = newValue.trimmingCharacters(in: .whitespaces)
                            }
                } else {
                    SecureField("Password", text: $password)
                        .foregroundColor(.white)
                        .onChange(of: password) { newValue in
                                password = newValue.trimmingCharacters(in: .whitespaces)
                            }
                }
                
                Button {
                    showPassword.toggle()
                } label: {
                    Image(showPassword ? "eyeClosed" : "eyeClosed")
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            .padding()
            .background(Color.white.opacity(0.08))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.5), lineWidth: 1)
            )
            .cornerRadius(12)
            Text("Re-enter Password")
                .font(.appSemiBold(14))
                .foregroundColor(.white)
                .padding(.top, 5)
            // Password
            HStack {
                Image("keyIcon")
                    .foregroundColor(.white.opacity(0.7))
                
                if showPassword {
                    TextField("Re-enter Password", text: $reEnterPassword)
                        .foregroundColor(.white)
                        .onChange(of: password) { newValue in
                                password = newValue.trimmingCharacters(in: .whitespaces)
                            }
                } else {
                    SecureField("Re-enter Password", text: $reEnterPassword)
                        .foregroundColor(.white)
                        .onChange(of: reEnterPassword) { newValue in
                            reEnterPassword = newValue.trimmingCharacters(in: .whitespaces)
                            }
                }
                
                Button {
                    showPassword.toggle()
                } label: {
                    Image(showPassword ? "eyeClosed" : "eyeClosed")
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            .padding()
            .background(Color.white.opacity(0.08))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.5), lineWidth: 1)
            )
            .cornerRadius(12)
            Button(action: {
                dismissKeyboard()
//                router.navigate(to: .otpView)
                validateAndLogin()
            }) {
                Text("Submit")
                    .font(.appSemiBold(16))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 55)
                    .background(
                        LinearGradient(
                            colors: [.nextButtonColor1, .nextButtonColor2],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(20)
            }
            .padding(.top, 10)
            .alert(alertMessage, isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            }
           
        }
        .padding(25)
        .background(
            Image("createPasswordFeildsBg")
                .resizable()
                .scaledToFill()
        )
        
    }
    func validateAndLogin() {
        
        let trimmedPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedRePassword = reEnterPassword.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Empty checks
        if trimmedPassword.isEmpty {
            showError("Please enter password.")
            return
        }
        
        if trimmedRePassword.isEmpty {
            showError("Please re-enter password.")
            return
        }
        
        // Password strength validation
        if !isValidPassword(trimmedPassword) {
            showError("""
    Password must contain:
    • Minimum 8 characters
    • At least 1 uppercase letter
    • At least 1 number
    • At least 1 special character
    """)
            return
        }
        
        // Match check
        if trimmedPassword != trimmedRePassword {
            showError("Passwords do not match.")
            return
        }
        guard let userId = UserDefaults.standard.string(forKey: Constants.userId) else {
            showError("User ID not found")
            return
        }
        
        let request = UpdatePasswordRequest(
            userId: userId,
            password: trimmedRePassword
        )
        
        vm.resetPassword(input: request)
 
    }
    func isValidPassword(_ password: String) -> Bool {
        
        let passwordRegex =
        "^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#$%^&*(),.?\":{}|<>]).{8,}$"
        
        let predicate = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return predicate.evaluate(with: password)
    }
 
    func showError(_ message: String) {
        alertMessage = message
        showAlert = true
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

// MARK: Keyboard Observer
extension CreatePasswordView {
    
    func addKeyboardObservers() {
        NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main
        ) { notification in
            
            if let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                keyboardHeight = frame.height
            }
        }
        
        NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main
        ) { _ in
            keyboardHeight = 0
        }
    }
}

#Preview {
    CreatePasswordView()
}
