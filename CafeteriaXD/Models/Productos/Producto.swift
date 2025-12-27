//
//  Producto.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

import Foundation

struct Producto: Codable {
    let id: Int
    let nombre: String
    let descripcion: String
    let precio: Double
    let imagenURL: String
    let categoriaId: Int

    enum CodingKeys: String, CodingKey {
        case id, nombre, descripcion, precio
        case imagenURL = "imagen_url"
        case categoriaId = "categoria_id"
    }
}
