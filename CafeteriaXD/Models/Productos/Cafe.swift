//
//  Cafe.swift
//  ElProyecto
//
//  Created by Suite on 20/12/25.
//

import Foundation

struct Cafe: Codable {
    let id: Int
    let nombre: String
    let descripcion: String
    let precio: Double
    let imagen_url: String
    let categoria_id: Int
}
