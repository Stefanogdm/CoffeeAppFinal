//
//  Categoria.swift
//  CafeteriaXD
//
//  Created by user240043 on 12/26/25.
//

struct Categoria: Codable {
    let id: Int
    let nombre: String
    let imagenURL: String

    enum CodingKeys: String, CodingKey {
        case id
        case nombre
        case imagenURL = "imagen_url" // Esto mapea 'imagen_url' de la API a 'imagenURL'
    }
}
