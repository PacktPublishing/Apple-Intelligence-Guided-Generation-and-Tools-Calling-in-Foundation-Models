//
//  WeatherViewModel.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/6/25.
//

import Foundation
import Observation

@MainActor
@Observable
final class WeatherViewModel {
    var city = "San Francisco"
    var tempreature = "__"
    var description: String = ""
    
    private var weatherService = WeatherService()
    
    func loadWeather() async {
        do {
            let weather = try await weatherService.fetchWeather(for: city)
            tempreature = "\(weather.main.temp)°F"
            description = weather.weather.first?.description.capitalized ?? ""
        } catch {
            tempreature = "__"
            description = "Error loading weather \(error.localizedDescription)"
            print(error)
        }
    }
}
