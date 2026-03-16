//
//  SignUpValidations.swift
//  Subzillo
//
//  Created by KSMACMINI-019 on 23/09/25.
//

import Foundation

@available(iOS 16, *)
struct LoginSignupValidations {
    
    //MARK: - SignUp
    func validateSignup(input: RegisterRequest) -> String? {
        if input.fullName.trimmed.isEmpty{
            return "Please enter your full name"
        }
        if input.fullName.trimmed.count < 3 {
            return "Full name must be at least 3 characters"
        }
        if !Validations().isValidName(input.fullName.trimmed){
            return "Enter a valid name"
        }
//        if input.email.trimmed.isEmpty{
//            return "Please enter email"
//        }
        if !input.email.trimmed.isEmpty && !Validations().isValidEmail(input.email.trimmed) {
            return "Enter a valid email address"
        }
        if !input.phoneNumber.trimmed.isEmpty && !Validations().isValidMobile(input.phoneNumber.trimmed){
            return "Enter a valid phone number"
        }
        return nil // All validations passed
    }
    
    //MARK: - Verify OTP
    func validateVerifyOtp(otp: String) -> String? {
        if otp.isEmpty || otp.count != 6{
            return "Please enter OTP"
        }
        return nil
    }
    
    //MARK: - Login
    func validateLogin(input: checkLoginRequest) -> String? {
        if input.loginType == 1{
            if input.phoneNumber.trimmed.isEmpty || !Validations().isValidMobile(input.phoneNumber.trimmed){
                return "Enter a valid phone number"
            }
        }else{
            if input.email.trimmed.isEmpty {
                return "Email is required"
            }else if !Validations().isValidEmail(input.email.trimmed){
                return "Enter valid email"
            }
        }
        return nil
    }
    
    //MARK: - Onboarding
//    func validateOnboarding(input: UpdateOnboardingRequest) -> String? {
//        if input.noofSubscriptions == 0 || input.averageMonthlySpend == 0{
//            return "Please answer all questions"
//        }
//        return nil
//    }
    
    //MARK: - Forgot Password
    func validateForgotPassword(username: String) -> String? {
        if username.trimmed.isEmpty{
            return "Please enter username"
        }
        if username.trimmed.count < 3 {
            return "Username must be at least 3 characters"
        }
        return nil // All validations passed
    }
    
    //MARK: - Reset Password
    func validateResetPassword(password: String, confirmPassword: String) -> String? {
        if password.trimmed.isEmpty{
            return "Please enter password"
        }
        if !Validations().isValidPassword(password.trimmed) {
            return "Please enter valid password"
        }
        if confirmPassword.trimmed.isEmpty{
            return "Please enter confirm password"
        }
        if password.trimmed != confirmPassword.trimmed {
            return "Password and confirm password should be same"
        }
        return nil // All validations passed
    }
}
public struct RegisterRequest: Codable {
  let userId                 : String
  let fullName               : String
  let email                  : String
  let countryCode            : String
  let phoneNumber            : String
}

public struct RegisterResponse: Codable {
    var message : String?
    var data    : RegisterResponseData?
}

public struct RegisterResponseData: Codable {
  var status                    : Int?
  public init(
    status                      : Int? = nil
  ) {
    self.status                 = status
  }
}

public struct SendMergeOtpRequest: Codable {
    let mergeLoginType          : Int
    let email                   : String
    let countryCode             : String
    let phoneNumber             : String
}
@available(iOS 16, *)
public struct checkLoginRequest: Codable {
    let loginType       : Int
    let email           : String
    let phoneNumber     : String
    let countryCode     : String
    var platform        : Int = Constants.platform
    let deviceId        : String
    var uniqueId        : String = UUID().uuidString
    var pushMode        : Int = Constants.shared.pushMode
}

public struct SLoginResponse: Codable {
    var message : String?
    var data    : LoginResponseData?
}

public struct LoginResponseData: Codable {
    var userId                      : String?
    var fullName                    : String?
    var isNewUser                   : Bool?
    var signupCompleted             : Bool?
    var accessToken                 : String?
    var refreshToken                : String?
    public init(
        userId          : String? = nil,
        fullName        : String? = nil,
        isNewUser       : Bool? = nil,
        signupCompleted : Bool? = nil,
        accessToken     : String? = nil,
        refreshToken    : String? = nil
    ) {
        self.userId                     = userId
        self.fullName                   = fullName
        self.isNewUser                  = isNewUser
        self.signupCompleted            = signupCompleted
        self.accessToken                = accessToken
        self.refreshToken               = refreshToken
    }
}

public struct LogoutRequest: Codable {
    let userId : String
}

// Social login model
struct SocialLoginModel:Codable{
    var id            : String?     = nil
    var loginType     : loginType?  = nil
    var fullName      : String?     = nil
    var emailAddress  : String?     = nil
    var mobileNumber  : String?     = nil
}

@available(iOS 16, *)
public struct SocialLoginRequest: Codable {
    let socialId     : String
    var authProvider : loginType?  = nil
    let email        : String
    let fullName     : String
    let username     : String
    var platform     : Int = Constants.platform
    let deviceId     : String
    var uniqueId     : String = UUID().uuidString
}
