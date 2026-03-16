import Foundation
import UIKit
import Combine


let environment: URLType = .dev
var baseurl: URL {
    switch environment {
    case .dev:
      return URL(string: "https://bs.frelenz.tech/api/auth/")!
    case .alpha:
      return URL(string: "https://bs.frelenz.tech/api/auth/")!
    case .local:
      return URL(string: "http://10.1.10.80:3000/user/")!
    case .beta:
      return URL(string: "https://rajakirani.com/api/user/")!
    }
  }
var baseUrlForLoadService: URL {
    switch environment {
    case .dev:
      return URL(string: "https://www.nscompaniesgrouptraining.website/auth/workservices/")!
    case .alpha:
      return URL(string: " https://www.nscompaniesgrouptraining/api/auth/")!
    case .local:
      return URL(string: "http://10.1.10.80:3000/user/")!
    case .beta:
      return URL(string: "https://rajakirani.com/api/user/")!
    }
  }
let defaultAuthKey  = "safpkshdpfuiabsipue23gt7843094023948ryt7jduieg2rfg"


enum URLType: Int {
  case dev
  case beta
  case local
  case alpha
}

enum HTTPMethod: String {
    case GET, POST, PUT, DELETE, PATCH
}

enum APIEndpoint: String {
    case dropDown                     = "dropdowns"
    case login = "login"
    case register                  = "register"
    case logout                    = "logout"
    case forgotPassword            = "forgot-password"
    case resetPassword             = "resetPassword"
    case verifyOtp                      = "verify-otp"
    case approvalStatus            = "approvalStatus"
    case getUserWorkStatus         = "getUserWorkStatus"
    case digitalVisitingCard       = "digitalVisitingCard"
    case getServicesLists          = "getServicesLists"
    case sendMessage               = "sendMessage"
    case getWorkNavLinks           = "getWorkNavLinks"
    case getCustomerWorkOrderDetails = "getCustomerWorkOrderDetails"
    case getCustomerInvoiceDetails   = "getCustomerInvoiceDetails"
    case uploadPaymentDoc            = "uploadPaymentDoc"
    case getUploadPaymentDocuments   = "getUploadPaymentDocuments"
    case deletePaymentDoc            = "deletePaymentDoc"
    case getPaymentApprovedList      = "getPaymentApprovedList"
    case getWorkSteps                = "getWorkSteps"
    case getDocumentSection          = "getDocumentSection"
    case storeDocumentSection        = "storeDocumentSection"
    case getConversationDocuments    = "getConversationDocuments"
    case getDeliveryDocuments        = "getDeliveryDocuments"
    case getComplianceCategory       = "getComplianceCategory"
    case getComplianceRequirement    = "getComplianceRequirement"
    case getMyProfileDetails         = "getMyProfileDetails"
    case changePassword              = "changePassword"
    case deleteAccount               = "deleteAccount"
    case getRoleSwitchAccount        = "getRoleSwitchAccount"
    case switchAccount               = "switchAccount"
    case getCustomerGroupUsers       = "getCustomerGroupUsers"
    case getYoutubeLinks             = "getYoutubeLinks"
    case getContactList              = "getContactList"
    case resendOtp                      = "/resend-otp"
    case registration                   = "/completeRegistration"
    case getCurrencies                  = "/getCurrencies"
    case getCountryCodes                = "/getCountryCodes"
    case regenerateAccessToken          = "refresh-token"
    case updateOnboarding               = "/updateOnboarding"
    case sendMergeOtp                   = "/sendMergeOtp"

    case voiceSubscription              = "/voiceSubscription"
    case addSubscription                = "/addSubscription"
    case updateUserInfo                 = "/updateUserInfo"
    case updatePassword                 = "/updatePassword"
    case updateProfileImage             = "/updateProfileImage"
    case imageSubscription              = "/imageSubscription"
    case socialLogin                    = "/socialLogin"
    case getCategories                  = "/getCategories"
}

@available(iOS 16, *)
var authKey: String {
    get {
        return "Bearer \(KeychainHelper.read(account: Constants.authKey) ?? "")"
    }
}
