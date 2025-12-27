//
//  CafeService.swift
//  ElProyecto
//
//  Created by Suite on 20/12/25.
//

import Foundation

class CafeService {
    private let baseURL = APIConfig.baseURL
    private let apiKey = APIConfig.apiKey
    
    init() {}
    
    // Struct para enviar el parámetro exacto al RPC de Supabase
    struct PedidoParam: Codable {
        let p_user_id: String
    }

    // MARK: - Obtener Carrito (Filtrado por Usuario)
    func obtenerCarrito(completion: @escaping (Result<[CarritoItem], Error>) -> Void) {
        // Recuperamos el ID del usuario actual
        guard let userId = UserDefaults.standard.string(forKey: "user_id"),
              let token = UserDefaults.standard.string(forKey: "access_token") else {
            completion(.failure(URLError(.userAuthenticationRequired)))
            return
        }

        // AGREGAMOS FILTRO: ?user_id=eq.ID_DEL_USUARIO
        // Esto soluciona que la tabla aparezca vacía si no se especifica de quién es el carrito
        let url = "\(baseURL)/rest/v1/carrito?user_id=eq.\(userId)&select=*,productos(*)"
        
        let headers: [String: String] = [
            "apikey": apiKey,
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json"
        ]

        APICaller.shared.request(
            url: url,
            method: "GET",
            body: nil as String?,
            headers: headers
        ) { (result: Result<[CarritoItem], Error>) in
            completion(result)
        }
    }
    
    // MARK: - Realizar Compra (RPC)
    func realizarCompra(completion: @escaping (Result<Int?, Error>) -> Void) {
        let url = "\(baseURL)/rest/v1/rpc/crear_pedido"
        
        guard let userId = UserDefaults.standard.string(forKey: "user_id"),
              let token = UserDefaults.standard.string(forKey: "access_token") else {
            completion(.failure(URLError(.userAuthenticationRequired)))
            return
        }

        // El cuerpo debe ser un objeto Codable (PedidoParam)
        let body = PedidoParam(p_user_id: userId)
        
        let headers: [String: String] = [
            "apikey": apiKey,
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json",
            "Prefer": "params=single-object" // INDISPENSABLE para funciones con parámetros en Supabase
        ]

        print("DEBUG: Ejecutando RPC crear_pedido para: \(userId)")

        APICaller.shared.request(
            url: url,
            method: "POST",
            body: body,
            headers: headers,
            completion: completion
        )
    }
}
