//
//  OTPModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 05/03/26.
//

import Foundation

struct VerifyOTPRequest: Codable {
    
    let userId: String
    let type: Int
    let otp: String
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case type
        case otp
    }
}
struct OTPVerifyResponse: Codable {
    let status: Int?
    let message: String?
    let data: OTPVerifyData?
}

struct OTPVerifyData: Codable {
    
    let id: String?
    let email: String?
    let firstName: String?
    let lastName: String?
    let accessToken: String?
    let refreshToken: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case firstName = "first_name"
        case lastName = "last_name"
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}
struct ResendOTPRequest: Codable {
    
    let userId: String
    let type: Int
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case type
    }
}
struct ResendOTPResponse: Codable {
    let status: Int?
    let message: String?
    let data: EmptyData?
}

struct EmptyData: Codable { }
