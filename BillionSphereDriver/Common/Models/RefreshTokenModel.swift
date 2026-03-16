//
//  RefreshTokenModel.swift
//  CombineFrameworkiOS
//
//  Created by KSMACMINI-019 on 02/07/25.
//

import Foundation

public struct RefreshTokenResponse: Codable{
    let message     : String?
    let data        : RefreshTokenData?
    public init(message: String, data: RefreshTokenData) {
        self.message    = message
        self.data       = data
    }
}

public struct RefreshTokenData: Codable{
    var access_token   : String?
    let refresh_token  : String?
    public init(access_token: String, refresh_token: String) {
        self.access_token    = access_token
        self.refresh_token   = refresh_token
    }
}
