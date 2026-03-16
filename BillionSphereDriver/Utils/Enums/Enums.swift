//
//  Enums.swift
//  Subzillo
//
//  Created by KSMACMINI-019 on 17/09/25.
//

//enum Tab {
//    case home
//        case categories
//        case wishlist
//        case profile
//}

enum NavigationRoute {
    case splash
    case onboarding
    case login
    case signUp
    case createPasswordView
    case forgotPasword
    case otpView(email: String, mobile: String,inputType: LoginInputType)
    case successView
    case home
}

enum FocusPin {
    case  pinOne, pinTwo, pinThree, pinFour, pinFive, pinSix
}

enum ToVerify{
    case forgot, register, login, profile
}

enum MediaSource {
    case camera, library, document
}

// Social login type enum
enum loginType:Int,Codable {
    case google   = 1
    case apple    = 2
    case facebook = 3
}

enum loginCheckType: Int, Codable{
    case mobile   = 1
    case email    = 2
}

enum Segment {
    case first, second
}

