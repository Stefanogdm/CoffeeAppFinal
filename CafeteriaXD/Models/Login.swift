//
//  Login.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import Foundation

struct LoginBody: Codable{
    let email: String
    let password: String
}
struct LoginResponse: Codable {
    let access_token: String
    let token_type: String
    let expires_in: Int
    let refresh_token: String
    let user: User
}


struct User: Codable {
    let id: String
    let email: String
}
