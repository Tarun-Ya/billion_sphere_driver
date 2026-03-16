import SwiftUI

struct ForgotPasswordView: View {
    @EnvironmentObject var router: AppIntentRouter
    @State private var input = ""
    @State private var showOTPSection = false
    @State private var otp: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedIndex: Int?
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var timerCount = 59
    @State private var timerRunning = false
    @State private var timer: Timer?
    @State private var inputText = ""
    @State private var selectedCountry: CountryItem?
       @State private var inputType: LoginInputType = .email
       @State private var selectedCountryCode = "+91"
    @State private var showCountrySheet = false
    @FocusState private var isInputFocused: Bool
    @StateObject private var viewModel = SignUpViewModel()
    @StateObject private var vm = OTPViewModel()
    @StateObject private var fvm = ForgotPasswordViewModel()
    var body: some View {
        ZStack {
            
            Image("Bg1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                cardView
                
                Spacer()
                
                termsView
                    .padding(.bottom, 100)
            }
            .padding(.horizontal, 20)
        }
        .onChange(of: vm.isSuccess) { success in
            if success {
                router.navigate(to: .createPasswordView)
            }
        }
    }
    
    // MARK: Card View
    var cardView: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Image("forgotPasswordText")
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
            
            // OTP Section
            if showOTPSection {
                
                Text("Enter OTP")
                    .foregroundColor(.white)
                    .font(.appSemiBold(14))
                
                HStack(spacing: 12) {
                    ForEach(0..<6) { index in
                        OTPDigitField(
                            text: $otp[index],
                            index: index,
                            otp: $otp,
                            focusedIndex: $focusedIndex
                        )
                    }
                }
                
                HStack(alignment: .center) {
                    Text("Didn’t receive code?")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.system(size: 13))
                    
//                    Spacer()
                    
                    if timerRunning {
                        Text("Resend in \(timerCount)s")
                            .foregroundColor(.gray)
                            .font(.system(size: 13))
                    } else {
                        Button("Resend OTP") {
                            resendOTP()
                        }
                        .foregroundColor(.white)
                        .font(.system(size: 13))
                    }
                }
            }
            
            Button(action: {
                handleNext()
            }) {
                Text(showOTPSection ? "Verify OTP" : "Next")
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
                Button("OK", role: .cancel) {}
            }
            
        }
        .padding(25)
        .background(
            Image("createPasswordFeildsBg")
                .resizable()
                .scaledToFill()
        )
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
    }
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
    // MARK: Terms View
    var termsView: some View {
        VStack(spacing: 0) {
            Text("By using Billion sphere, you agree to the")
                .foregroundColor(.white)
                .font(.appRegular(14))
            
            HStack {
                Text("Terms")
                    .foregroundColor(.white)
                Text("and")
                    .foregroundColor(.white)
                Text("Privacy Policy")
                    .foregroundColor(.white)
            }
        }
    }
    
    // MARK: Actions
    
    func handleNext() {
        
        if !showOTPSection {
            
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
            
            showOTPSection = true
            startTimer()
            let request = ForgotPasswordRequest(emailId: inputType == .email ? inputText : nil, mobileNumber: inputType == .phone ? inputText : nil, type: inputType == .email ? 1 : 2)
            fvm.forgotPassword(input: request)
            
        } else {
            
            let enteredOTP = otp.joined()
            
            if enteredOTP.count != 6 {
                showError("Please enter valid 6-digit OTP.")
                return
            }
            
            guard let userId = UserDefaults.standard.string(forKey: Constants.userId) else {
                showError("User ID not found")
                return
            }
            
            let request = VerifyOTPRequest(
                userId: userId,
                type: inputType == .email ? 1 : 2,
                otp: enteredOTP
            )
            
            vm.verifyOtp(input: request)
        }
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
    func resendOTP() {
        guard let userId = UserDefaults.standard.string(forKey: Constants.userId) else {
            showError("User ID not found")
            return
        }
        
        let request = ResendOTPRequest(
            userId: userId,
            type: inputType == .email ? 1 : 2,
        )
        vm.resendOTP(input: request)
        
        print("OTP Resent")
    }
    
    func startTimer() {
        timerCount = 59
        timerRunning = true
        
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timerCount > 0 {
                timerCount -= 1
            } else {
                timerRunning = false
                timer?.invalidate()
            }
        }
    }
    
    func showError(_ message: String) {
        alertMessage = message
        showAlert = true
    }
}


// MARK: OTP TextField
struct OTPDigitField: View {
    
    @Binding var text: String
    var index: Int
    @Binding var otp: [String]
    @FocusState.Binding var focusedIndex: Int?
    
    var body: some View {
        TextField("", text: $text)
            .keyboardType(.numberPad)
            .multilineTextAlignment(.center)
            .frame(width: 45, height: 50)
            .background(Color.white.opacity(0.08))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.white.opacity(0.4), lineWidth: 1)
            )
            .foregroundColor(.white)
            .focused($focusedIndex, equals: index)
            .onChange(of: text) { newValue in
                            
                            let filtered = newValue.filter { $0.isLetter || $0.isNumber }
                            
                            // Handle paste
                            if filtered.count > 1 {
                                
                                let values = Array(filtered.prefix(6))
                                
                                for i in 0..<values.count {
                                    otp[i] = String(values[i])
                                }
                                
                                focusedIndex = values.count < 6 ? values.count : nil
                                return
                            }
                            
                            text = String(filtered.prefix(1))
                            
                            // Move forward
                            if !text.isEmpty {
                                if index < 5 {
                                    focusedIndex = index + 1
                                }
                            }
                            
                            // Move backward on delete
                            if text.isEmpty {
                                if index > 0 {
                                    focusedIndex = index - 1
                                }
                            }
                        }
                }
            }

