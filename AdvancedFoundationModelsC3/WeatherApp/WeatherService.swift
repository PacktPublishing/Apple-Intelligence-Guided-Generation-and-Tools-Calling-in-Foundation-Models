//
//  WeatherService.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/6/25.
//

import Foundation

struct WeatherService {
    private let apiKey = "f1585c41babd3578d187a783f3dc3c96"
    
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        guard let cityEncoded = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(baseURL)?q=\(cityEncoded)&appid=\(apiKey)&units=imperial") else {
            throw WeatherError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        print(response)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw WeatherError.requestFailed
        }
        
        do {
            let weatherData = try JSONDecoder().decode(WeatherResponse.self, from: data)
            return weatherData
        } catch {
            throw WeatherError.decodingFailed
        }
    }
}
