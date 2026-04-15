//
//  WeatherTool.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/5/25.
//

import Foundation
import FoundationModels

struct WeatherTool: Tool {
    let name: String = "weather_information"
    let description: String = "Get the weather information of a specific location"
    
    @Generable
    struct Arguments {
        @Guide(description: "Name of city to fetch the weather")
        var city: String
    }
    
    func call(arguments: Arguments) async throws -> GeneratedContent {
        let weather = try await WeatherService().fetchWeather(for: arguments.city)
        return GeneratedContent(properties: ["temp": weather.main.temp, "description": weather.weather.first?.description.capitalized ?? ""])
    }
}
