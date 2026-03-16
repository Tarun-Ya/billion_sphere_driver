//
//  CommonApiViewModel.swift
//  Subzillo
//
//  Created by KSMACMINI-019 on 13/10/25.
//

import Combine
import SwiftUI
import SwiftUI

@available(iOS 16, *)
class CommonAPIViewModel: ObservableObject {
    
    private var subscriptions           = Set<AnyCancellable>()
    var apiReference                    = NetworkRequest.shared
    @Published var currencyResponse     : [Currency]?
    @Published var countriesResponse    : [Country]?
    @Published var currencyError        : Error?
    @Published var countryError         : Error?
    private let router                  : AppIntentRouter
    
    init(router: AppIntentRouter = .shared) {
        self.router = router
    }
    
    func getCategories() {
        if #available(iOS 16, *) {
            apiReference.getApi(endPoint: APIEndpoint.getCategories, token: defaultAuthKey, responseType: getCategoriesResponse.self)
                .sink { [unowned self] completion in
                    if case let .failure(error) = completion {
                        self.handleError(error,endPoint: APIEndpoint.getCategories)
                    }
                }
            receiveValue: { response in
                PrintLogger.modelLog(response, type: .response, isInput: false)
            }
            .store(in: &self.subscriptions)
        } else {
            // Fallback on earlier versions
        }
    }
    
    func getCurrencies() {
        apiReference.getApi(endPoint: APIEndpoint.getCurrencies, token: defaultAuthKey, responseType: getCurrenciesResponse.self)
            .sink { [unowned self] completion in
                if case let .failure(error) = completion {
                    self.currencyError = error
                    self.handleError(error,endPoint: APIEndpoint.getCurrencies)
                }
            }
        receiveValue: { [self] response in
            PrintLogger.modelLog(response, type: .response, isInput: false)
            currencyResponse = response.data
        }
        .store(in: &self.subscriptions)
    }
    
    func getCountries() {
        apiReference.getApi(endPoint: APIEndpoint.getCountryCodes, token: defaultAuthKey, responseType: getCountriesResponse.self)
            .sink { [unowned self] completion in
                if case let .failure(error) = completion {
                    self.countryError = error
                    self.handleError(error,endPoint: APIEndpoint.getCountryCodes)
                }
            }
        receiveValue: { [self] response in
            PrintLogger.modelLog(response, type: .response, isInput: false)
            countriesResponse = response.data
        }
        .store(in: &self.subscriptions)
    }
    
    // MARK: - Handle errors
    func handleError(_ apiError: APIError, endPoint : APIEndpoint) {
        print("API Error : \(endPoint) - \(apiError.localizedDescription)")
    }
}
import SwiftUI
import Combine

final class AppIntentRouter: ObservableObject {
    static let shared = AppIntentRouter()
    private init() {}

    @Published var navigatingRoute: NavigationRoute = .splash
}

extension AppIntentRouter {
    func navigate(to route: NavigationRoute) {
        navigatingRoute = route
    }
}
