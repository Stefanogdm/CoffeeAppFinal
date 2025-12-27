//
//  ProductoService.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//
import Foundation

class ProductoService {
    private let baseURL = APIConfig.baseURL
    private let apiKey = APIConfig.apiKey

    func fetchProductos(categoriaId: Int, completion: @escaping (Result<[Producto], Error>) -> Void) {
        // 1. Obtenemos el token guardado en el login para autorizar la petición
        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            completion(.failure(NSError(domain: "AuthError", code: 401, userInfo: [NSLocalizedDescriptionKey: "No se encontró un token de sesión válido"])))
            return
        }

        // 2. Construimos la URL con el filtro para la categoría seleccionada
        let url = "\(baseURL)/rest/v1/productos?categoria_id=eq.\(categoriaId)&select=*"
        
        // 3. Configuramos los Headers necesarios para Supabase
        let headers: [String: String] = [
            "apikey": apiKey,
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json"
        ]

        // 4. Usamos tu APICaller centralizado
        // Nota: Pasamos nil como body porque GET no lo requiere
        APICaller.shared.request(
            url: url,
            method: "GET",
            body: nil as String?,
            headers: headers
        ) { (result: Result<[Producto], Error>) in
            completion(result)
        }
    }
}
