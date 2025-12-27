import UIKit


import Foundation

class AuthService {

    private let baseURL: String
    private let apiKey: String

    init() {
        self.baseURL = APIConfig.baseURL
        self.apiKey = APIConfig.apiKey
    }

    // Login que devuelve una Sesion (token + userId)
    func login(
        email: String,
        password: String,
        completion: @escaping (Result<Sesion, Error>) -> Void
    ) {
        let url = "\(baseURL)/auth/v1/token?grant_type=password"

        let loginBody = LoginBody(
            email: email,
            password: password
        )

        let headers: [String: String] = [
            "apikey": apiKey,
            "Content-Type": "application/json"
        ]

        APICaller.shared.request(
            url: url,
            method: "POST",
            body: loginBody,
            headers: headers
        ) { (result: Result<LoginResponse, Error>) in

            switch result {
            case .success(let loginResponse):
                let session = Sesion(
                    token: loginResponse.access_token,
                    userId: loginResponse.user.id
                )
                completion(.success(session))

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
