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
class LoginViewModel: ObservableObject {
    
    private var subscriptions           = Set<AnyCancellable>()
    var apiReference                    = NetworkRequest.shared
    @Published var dropdownResponse        : DropdownResponse?
    @Published var loginResponse        : LoginResponse?
    @Published var isSuccess: Bool = false
    @Published var isLoading            : Bool = false
    private let router                  : AppIntentRouter
    private let sessionManager          : SessionManager

    init(router: AppIntentRouter = .shared,sessionManager: SessionManager = .shared) {
        self.router = router
        self.sessionManager = sessionManager
    }
  
    func login(input: LoginRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.login, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: LoginResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.login)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                           ToastManager.shared.showToast(message: response.message ?? "")
                           
                           self.loginResponse = response
                           
                           if response.status == 1 {
                               self.isSuccess = true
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
