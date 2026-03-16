import SwiftUI

struct SignUpView: View {
    
    @EnvironmentObject var router: AppIntentRouter
    @StateObject private var viewModel = SignUpViewModel()
    @State private var keyboardHeight: CGFloat = 0
    // MARK: Form States
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var mobile = ""
    @State private var email = ""
    @State private var address = ""
    @State private var city = ""
    @State private var pinCode = ""
    @State private var state = ""
    @State private var sponsor = ""
    @State private var password = ""
    @State private var reEnterPassword = ""
    @State private var referenceCode: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedRefIndex: Int?
    // MARK: Dropdown States
    @State private var selectedCountry: CountryItem?
    @State private var selectedCountryCode: Int = 101
    @State private var selectedCategoryItem: DropdownItem?
    
    @State private var showCountrySheet = false
    @State private var showStateSheet = false
    @State private var showCategorySheet = false
    
    // MARK: Alert
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        ZStack {
            
            Image("Bg1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    signupCard
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 40)
            }
        }
        .onChange(of: viewModel.isRegister) { success in
            if success {
                router.navigate(to: .otpView(email: email, mobile: "\(selectedCountry?.dialingCode ?? "") \(mobile)", inputType: .email))
            }
        }
    }
}

// MARK: - Signup Card
extension SignUpView {
    
    var signupCard: some View {
        VStack(spacing: 16) {
            
            Image("singupText")
                .resizable()
                .scaledToFit()
                .frame(width: 280)
            
            formSection
        }
        .padding(25)
        .background(
            Image("SingupFeildsBg")
                .resizable()
                .scaledToFill()
        )
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.4), radius: 20, x: 0, y: 10)
    }
    
    var formSection: some View {
        VStack(spacing: 14) {
            nameSection
            mobileSection
            GlassTextField(title: "Email Id", required: true, text: $email)
            GlassTextField(title: "Address", required: true, text: $address)
            locationSection
            GlassTextField(title: "State", required: true, text: $state)
            categorySection
            passwordSection
            GlassTextField(title: "Sponsor Name", text: $sponsor)
            referenceSection
            nextButtonSection
            VStack(spacing: 2) {
                Text("By using Billion sphere, you agree to the")
                    .foregroundColor(.white)
                    .font(.appRegular(14))
                HStack(spacing: 4) {
                    Text("Terms")
                        .font(.appSemiBold(14))
                        .foregroundColor(.white)
                        .onTapGesture {
                            print("terms")
                        }
                    Text("and")
                        .foregroundColor(.white)
                        .font(.appRegular(14))
                    Text("Privacy Policy")
                        .font(.appSemiBold(14))
                        .foregroundColor(.white)
                        .onTapGesture {
                            print("privacy")
                        }
                }
            }
            .padding(.top, 10)
        }
    }
}

// MARK: - Sections

extension SignUpView {
    
    var nameSection: some View {
        HStack(spacing: 14) {
            GlassTextField(title: "First Name", required: true, text: $firstName)
            GlassTextField(title: "Last Name", required: true, text: $lastName)
        }
    }
    
    var mobileSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 2){
                Text("Mobile No")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.system(size: 13))
                Text("*")
                    .foregroundColor(.red)
            }
            HStack(spacing: 12) {
                
                Button {
                    viewModel.getCountryCode(input: DropdownRequest(type: 1))
                    showCountrySheet = true
                } label: {
                    dropdownUI(title: selectedCountry?.dialingCode ?? "+91")
                        .frame(height: 50)
                        .frame(minWidth: 70)
                        .fixedSize(horizontal: true, vertical: false)
                }
                
                TextField("9876543210", text: $mobile)
                    .keyboardType(.numberPad)
                    .onChange(of: mobile) { value in
                        mobile = String(value.filter { $0.isNumber }.prefix(10))
                    }
                    .foregroundColor(.white)
                    .padding()
                    .frame(height: 50)
                    .frame(maxWidth: .infinity)
                    .background(fieldBackground)
            }
        }
        .sheet(isPresented: $showCountrySheet) {
            CountryPickerSheet(
                title: "Select Country Code",
                countries: viewModel.countryItemRespponse?.data ?? [],
                selectedCountry: $selectedCountry
            )
        }
    }
    
    var locationSection: some View {
        HStack(spacing: 14) {
            GlassTextField(title: "City", required: true, text: $city)
            GlassTextField(title: "Pin code", required: true, isNumeric: true, maxLength: 6, text: $pinCode)
        }
    }
    
//    var stateSection: some View {
//        VStack(alignment: .leading, spacing: 6) {
//            
//            HStack(spacing: 2){
//                Text("State")
//                    .foregroundColor(.white.opacity(0.85))
//                    .font(.appRegular(13))
//                Text("*")
//                    .foregroundColor(.red)
//            }
//            
//            Button {
//                viewModel.getCountryCode(input: DropdownRequest(type: 2))
//                showStateSheet = true
//            } label: {
//                dropdownUI(title: selectedStateItem?.countryName ?? "Select State")
//            }
//        }
//        .sheet(isPresented: $showStateSheet) {
//            CountryPickerSheet(
//                title: "Select State",
//                countries: viewModel.dropdownResponse?.data ?? [],
//                selectedCountry: $selectedStateItem
//            )
//        }
//    }
    
    var categorySection: some View {
        VStack(alignment: .leading, spacing: 6) {
            
//            Text("Category *")
//                .foregroundColor(.white.opacity(0.85))
//                .font(.system(size: 13))
            HStack(spacing: 2){
                Text("Category")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.appRegular(13))
                Text("*")
                    .foregroundColor(.red)
            }
            
            Button {
                viewModel.getDropDownData(input: DropdownRequest(type: 2))
                showCategorySheet = true
            } label: {
                dropdownUI(title: selectedCategoryItem?.title ?? "Select Category")
            }
        }
        .sheet(isPresented: $showCategorySheet) {
            CatogryPickerSheet(
                title: "Select Category",
                catogories: viewModel.dropdownResponse?.data ?? [],
                selectedCatogry: $selectedCategoryItem
            )
        }
    }
    
    var passwordSection: some View {
        VStack(spacing: 14) {
            GlassTextField(title: "Password", required: true, isSecure: true, text: $password)
            GlassTextField(title: "Re-enter Password", required: true, isSecure: true, text: $reEnterPassword)
        }
    }
    var referenceSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            Text("Reference Code")
                .foregroundColor(.white.opacity(0.85))
                .font(.appRegular(13))
            
            HStack(spacing: 8) {
                ForEach(0..<6, id: \.self) { index in
                    
                    TextField("", text: $referenceCode[index])
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .medium))
                        .frame(width: 45, height: 45)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white.opacity(0.08))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(
                                    focusedRefIndex == index
                                    ? Color.white
                                    : Color.white.opacity(0.4),
                                    lineWidth: 1
                                )
                        )
                        .focused($focusedRefIndex, equals: index)
                        .onChange(of: referenceCode[index]) { newValue in
                            
                            let filtered = newValue.filter { $0.isNumber }
                            
                            // ✅ Handle paste
                            if filtered.count > 1 {
                                let digits = Array(filtered.prefix(6))
                                for i in 0..<digits.count {
                                    referenceCode[i] = String(digits[i])
                                }
                                focusedRefIndex = digits.count < 6 ? digits.count : nil
                                return
                            }
                            
                            referenceCode[index] = filtered
                            
                            // ✅ Move forward
                            if filtered.count == 1 {
                                if index < 5 {
                                    focusedRefIndex = index + 1
                                } else {
                                    focusedRefIndex = nil
                                }
                            }
                            
                            // ✅ Move backward
                            if filtered.isEmpty {
                                if index > 0 {
                                    focusedRefIndex = index - 1
                                }
                            }
                        }
                }
            }
        }
     
    }
    
    
    var nextButtonSection: some View {
        Button {
            validateForm()
        } label: {
            Text("Next")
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
}

// MARK: - Helpers

extension SignUpView {
    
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
    
    func validateForm() {
        self.selectedCountryCode = selectedCountry?.id ?? 0
        // Basic Validation
        if firstName.isEmpty { return showError("First Name is required") }
        if lastName.isEmpty { return showError("Last Name is required") }
        if !isValidIndianPhone(mobile) { return showError("Enter valid mobile number") }
        if !isValidEmail(email) { return showError("Enter valid email") }
        if address.isEmpty { return showError("Address required") }
        if city.isEmpty { return showError("City required") }
        if pinCode.count != 6 { return showError("Invalid Pin Code") }
        if selectedCountryCode == nil { return showError("Select Country Code") }
        if state.isEmpty  { return showError("State is Required") }
        if selectedCategoryItem == nil { return showError("Select Category") }
        if password.isEmpty { return showError("Enter Password") }
        if password != reEnterPassword { return showError("Passwords do not match") }

        // Join Reference Code
        let fullReferenceCode = referenceCode.joined()
        
        // Print All Details
        print("\n========== SIGNUP DETAILS ==========")
        
        print("First Name: \(firstName)")
        print("Last Name: \(lastName)")
        
        print("Country Code ID: \(selectedCountry?.id ?? 0)")
        print("Country Code Title: \(selectedCountry?.id ?? 0)")
        
        print("Mobile Number: \(mobile)")
        print("Full Mobile Number: \(selectedCountry?.id ?? 0) \(mobile)")
        
        print("Email: \(email)")
        print("Address: \(address)")
        print("City: \(city)")
        print("Pin Code: \(pinCode)")
        print("State Title: \(state)")
        
        print("Category ID: \(selectedCategoryItem?.id ?? 0)")
        print("Category Title: \(selectedCategoryItem?.id ?? 0)")
        
        print("Sponsor: \(sponsor)")
        
        print("Reference Code: \(fullReferenceCode)")
        
        print("Password: \(password)")
        
        print("====================================\n")
        
        let request = SignUpRequest(
            firstName: firstName,
            lastName: lastName,
            countryId: 101,
            mobileNumber: mobile,
            emailId: email,
            address: address,
            city: city,
            pinCode: pinCode,
            state: state,
            multiRoleIds: selectedCategoryItem?.id ?? 0,
            sponserName: sponsor,
            referenceCode: fullReferenceCode,
            password: password,
            platform: "2",
            deviceId: UserDefaults.standard.string(forKey: "APNSToken") ?? "",
            deviceUniqueId: Constants.getUniqueDeviceIdentifier(),
            deviceDetails: "\(Constants.deviceName) \(Constants.deviceModel) \(Constants.systemName) \(Constants.systemVersion)"
        )

        // Call API
        viewModel.signUp(input: request)
    }
    
    func showError(_ message: String) {
        alertMessage = message
        showAlert = true
    }
    
    func isValidEmail(_ email: String) -> Bool {
        NSPredicate(format: "SELF MATCHES %@",
                    "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}")
        .evaluate(with: email)
    }
    
    func isValidIndianPhone(_ phone: String) -> Bool {
        NSPredicate(format: "SELF MATCHES %@", "^[6-9]\\d{9}$")
            .evaluate(with: phone)
    }
}
struct GlassTextField: View {
    
    var title: String
    var required: Bool = false
    var placeholder: String = ""
    var isNumeric: Bool = false
    var maxLength: Int? = nil
    var isSecure: Bool = false   // 👈 NEW
    
    @Binding var text: String
    @State private var showPassword: Bool = false   // 👈 NEW
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            HStack(spacing: 2) {
                Text(title)
                    .foregroundColor(.white.opacity(0.85))
                    .font(.appRegular(13))
                
                if required {
                    Text("*")
                        .foregroundColor(.red)
                }
            }
            
            HStack {
                
                Group {
                    if isSecure && !showPassword {
                        SecureField(placeholder, text: $text)
                    } else {
                        TextField(placeholder, text: $text)
                    }
                }
                .keyboardType(isNumeric ? .numberPad : .default)
                .onChange(of: text) { newValue in
                    
                    var filtered = newValue
                    
                    if isNumeric {
                        filtered = newValue.filter { $0.isNumber }
                    }
                    
                    if let maxLength = maxLength, filtered.count > maxLength {
                        filtered = String(filtered.prefix(maxLength))
                    }
                    
                    text = filtered
                }
                .foregroundColor(.white)
                
                // 👁 Suffix Eye Icon
                if isSecure {
                    Button {
                        showPassword.toggle()
                    } label: {
                        Image(showPassword ? "openEye" : "closedEye")
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.35), lineWidth: 1)
            )
        }
        .frame(maxWidth: .infinity)
    }
}
struct GlassDropdown: View {
    
    var title: String
    var options: [String]
    var required: Bool = false
    
    
    @Binding var selectedValue: String
    @State private var showSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            HStack(spacing: 2) {
                Text(title)
                    .foregroundColor(.white.opacity(0.85))
                    .font(.system(size: 13))
                
                if required {
                    Text("*")
                        .foregroundColor(.red)
                }
            }
            
            Button {
                showSheet = true
            } label: {
                HStack {
                    Text(selectedValue.isEmpty ? "Select" : selectedValue)
                        .foregroundColor(selectedValue.isEmpty ? .white.opacity(0.6) : .white)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.down")
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.08))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.35), lineWidth: 1)
                )
            }
        }
        .sheet(isPresented: $showSheet) {
            BottomSheetPicker(
                title: title,
                options: options,
                selectedValue: $selectedValue
            )
//            .presentationDetents([.medium])
        }
    }
}

struct BottomSheetPicker: View {
    
    var title: String
    var options: [String]
    
    @Binding var selectedValue: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List(options, id: \.self) { option in
                Button {
                    selectedValue = option
                    dismiss()   // 👈 auto close
                } label: {
                    HStack {
                        Text(option)
                        
                        Spacer()
                        
                       
                    }
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
// MARK: Keyboard Observer
extension SignUpView {
    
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

struct SocialButton: View {
    
    var icon: String
    
    var body: some View {
        RoundedRectangle(cornerRadius: 14)
            .fill(Color.white.opacity(0.08))
            .overlay(
                Image(systemName: icon)
                    .foregroundColor(.white)
                    .font(.system(size: 22))
            )
            .frame(width: 60, height: 60)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
            )
    }
}

struct CountryCode: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let code: String
    let flag: String
}
struct CountryPickerSheet: View {
    
    var title: String
    var countries: [CountryItem]
    
    @Binding var selectedCountry: CountryItem?
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            
            List(countries) { country in
                
                Button {
                    selectedCountry = country
                    dismiss()
                } label: {
                    
                    HStack(spacing: 12) {
                        
                        Text(country.emoji ?? "")
                        Text("(\(country.dialingCode ?? ""))")
                            .font(.appRegular(16))
                            .foregroundColor(.gray)
                            
                            Text(country.countryName ?? "")
                                .font(.appRegular(16))
                                .foregroundColor(.black)
                        
                        Spacer()
                    }
                }
            }
            
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
struct CatogryPickerSheet: View {
    
    var title: String
    var catogories: [DropdownItem]
    
    @Binding var selectedCatogry: DropdownItem?
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            
            List(catogories) { catogory in
                
                Button {
                    selectedCatogry = catogory
                    dismiss()
                } label: {
                    
                    HStack(spacing: 12) {
                        
                        Text(catogory.title)
                            .font(.appRegular(16))
                            .foregroundColor(.black)
                        
                        Spacer()
                    }
                }
            }
            
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
