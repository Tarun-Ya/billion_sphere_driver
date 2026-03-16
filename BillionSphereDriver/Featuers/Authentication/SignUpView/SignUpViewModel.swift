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
class SignUpViewModel: ObservableObject {
    
    private var subscriptions           = Set<AnyCancellable>()
    var apiReference                    = NetworkRequest.shared
    @Published var countryItemRespponse: CountryItemResponse?
    @Published var dropdownResponse        : DropdownResponse?
    @Published var signUpResponse        : SignUpResponse?
    @Published var dashboardItems: [DropdownItem] = []
    @Published var isSuccess: Bool = false
    @Published var isRegister: Bool = false
    @Published var isLoading            : Bool = false
    private let router                  : AppIntentRouter
    private let sessionManager          : SessionManager

    init(router: AppIntentRouter = .shared,sessionManager: SessionManager = .shared) {
        self.router = router
        self.sessionManager = sessionManager
    }
    func getCountryCode(input: DropdownRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.dropDown, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: CountryItemResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.dropDown)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                self.countryItemRespponse = response
                isSuccess = true
            }
            .store(in: &self.subscriptions)
        } else {
            // Fallback on earlier versions
        }
    }
    func getDropDownData(input: DropdownRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.dropDown, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: DropdownResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.dropDown)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                self.dropdownResponse = response
                self.dashboardItems = response.data
                isSuccess = true
            }
            .store(in: &self.subscriptions)
        } else {
            // Fallback on earlier versions
        }
    }
    
    func signUp(input: SignUpRequest) {
        isLoading = true
        if #available(iOS 16, *) {
            apiReference.postApi(endPoint: APIEndpoint.register, method: .POST,token: defaultAuthKey,body: input,showLoader: true, responseType: SignUpResponse.self)
                .sink { [unowned self] completion in
                    self.isLoading = false
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.dropDown)
                    }
                }
            receiveValue: { [unowned self] response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
                           ToastManager.shared.showToast(message: response.message ?? "")
                Constants.saveDefaults(value: response.data?.id, key: Constants.userId)
                           self.signUpResponse = response
                           
                           if response.status == 1 {
                               self.isRegister = true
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
