//
//  CreatePasswordViewModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 06/03/26.
//

import Foundation

struct UpdatePasswordRequest: Codable {
    let userId: String
    let password: String
    
    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case password
    }
}
struct UpdatePasswordResponse: Codable {
    let status: Int
    let message: String
}
