//
//  SwiftUIView.swift
//  Subzillo
//
//  Created by KSMACMINI-019 on 06/11/25.
//

import Foundation
import Combine

final class SessionManager: ObservableObject {
    static let shared = SessionManager()
//    @Published var loginData: LoginData?
//    @Published var registerData: RegistrationData?
//    private let key = "LoginSignupVerifyData"
//
//    init() {
//        // Restore from UserDefaults
//        if let data = UserDefaults.standard.data(forKey: key),
//           let decoded = try? JSONDecoder().decode(LoginData.self, from: data) {
//            self.loginData = decoded
//        }
//        
//        if let registerData = UserDefaults.standard.data(forKey: key),
//            let registerDecoded = try? JSONDecoder().decode(RegistrationData.self, from: registerData) {
//            self.registerData = registerDecoded
//        }
//    }
//
//    func saveLoginData(_ data: LoginData) {
//        loginData = data
//        if let encoded = try? JSONEncoder().encode(data) {
//            UserDefaults.standard.set(encoded, forKey: key)
//        }
//    }
//    func saveRegisterData(_ data: RegistrationData) {
//        registerData = data
//        if let encoded = try? JSONEncoder().encode(data) {
//            UserDefaults.standard.set(encoded, forKey: key)
//        }
//    }

//    func clearSession() {
//        loginData = nil
//        registerData = nil
//        Constants.resetDefaults()
//        UserDefaults.standard.removeObject(forKey: key)
//    }
}

