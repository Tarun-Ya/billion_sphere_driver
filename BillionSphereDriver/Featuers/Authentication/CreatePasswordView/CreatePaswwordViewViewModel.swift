//
//  SignUpViewModel.swift
//  EightBillionShpere
//
//  Created by FRELENZ on 02/03/26.
//

import Foundation
import Combine
import SwiftUI
import SwiftUI
class CreatePaswwordViewViewModel: ObservableObject {
    
    private var subscriptions           = Set<AnyCancellable>()
    var apiReference                    = NetworkRequest.shared
    @Published var updatePasswordResponse: UpdatePasswordResponse?
    @Published var dropdownResponse        : DropdownResponse?
    @Published var signUpResponse        : SignUpResponse?
    @Published var isSuccess: Bool = false
    @Published var isRegister: Bool = false
    @Published var isLoading            : Bool = false
    private let router                  : AppIntentRouter
    private let sessionManager          : SessionManager

    init(router: AppIntentRouter = .shared,sessionManager: SessionManager = .shared) {
        self.router = router
        self.sessionManager = sessionManager
    }

    func resetPassword(input: UpdatePasswordRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.forgotPassword, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: UpdatePasswordResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.forgotPassword)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                           ToastManager.shared.showToast(message: response.message ?? "")
                           self.updatePasswordResponse = response
                self.isSuccess = true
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
