//
//  Sesion.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

import Foundation

final class Sesion {
    var token: String
    var userId: String

    init(token: String, userId: String) {
        self.token = token
        self.userId = userId
    }
}
