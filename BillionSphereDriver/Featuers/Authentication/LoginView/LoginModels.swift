import Foundation

struct LoginRequest: Codable {
    
    let userIdentifier: String?
    let type: Int?
    let password: String?
    let platform: String?
    let multiRoleIds: Int?
    let deviceId: String?
    let deviceUniqueId: String?
    let deviceDetails: String?
    
    enum CodingKeys: String, CodingKey {
        case userIdentifier = "user_identifier"
        case type
        case password
        case platform
        case multiRoleIds = "multi_role_ids"
        case deviceId = "device_id"
        case deviceUniqueId = "device_unique_id"
        case deviceDetails = "device_details"
    }
}

struct LoginResponse: Codable {
    
    let status: Int?
    let message: String?
    let data: LoginUserData?
}

struct LoginUserData: Codable {
    
    let id: String?
    let email: String?
    let isApproval: Int?
    let name: String?
    let countryId: Int?
    let contactNumber: String?
    let roleId: Int?
    let accountStatus: Int?
    let mobileVerified: Int?
    let emailVerified: Int?
    let accessToken: String?
    let refreshToken: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case isApproval = "is_approval"
        case name
        case countryId = "country_id"
        case contactNumber = "contact_number"
        case roleId = "role_id"
        case accountStatus = "account_status"
        case mobileVerified = "mobile_verified"
        case emailVerified = "email_verified"
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}
