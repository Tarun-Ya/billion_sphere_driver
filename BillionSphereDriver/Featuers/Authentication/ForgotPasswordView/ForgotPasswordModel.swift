//
//  ForgotPasswordModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 05/03/26.
//

import Foundation
struct ForgotPasswordRequest: Codable {
    
    var emailId: String? = nil
    var mobileNumber: String? = nil
    var type: Int? = nil
    
    enum CodingKeys: String, CodingKey {
        case emailId = "email_id"
        case mobileNumber = "mobile_number"
        case type
    }
}
struct ForgotPasswordResponse: Codable {
    
    let status: Int?
    let message: String?
    let data: ForgotPasswordData?
}

struct ForgotPasswordData: Codable {
    
    let userId: String?
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
    }
}
