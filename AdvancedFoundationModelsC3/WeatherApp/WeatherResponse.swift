//
//  WeatherResponse.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/6/25.
//

import Foundation

struct WeatherResponse: Codable {
    let name: String
    let main: Main
    let weather: [Weather]
    
    struct Main: Codable {
        let temp: Double
        let feels_like: Double
        let humidity: Int
    }
    
    struct Weather: Codable {
        let description: String
        let icon: String
    }
}

enum WeatherError: Error {
    case invalidURL
    case requestFailed
    case decodingFailed
}
