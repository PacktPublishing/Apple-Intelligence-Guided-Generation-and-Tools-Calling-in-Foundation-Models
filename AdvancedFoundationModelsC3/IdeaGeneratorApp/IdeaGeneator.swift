//
//  IdeaGeneator.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/2/25.
//

import Foundation
import FoundationModels

@Generable
struct IdeaGeneator {
    @Guide(description: "A short, creative and unique app name")
    var appName: String
    
    @Guide(description: "Suggested age for user", .range(18...100))
    var age: Int
    
    @Guide(description: "Random Ratings", .minimum(1), .maximum(5))
    var rating: Double
    
    @Guide(description: "List of app features", .minimumCount(3))
    var features: [String]
    
    @Guide(description: "App dev plan in days", .maximumCount(5))
    var developmentPlan: [String]
    
    @Guide(description: "Supported languages", .anyOf(["English", "Hindi", "Spanish"]))
    var supportedLanguage: String
    
    @Guide(description: "Company name", .constant("DevTechie.com"))
    var company: String
    
}

