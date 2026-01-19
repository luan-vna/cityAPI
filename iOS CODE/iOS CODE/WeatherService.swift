//
//  WeatherService.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

import Foundation

protocol WeatherServiceProtocol: AnyObject {
    
    func searchCity(_ name: String, completion: @escaping ((Result<CityResultModel, Error>) -> Void))
}

class WeatherService: WeatherServiceProtocol {
    
    func searchCity(_ name: String, completion: @escaping ((Result<CityResultModel, Error>) -> Void)) {
        guard let encoded = name.encoded,
              let url = URL(string: "https://geocoding-api.open-meteo.com/v1/search?name=\(encoded)") else {
            completion(.failure(ErrorHandler.badURL))
            return
        }
        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, _, error in
            DispatchQueue.main.async {
                if let error = error {
                    completion(.failure(ErrorHandler.genericError(error)))
                    return
                }
                guard let data = data else {
                    completion(.failure(ErrorHandler.errorParse))
                    return
                }
                do {
                    let decoder = JSONDecoder()
                    let result = try decoder.decode(CityResultModel.self, from: data)
                    completion(.success(result))
                } catch {
                    completion(.failure(ErrorHandler.errorParse))
                }
            }
        }
        task.resume()
    }
}
