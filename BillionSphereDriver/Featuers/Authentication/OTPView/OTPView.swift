import SwiftUI

struct OTPView: View {
    @EnvironmentObject var router: AppIntentRouter
    @StateObject private var viewModel = OTPViewModel()
    @State private var input = ""
    @State private var showOTPSection = false
    
    @State private var otp: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedIndex: Int?
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var timerCount = 59
    @State private var timerRunning = false
    @State private var timer: Timer?
    @State var inputType: LoginInputType = .email
    var email: String = ""
    var mobile: String = ""
    var bothAreNotVerifired : Bool = false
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
        .onAppear {
            startTimer()
            focusedIndex = 0
        }
        .onChange(of: viewModel.isSuccess) { success in
            if success {
                if inputType == .email {
                    viewModel.isSuccess = false
                    // Clear OTP fields
                    otp = Array(repeating: "", count: 6)
                    focusedIndex = 0
                    
                    // Change verification type
                    inputType = .phone
                    
                    startTimer()
                    
                } else {
                    router.navigate(to: .successView)
                }
            }
        }
        .onChange(of: viewModel.isResendSuccess) { success in
            if success {
                startTimer()
            }
        }
    }
    
    // MARK: Card View
    var cardView: some View {
        VStack(alignment: .leading) {
            Text("Verification Code")
                .foregroundColor(.white)
                .font(.appBold(28))
                .padding(.top, 10)
            Text("Please type the verification code sent to ")
                .foregroundColor(.white)
                .font(.appSemiBold(14))
                .padding(.top, 8)
            Text(inputType == .email ? "\(email)" : "\(mobile)")
                .foregroundColor(.white)
                .font(.appBold(14))
                Text("Enter OTP")
                    .foregroundColor(.white)
                    .font(.appSemiBold(14))
                    .padding(.top,15)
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
                .padding(.top, 8)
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
                .padding(.top,15)
            
            Button(action: {
                handleNext()
            }) {
                Text("Verify OTP")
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
        
        viewModel.verifyOtp(input: request)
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
        viewModel.resendOTP(input: request)
        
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




#Preview {
    OTPView()
}
