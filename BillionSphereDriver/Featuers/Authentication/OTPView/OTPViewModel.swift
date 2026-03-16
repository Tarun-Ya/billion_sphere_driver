//
//  SignUpViewModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 02/03/26.
//

import Foundation
import Combine
import SwiftUI
class OTPViewModel: ObservableObject {
    
    private var subscriptions           = Set<AnyCancellable>()
    var apiReference                    = NetworkRequest.shared
    @Published var oTPVerifyResponse        : OTPVerifyResponse?
    @Published var resendOTPResponse        : ResendOTPResponse?
    @Published var isSuccess: Bool = false
    @Published var isResendSuccess: Bool = false
    @Published var isLoading            : Bool = false
    private let router                  : AppIntentRouter
    private let sessionManager          : SessionManager

    init(router: AppIntentRouter = .shared,sessionManager: SessionManager = .shared) {
        self.router = router
        self.sessionManager = sessionManager
    }
  
    func verifyOtp(input: VerifyOTPRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.verifyOtp, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: OTPVerifyResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.verifyOtp)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                           ToastManager.shared.showToast(message: response.message ?? "")
                Constants.saveDefaults(value: response.data?.id, key: Constants.userId)
                Constants.saveDefaults(value: response.data?.accessToken, key: Constants.authKey)
                Constants.saveDefaults(value: response.data?.refreshToken, key: Constants.refreshKey)
                           self.oTPVerifyResponse = response
                           
                           if response.status == 1 {
                               self.isSuccess = true
                           }
            }
            .store(in: &self.subscriptions)
        } else {
            // Fallback on earlier versions
        }
    }
    func resendOTP(input: ResendOTPRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.resendOtp, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: ResendOTPResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.resendOtp)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                           ToastManager.shared.showToast(message: response.message ?? "")
                           self.resendOTPResponse = response
                           
                           if response.status == 1 {
                               self.isResendSuccess = true
                           }
            }
            .store(in: &self.subscriptions)
        } else {
            // Fallback on earlier versions
        }
    }
    func handleError(_ apiError: APIError, endPoint : APIEndpoint) {
        print("API Error : \(endPoint) - \(apiError.localizedDescription)")
    }
}
