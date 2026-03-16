import Foundation
import Network
import SwiftUI
import Combine
import UIKit

class NetworkRequest {
    
    // MARK: - Properties
    static let shared                       = NetworkRequest()
    private let urlSession                  = URLSession.shared
    private var subscriptions               = Set<AnyCancellable>()
//    let monitor                             = NWPathMonitor()
//    let queue                               = DispatchQueue(label: "NetworkMonitor")
//    var isConnected                         = false
//    var connectionType: NWPath.Status       = .unsatisfied // More detailed status
    
    private let jsonDecoder: JSONDecoder = {
        let jsonDecoder = JSONDecoder()
        return jsonDecoder
    }()
    
//    // MARK: - Init method
//    private init() {
//        monitor.pathUpdateHandler = { path in
//            DispatchQueue.main.async { // Update UI on the main thread
//                self.isConnected = path.status == .satisfied
//                self.connectionType = path.status
//            }
//        }
//        monitor.start(queue: queue)
//    }
//    
//    deinit {
//        monitor.cancel()
//    }
    
    // MARK: - Create Endpoint
    private func createURL(with endpoint: String) -> URL? {
        guard let urlComponents = URLComponents(string: "\(baseurl)\(endpoint)")
        else { return nil }
        return urlComponents.url
    }
    
    //MARK: - API's
    @available(iOS 16, *)
    func regenerateAccessAPI() -> Future<Void, APIError> {
        return Future<Void, APIError> { promise in
            self.getApi(endPoint    : .regenerateAccessToken,
                        token       : "Bearer \(KeychainHelper.read(account: Constants.refreshKey) ?? "")",
                        showLoader  : false,
                        responseType: RefreshTokenResponse.self)
            .sink { completion in
                if case let .failure(error) = completion {
                    promise(.failure(error))
                }
            } receiveValue: { refreshData in
                KeychainHelper.save(refreshData.data?.access_token, account: Constants.authKey)
                KeychainHelper.save(refreshData.data?.refresh_token, account: Constants.refreshKey)
                promise(.success(()))
            }
            .store(in: &self.subscriptions)
        }
    }
    
    @available(iOS 16, *)
    func getApi<T: Decodable>(
        endPoint    : APIEndpoint,
        token       : String,
        showLoader  : Bool = false,
        extraParams : String? = nil,
        responseType: T.Type
    ) -> AnyPublisher<T, APIError> {
        return self.getRequest(endPoint: endPoint, token: token, showLoader: showLoader,extraParams: extraParams, responseType: responseType)
            .catch { error -> AnyPublisher<T, APIError> in
                if case .unauthorized = error {
                    if endPoint == .regenerateAccessToken{
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "You are logged out because your account was used on another device. Please log in again", message: "",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        return Fail(error: .unauthorized).eraseToAnyPublisher()
                    }else{
                        return self.regenerateAccessAPI()
                            .flatMap {
                                return self.getRequest(endPoint: endPoint, token: authKey, showLoader: showLoader,extraParams: extraParams, responseType: responseType)
                            }
                            .eraseToAnyPublisher()
                    }
                } else {
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .eraseToAnyPublisher()
    }
    
    @available(iOS 16, *)
    func postApi<T: Decodable, U : Encodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : U?,
        showLoader: Bool = false,
        responseType: T.Type
    ) -> AnyPublisher<T, APIError> {
        return self.postRequest(endPoint: endPoint, method: method,token: token,body: body,showLoader: showLoader, responseType: responseType)
            .catch { error -> AnyPublisher<T, APIError> in
                if case .unauthorized = error {
                    if endPoint == .regenerateAccessToken {
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "You are logged out because your account was used on another device. Please log in again", message: "",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        return Fail(error: .unauthorized).eraseToAnyPublisher()
                    } else {
                        return self.regenerateAccessAPI()
                            .flatMap {
                                return self.postRequest(endPoint: endPoint, method: method,token: authKey,body: body,showLoader: showLoader, responseType: responseType)
                            }
                            .eraseToAnyPublisher()
                    }
                } else {
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .eraseToAnyPublisher()
    }
    
    @available(iOS 16, *)
    func postMultipartApi<T: Decodable, U : Encodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : MultipartInput<U>?,
        showLoader: Bool = false,
        responseType: T.Type
    ) -> AnyPublisher<T, APIError> {
        return self.multiPartRequest(endPoint: endPoint, method: method,token: token,body: body,showLoader: showLoader, responseType: responseType)
            .catch { error -> AnyPublisher<T, APIError> in
                if case .unauthorized = error {
                    if endPoint == .regenerateAccessToken{
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "You are logged out because your account was used on another device. Please log in again", message: "", okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        return Fail(error: .unauthorized).eraseToAnyPublisher()
                    }else{
                        return self.regenerateAccessAPI()
                            .flatMap {
                                return self.multiPartRequest(endPoint: endPoint, method: method,token: authKey,body: body,showLoader: showLoader, responseType: responseType)
                            }
                            .eraseToAnyPublisher()
                    }
                } else {
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .eraseToAnyPublisher()
    }
    
    @available(iOS 16, *)
    func postMultipartApiDoc<T: Decodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : MultipartInputDoc?,
        showLoader: Bool = false,
        responseType: T.Type
    ) -> AnyPublisher<T, APIError> {
        return self.multiPartRequestDoc(endPoint: endPoint, method: method,token: token,body: body!,showLoader: showLoader, responseType: responseType)
            .catch { error -> AnyPublisher<T, APIError> in
                if case .unauthorized = error {
                    if endPoint == .regenerateAccessToken{
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "You are logged out because your account was used on another device. Please log in again", message: "", okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        return Fail(error: .unauthorized).eraseToAnyPublisher()
                    }else{
                        return self.regenerateAccessAPI()
                            .flatMap {
                                return self.multiPartRequestDoc(endPoint: endPoint, method: method,token: authKey,body: body!,showLoader: showLoader, responseType: responseType)
                            }
                            .eraseToAnyPublisher()
                    }
                } else {
                    return Fail(error: error).eraseToAnyPublisher()
                }
            }
            .eraseToAnyPublisher()
    }
    // MARK: - Get Request
    func getRequest<T: Decodable>(
        endPoint    : APIEndpoint,
        token       : String,
        showLoader  : Bool = false,
        extraParams : String? = nil,
        responseType: T.Type
    ) -> Future<T, APIError> { //A Future is a Combine publisher that emits one value or one failure, then completes. Then the subscription automatically completes (no more emissions)
        return Future<T, APIError> { [self] promise in

            NetworkMonitor.shared.waitForNetworkStatus {
                guard NetworkMonitor.shared.isConnected else {
                    DispatchQueue.main.async {
                        AlertManager.shared.showAlert(title: "No Internet Connection", message: "Please check your internet connection.")
                    }
                    return promise(.failure(.noInternetConnection))
                }
            }
            
            if showLoader{
                LoaderManager.shared.showLoader()
            }
            var finalEndpoint : String = endPoint.rawValue
            if extraParams != nil || extraParams != ""{
                finalEndpoint = endPoint.rawValue + (extraParams ?? "")
            }
            guard let url = self.createURL(with: finalEndpoint)
            else {
                return promise(.failure(.badRequest))
            }
            var request = URLRequest(url: url)
            request.httpMethod = HTTPMethod.GET.rawValue
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.addValue(token, forHTTPHeaderField: "Authorization")
            
            PrintLogger.log(type: .authToken, message: token)
            PrintLogger.log(type: .apiUrl, message: url.absoluteString)
            
            self.urlSession.dataTaskPublisher(for: request)
                .tryMap { result -> Data in
                    guard let httpResponse = result.response as? HTTPURLResponse else {
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.responseError
                        }
                    }
                    print("Status Code : \(httpResponse.statusCode)")
                    switch httpResponse.statusCode {
                    case 400 : //Error case
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.badRequest
                        }
                    case 401:
                        throw APIError.unauthorized
                    case 405:
                        throw APIError.unauthorized
                    case 500:
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.internalServerError
                        }
                    case 409: //Someone logged
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Someone logged in your account.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.someOneLoggedInElsewhere
                        }
                    case 403: //Account blocked
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Account has been blocked.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.accountBlocked
                        }
                    case 404: //User not found
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "User not found.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.notFound
                        }
                    default:
                        return result.data
                    }
                }
                .decode(type: T.self,
                        decoder: self.jsonDecoder)
                .receive(on: RunLoop.main)
                .sink { completion in
                    if case let .failure(error) = completion {
                        LoaderManager.shared.hideLoader()
                        switch error {
                        case let urlError as URLError:
                            promise(.failure(.urlError(urlError)))
                        case let decodingError as DecodingError:
                            promise(.failure(.decodingError(decodingError)))
                        case let apiError as APIError:
                            ToastManager.shared.showToast(message: apiError.localizedDescription,style: .error)
                            promise(.failure(apiError))
                        default:
                            promise(.failure(.unknown))
                        }
                    }
                }
            receiveValue: {
                LoaderManager.shared.hideLoader()
                promise(.success($0))
            }
            .store(in: &self.subscriptions)
        }
    }
    
    //MARK: - Post Request
    func postRequest<T: Decodable, U : Encodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : U?,
        showLoader  : Bool = false,
        responseType: T.Type
    ) -> Future<T, APIError> {
        return Future<T, APIError> { [self] promise in
            
//            guard self.isConnected else {
//                DispatchQueue.main.async {
//                    AlertManager.shared.showAlert(title: "No Internet Connection", message: "Please check your internet connection.")
//                }
//                return promise(.failure(.noInternetConnection))
//            }
            NetworkMonitor.shared.waitForNetworkStatus {
                guard NetworkMonitor.shared.isConnected else {
                    DispatchQueue.main.async {
                        AlertManager.shared.showAlert(title: "No Internet Connection", message: "Please check your internet connection.")
                    }
                    return promise(.failure(.noInternetConnection))
                }
            }
            
            if showLoader{
                LoaderManager.shared.showLoader()
            }
            
            guard let url = self.createURL(with: endPoint.rawValue)
            else {
                return promise(.failure(.badRequest))
            }
            
            var request = URLRequest(url: url)
            request.httpMethod = method.rawValue
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.addValue(token, forHTTPHeaderField: "Authorization")
            if let body = body {
                do {
                    request.httpBody = try JSONEncoder().encode(body)
                } catch {
                    return promise(.failure(.badRequest))
                }
            }
            PrintLogger.log(type: .authToken, message: token)
            PrintLogger.log(type: .apiUrl, message: url.absoluteString)
            PrintLogger.modelLog(body, type: .inputParamenters)
            self.urlSession.dataTaskPublisher(for: request)
                .tryMap { result -> Data in
                    guard let httpResponse = result.response as? HTTPURLResponse else {
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.responseError
                        }
                    }
                    print("Status Code : \(httpResponse.statusCode)")
                    switch httpResponse.statusCode {
                    case 400 :
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.badRequest
                        }
                    case 401:
                        throw APIError.unauthorized
                    case 405:
                        throw APIError.unauthorized
                    case 500:
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.internalServerError
                        }
                    case 409: //Someone logged
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Someone logged in your account.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.someOneLoggedInElsewhere
                        }
                    case 403: //Account blocked
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Account has been blocked.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.accountBlocked
                        }
                    case 404: //User not found
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "User not found.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.notFound
                        }
                    default:
                        return result.data
                    }
                }
                .decode(type: T.self, decoder: JSONDecoder())
                .receive(on: DispatchQueue.main)
                .sink { completion in
                    if case let .failure(error) = completion {
                        LoaderManager.shared.hideLoader()
                        switch error {
                        case let urlError as URLError:
                            promise(.failure(.urlError(urlError)))
                        case let decodingError as DecodingError:
                            promise(.failure(.decodingError(decodingError)))
                        case let apiError as APIError:
                            ToastManager.shared.showToast(message: apiError.localizedDescription,style: .error)
                            promise(.failure(apiError))
                        default:
                            promise(.failure(.unknown))
                        }
                    }
                }
            receiveValue: {
                LoaderManager.shared.hideLoader()
                promise(.success($0))
            }
            .store(in: &self.subscriptions)
        }
    }
    
    //MARK: - Post Request
    func multiPartRequest<T: Decodable, U: Encodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : MultipartInput<U>?,
        showLoader  : Bool = false,
        responseType: T.Type
    ) -> Future<T, APIError> {
        return Future<T, APIError> { [self] promise in
            
            NetworkMonitor.shared.waitForNetworkStatus {
                guard NetworkMonitor.shared.isConnected else {
                    DispatchQueue.main.async {
                        AlertManager.shared.showAlert(title: "No Internet Connection", message: "Please check your internet connection.")
                    }
                    return promise(.failure(.noInternetConnection))
                }
            }
            
            if showLoader{
                LoaderManager.shared.showLoader()
            }
            
            guard let url = self.createURL(with: endPoint.rawValue)
            else {
                return promise(.failure(.badRequest))
            }
            
            var request = URLRequest(url: url)
            request.httpMethod = method.rawValue
            let boundary = "Boundary-\(UUID().uuidString)"
            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            request.addValue(token, forHTTPHeaderField: "Authorization")
            if let body = body {
                do {
                    request.httpBody = try? createMultipartBody(with: body, boundary: boundary)
                }
            }
            PrintLogger.log(type: .authToken, message: token)
            PrintLogger.log(type: .apiUrl, message: url.absoluteString)
            PrintLogger.modelLog(body?.parameters, type: .inputParamenters)
            self.urlSession.dataTaskPublisher(for: request)
                .tryMap { result -> Data in
                    guard let httpResponse = result.response as? HTTPURLResponse else {
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.responseError
                        }
                    }
                    print("Status Code : \(httpResponse.statusCode)")
                    switch httpResponse.statusCode {
                    case 400 :
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.badRequest
                        }
                    case 401:
                        throw APIError.unauthorized
                    case 405:
                        throw APIError.unauthorized
                    case 500:
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.internalServerError
                        }
                    case 409: //Someone logged
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Someone logged in your account.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.someOneLoggedInElsewhere
                        }
                    case 403: //Account blocked
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "Account has been blocked.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.accountBlocked
                        }
                    case 404: //User not found
                        DispatchQueue.main.async {
                            AlertManager.shared.showAlert(title: "", message: "User not found.",okAction: {
                                AppState.shared.logout()
                                AppIntentRouter.shared.navigate(to: .login)
                            })
                        }
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }else{
                            throw APIError.notFound
                        }
                    default:
                        return result.data
                    }
                }
                .decode(type: T.self, decoder: JSONDecoder())
                .receive(on: DispatchQueue.main)
                .sink { completion in
                    if case let .failure(error) = completion {
                        LoaderManager.shared.hideLoader()
                        switch error {
                        case let urlError as URLError:
                            promise(.failure(.urlError(urlError)))
                        case let decodingError as DecodingError:
                            promise(.failure(.decodingError(decodingError)))
                        case let apiError as APIError:
                            ToastManager.shared.showToast(message: apiError.localizedDescription,style: .error  )
                            promise(.failure(apiError))
                        default:
                            promise(.failure(.unknown))
                        }
                    }
                }
            receiveValue: {
                LoaderManager.shared.hideLoader()
                promise(.success($0))
            }
            .store(in: &self.subscriptions)
        }
    }
    func multiPartRequestDoc<T: Decodable>(
        endPoint    : APIEndpoint,
        method      : HTTPMethod,
        token       : String,
        body        : MultipartInputDoc,
        showLoader  : Bool = false,
        responseType: T.Type
    ) -> Future<T, APIError> {
        
        return Future<T, APIError> { [self] promise in
            
            NetworkMonitor.shared.waitForNetworkStatus {
                guard NetworkMonitor.shared.isConnected else {
                    DispatchQueue.main.async {
                        AlertManager.shared.showAlert(
                            title: "No Internet Connection",
                            message: "Please check your internet connection."
                        )
                    }
                    return promise(.failure(.noInternetConnection))
                }
            }
            
            if showLoader {
                LoaderManager.shared.showLoader()
            }
            
            guard let url = self.createURL(with: endPoint.rawValue)
            else { return promise(.failure(.badRequest)) }
            
            var request = URLRequest(url: url)
            request.httpMethod = method.rawValue
            
            let boundary = "Boundary-\(UUID().uuidString)"
            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            request.addValue(token, forHTTPHeaderField: "Authorization")
            
            request.httpBody = createMultipartBodyDoc(with: body, boundary: boundary)
            
            PrintLogger.log(type: .authToken, message: token)
            PrintLogger.log(type: .apiUrl, message: url.absoluteString)
            PrintLogger.dictionaryLog(body.parameters, type: .inputParamenters)
            
            self.urlSession.dataTaskPublisher(for: request)
                .tryMap { result -> Data in
                    guard let httpResponse = result.response as? HTTPURLResponse else {
                        if let apiError = try? JSONDecoder().decode(APIErrorResponse.self, from: result.data) {
                            throw APIError.apiError(apiError.message)
                        }
                        throw APIError.responseError
                    }
                    print("Status Code : \(httpResponse.statusCode)")
                    return result.data
                }
                .decode(type: T.self, decoder: JSONDecoder())
                .receive(on: DispatchQueue.main)
                .sink { completion in
                    LoaderManager.shared.hideLoader()
                    if case let .failure(error) = completion {
                        switch error {
                        case let urlError as URLError:
                            promise(.failure(.urlError(urlError)))
                        case let decodingError as DecodingError:
                            promise(.failure(.decodingError(decodingError)))
                        case let apiError as APIError:
                            ToastManager.shared.showToast(
                                message: apiError.localizedDescription,
                                style: .error
                            )
                            promise(.failure(apiError))
                        default:
                            promise(.failure(.unknown))
                        }
                    }
                } receiveValue: { response in
                    LoaderManager.shared.hideLoader()
                    promise(.success(response))
                }
                .store(in: &self.subscriptions)
        }
    }

    private func createMultipartBody<T: Encodable>(with input: MultipartInput<T>, boundary: String) throws -> Data {
        var body = Data()
        
        let encoder = JSONEncoder()
        let parametersData = try encoder.encode(input.parameters)
        let parametersDict = try JSONSerialization.jsonObject(with: parametersData, options: []) as? [String: Any] ?? [:]
        
        for (key, value) in parametersDict {
            body.append(Data("--\(boundary)\r\n".utf8))
            body.append(Data("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".utf8))
            
            // Handle arrays and other values differently
            if JSONSerialization.isValidJSONObject(value) {
                let jsonData = try JSONSerialization.data(withJSONObject: value, options: [])
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    body.append(Data("\(jsonString)\r\n".utf8))
                }
            } else {
                body.append(Data("\(value)\r\n".utf8))
            }
        }
        
        for (index, obj) in input.fileInput.enumerated() {
            body.append(Data("--\(boundary)\r\n".utf8))
            //            body.append(Data("Content-Disposition: form-data; name=\"\(obj.fieldName)\"; filename=\"profileImage\(index).png\"\r\n".utf8))
            body.append(Data("Content-Disposition: form-data; name=\"\(obj.fieldName)\"; filename=\"\(obj.fileName)\"\r\n".utf8))
            body.append(Data("Content-Type: \(obj.mimeType)\r\n\r\n".utf8))
            body.append(obj.fileData)
            body.append(Data("\r\n".utf8))
        }
        
        body.append(Data("--\(boundary)--\r\n".utf8))
        
        return body
    }
    
    private func createMultipartBodyDoc(with input: MultipartInputDoc, boundary: String) -> Data {
        var body = Data()
        
        print("📋 Parameters count: \(input.parameters.count)")
        for (key, value) in input.parameters {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }
        
        print("📁 File inputs count: \(input.fileInput.count)")
        for (fileIndex, obj) in input.fileInput.enumerated() {
            print("📄 File \(fileIndex): \(obj.fieldName), \(obj.fileName), \(obj.fileData.count) bytes")
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(obj.fieldName)\"; filename=\"\(obj.fileName)\"\r\n".data(using: .utf8)!)
            body.append("Content-Type: \(obj.mimeType)\r\n\r\n".data(using: .utf8)!)
            body.append(obj.fileData)
            body.append("\r\n".data(using: .utf8)!)
        }
        
        print("📦 Total multipart body size: \(body.count) bytes")
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        return body
    }
}
