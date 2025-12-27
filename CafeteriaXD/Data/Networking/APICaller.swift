//
//  APICaller.swift
//  CafeteriaXD
//
//  Created by Suite on 20/12/25.
//

import Foundation

final class APICaller {

    static let shared = APICaller()
    private init() {}

    func request<T: Codable, R: Codable>(
        url: String,
        method: String,
        body: T?,
        headers: [String: String] = [:],
        completion: @escaping (Result<R, Error>) -> Void
    ) {

        guard let endpoint = URL(string: url) else {
            completion(.failure(URLError(.badURL)))
            return
        }

        var request = URLRequest(url: endpoint)
        request.httpMethod = method
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        headers.forEach {
            request.addValue($0.value, forHTTPHeaderField: $0.key)
        }

        if let body {
            do {
                request.httpBody = try JSONEncoder().encode(body)
            } catch {
                completion(.failure(error))
                return
            }
        }

        URLSession.shared.dataTask(with: request) { data, response, error in

            if let error {
                completion(.failure(error))
                return
            }

            guard let http = response as? HTTPURLResponse,
                  (200...299).contains(http.statusCode) else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }

            guard let data = data, !data.isEmpty else {
                // Si no hay datos pero el status es 200, intentamos devolver un éxito vacío si R lo permite
                if let emptyResponse = EmptyResponse() as? R {
                    completion(.success(emptyResponse))
                } else {
                    completion(.failure(URLError(.cannotDecodeRawData)))
                }
                return
            }

            do {
                // --- MEJORA AQUÍ ---
                // Intentamos decodificar el JSON normalmente
                let decoded = try JSONDecoder().decode(R.self, from: data)
                completion(.success(decoded))
            } catch {
                // --- SEGUNDA OPORTUNIDAD ---
                // Si falla (como con el número 10), intentamos ver si es un valor simple
                if let rawString = String(data: data, encoding: .utf8),
                   let rawInt = Int(rawString) as? R {
                    completion(.success(rawInt))
                } else {
                    print("DEBUG ERROR DECODER: \(error)")
                    completion(.failure(error))
                }
            }

        }.resume()
    }
}
