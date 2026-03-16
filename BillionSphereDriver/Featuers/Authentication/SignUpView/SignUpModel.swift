//
//  SignUpModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 02/03/26.
//

import Foundation
struct DropdownRequest: Codable {
    let type: Int?
}
struct CountryItemResponse: Codable {
    let status: Int?
    let message: String?
    let data: [CountryItem]?
}

struct CountryItem: Codable, Identifiable, Hashable {
    
    let id: Int?
    let countryName: String?
    let countryCode: String?
    let dialingCode: String?
    let currency: String?
    let currencyName: String?
    let currencySymbol: String?
    let emoji: String?
    let flag: String?
    let createdAt: String?
    let updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case countryName = "country_name"
        case countryCode = "country_code"
        case dialingCode = "dialing_code"
        case currency
        case currencyName = "currency_name"
        case currencySymbol = "currency_symbol"
        case emoji
        case flag
        case createdAt
        case updatedAt
    }
}

struct DropdownResponse: Codable {
    let status: Int
    let message: String
    let data: [DropdownItem]
}

struct DropdownItem: Codable, Identifiable, Hashable {
    
    let id: Int
    let title: String
    let typeId: Int
    let status: Int
    let createdAt: String
    let updatedAt: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case typeId = "type_id"
        case status
        case createdAt
        case updatedAt
    }
}

struct SignUpRequest: Codable {
    
    let firstName: String
    let lastName: String
    let countryId: Int
    let mobileNumber: String
    let emailId: String
    let address: String
    let city: String
    let pinCode: String
    let state: String
    let multiRoleIds: Int
    let sponserName: String
    let referenceCode: String
    let password: String
    let platform: String
    let deviceId: String
    let deviceUniqueId: String
    let deviceDetails: String
    
    enum CodingKeys: String, CodingKey {
        case firstName = "first_name"
        case lastName = "last_name"
        case countryId = "country_id"
        case mobileNumber = "mobile_number"
        case emailId = "email_id"
        case address
        case city
        case pinCode = "pin_code"
        case state
        case multiRoleIds = "multi_role_ids"
        case sponserName = "sponser_name"
        case referenceCode = "reference_code"
        case password
        case platform
        case deviceId = "device_id"
        case deviceUniqueId = "device_unique_id"
        case deviceDetails = "device_details"
    }
}
struct SignUpResponse: Codable {
    let status: Int?
    let message: String?
    let data: SignUpUserData?
}
struct SignUpUserData: Codable {
    
    let id: String?
    let email: String?
    let isApproval: Int?
    let name: String?
    let contactNumber: String?
    let accessToken: String?
    let refreshToken: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case isApproval = "is_approval"
        case name
        case contactNumber = "contact_number"
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}
