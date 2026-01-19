//
//  CityModel.swift
//  iOS CODE
//
//  Created by Luan Almeida on 2026-01-19.
//

struct CityResultModel: Decodable {
    
    var results: [CityModel]?
}

struct CityModel: Decodable {
    
    var name: String
}
