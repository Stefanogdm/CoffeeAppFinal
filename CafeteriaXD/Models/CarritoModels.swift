//
//  CarritoModels.swift
//  CafeteriaXD
//
//  Created by Suite on 27/12/25.
//

import Foundation
import Foundation

// 1. El objeto que representa el café (dentro del carrito)
struct ProductoEnCarrito: Codable {
    let id: Int
    let nombre: String
    let precio: Double
    let imagenURL: String
    let descripcion: String

    enum CodingKeys: String, CodingKey {
        case id, nombre, precio, descripcion
        case imagenURL = "imagen_url" // Mapea el nombre de la base de datos
    }
}

// 2. El objeto principal que devuelve tu URL de Supabase
struct CarritoItem: Codable {
    let id: Int
    let user_id: String
    let producto_id: Int
    let cantidad: Int
    let productos: ProductoEnCarrito // El objeto anidado del join
}

// 3. Para el RPC de compra (respuesta vacía)
struct EmptyResponse: Codable {}
