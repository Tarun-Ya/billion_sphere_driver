import SwiftUI
enum LoginInputType {
    case phone
    case email
}
struct LoginView: View {
    @EnvironmentObject var router: AppIntentRouter
    @StateObject private var viewModel = SignUpViewModel()
    @StateObject private var vm = LoginViewModel()
    
       @State private var password = ""
       @State private var showPassword = false
       @State private var showAlert = false
       @State private var alertMessage = ""
    @State private var keyboardHeight: CGFloat = 0
    @State private var inputText = ""
    @State private var selectedCountry: CountryItem?
       @State private var inputType: LoginInputType = .email
       @State private var selectedCountryCode = "+91"
    @State private var showCountrySheet = false
    @FocusState private var isInputFocused: Bool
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
        .onChange(of: vm.isSuccess) { success in
            if success {
                router.navigate(to: .home)
            }
        }
        .ignoresSafeArea(.keyboard) // important
      
    }
    
    var loginCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Image("loginText")
                .resizable()
                .scaledToFit()
                .padding(.top, 10)
            Text("Enter Mobile number or Email*")
                .font(.appSemiBold(14))
                .foregroundColor(.white)
                .padding(.top, 5)
            if inputType == .phone {
                            phoneField
                        } else {
                            emailField
                        }
                        
                        passwordSection
                        
                        forgotPasswordSection
                        
                        
            Button(action: {
                dismissKeyboard()
                validateAndLogin()
            }) {
                Text("SignIn")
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
            Image("LoginFeildsBg")
                .resizable()
                .scaledToFill()
        )
        
    }
    func validateAndLogin() {
            
            if inputText.isEmpty {
                showError("Please enter email or mobile.")
                return
            }
            
          
            
            if inputType == .email {
                if !isValidEmail(inputText) {
                    showError("Invalid email address.")
                    return
                }
            } else {
                if !isValidIndianPhone(inputText) {
                    showError("Invalid mobile number.")
                    return
                }
            }
        if password.isEmpty {
            showError("Please enter password.")
            return
        }
        let request = LoginRequest(userIdentifier: inputText, type: inputType == .email ? 1 : 2, password: password, platform: "1", multiRoleIds: 1,  deviceId: UserDefaults.standard.string(forKey: "APNSToken") ?? "",
                                   deviceUniqueId: Constants.getUniqueDeviceIdentifier(),
                                   deviceDetails: "\(Constants.deviceName) \(Constants.deviceModel) \(Constants.systemName) \(Constants.systemVersion)")
        vm.login(input: request)
            print("Login Successful")
        }
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return predicate.evaluate(with: email)
    }
    func isValidIndianPhone(_ phone: String) -> Bool {
        
        let cleanedPhone = phone.filter { $0.isNumber }
        
        let phoneRegex = "^[6-9]\\d{9}$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        
        return predicate.evaluate(with: cleanedPhone)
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
extension LoginView {
    
    var phoneField: some View {
        HStack(spacing: 10) {
            
            Button {
                viewModel.getCountryCode(input: DropdownRequest(type: 1))
                showCountrySheet = true
            } label: {
                HStack {
                    Text(selectedCountry?.dialingCode ?? "+91")
                        .foregroundColor(.white)
                    Image(systemName: "chevron.down")
                        .foregroundColor(.white)
                }
                .padding()
                .background(fieldBackground)
            }
            
            TextField("Enter mobile number", text: $inputText)
                .keyboardType(.default)
                .foregroundColor(.white)
                .focused($isInputFocused)   // 👈 Important
                .onChange(of: inputText) { newValue in
                    
                    if newValue.contains("@") {
                        inputType = .email
                        
                        DispatchQueue.main.async {
                            isInputFocused = true
                        }
                        return
                    }
                    
                    let filtered = newValue.filter { $0.isNumber }
                    inputText = String(filtered.prefix(10))
                    
                    if filtered.count < 6 {
                        inputType = .email
                        
                        DispatchQueue.main.async {
                            isInputFocused = true
                        }
                    }
                }
                .padding()
                .background(fieldBackground)
        }
        .sheet(isPresented: $showCountrySheet) {
            CountryPickerSheet(
                title: "Select Country Code",
                countries: viewModel.countryItemRespponse?.data ?? [],
                selectedCountry: $selectedCountry
            )
        }
    }
    func dropdownUI(title: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(title.contains("Select") ? .white.opacity(0.6) : .white)
            Spacer()
            Image(systemName: "chevron.down")
                .foregroundColor(.white.opacity(0.8))
        }
        .padding()
        .background(fieldBackground)
    }
    var fieldBackground: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.white.opacity(0.08))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.35), lineWidth: 1)
            )
    }
    var emailField: some View {
        HStack {
            Image("personIcon")
            
            TextField("Enter email or mobile", text: $inputText)
                .keyboardType(.emailAddress)
                .foregroundColor(.white)
                .focused($isInputFocused)   // 👈 Important
                .onChange(of: inputText) { newValue in
                    
                    let trimmed = newValue.trimmingCharacters(in: .whitespaces)
                    
                    if trimmed.contains("@") {
                        inputType = .email
                        return
                    }
                    
                    if trimmed.allSatisfy({ $0.isNumber }) && trimmed.count >= 6 {
                        inputType = .phone
                        
                        DispatchQueue.main.async {
                            isInputFocused = true   // 👈 auto focus after switch
                        }
                    }
                }
        }
        .padding()
        .background(fieldBackground)
    }
    var passwordSection: some View {
           VStack(alignment: .leading, spacing: 8) {
               
               Text("Password*")
                   .font(.appSemiBold(14))
                   .foregroundColor(.white)
               
               HStack {
                   Image("keyIcon")
                   
                   if showPassword {
                       TextField("Password", text: $password)
                           .foregroundColor(.white)
                   } else {
                       SecureField("Password", text: $password)
                           .foregroundColor(.white)
                   }
                   
                   Button {
                       showPassword.toggle()
                   } label: {
                       Image(showPassword ? "eyeOpen" : "eyeClosed")
                           .foregroundColor(.white.opacity(0.7))
                   }
               }
               .padding()
               .background(fieldBackground)
               .cornerRadius(12)
           }
       }
    var forgotPasswordSection: some View {
            HStack {
                Spacer()
                
                Text("Forgot Password?")
                    .foregroundColor(.white)
                    .font(.appSemiBold(14))
                    .onTapGesture {
                        router.navigate(to: .forgotPasword)
                        print("Forgot password tapped")
                    }
            }
        }
}

