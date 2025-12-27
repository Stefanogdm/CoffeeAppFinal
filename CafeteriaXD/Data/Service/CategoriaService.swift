//
//  CategoriaService.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/25/25.
//

import Foundation

class CategoriaService {
    private let baseURL = APIConfig.baseURL
    private let apiKey = APIConfig.apiKey

    func fetchCategorias(completion: @escaping (Result<[Categoria], Error>) -> Void) {
        // 1. Obtener el token guardado en el login
        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            return
        }

        let url = "\(baseURL)/rest/v1/categorias?select=*"
        
        // 2. Configurar Headers (como en tu imagen de Postman)
        let headers: [String: String] = [
            "apikey": apiKey,
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json"
        ]

        // 3. Usar tu APICaller centralizado
        APICaller.shared.request(
            url: url,
            method: "GET",
            body: nil as String?, // GET no lleva body
            headers: headers
        ) { (result: Result<[Categoria], Error>) in
            completion(result)
        }
    }
}
