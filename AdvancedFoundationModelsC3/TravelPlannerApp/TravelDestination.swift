//
//  TravelDestination.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/30/25.
//

import Foundation
import FoundationModels

@Generable
struct TravelDestination: Identifiable {
    var id = UUID()
    @Guide(description: "Name of the place")
    var name: String = ""
    @Guide(description: "List of unique places to visit", .count(5))
    var placesToVisit: [String] = []
}

/*
// Example 2

import Playgrounds

#Playground {
    let session = LanguageModelSession(instructions: """
    You are a knowledgeable and friendly travel planner. Create a personalized travel plan.
    """)
    let response = try await session.respond(to: "Suggest a travel location", generating: TravelDestination.self)
    
    print(response.content)
    print(response.content.name)
    print(response.content.placesToVisit)
}
 
 */

/*
//Example 1
 
@Generable
struct TravelDestination: Identifiable {
    var id = UUID()
    @Guide
    var name: String
    var placesToVisit: String
}

import Playgrounds

#Playground {
    let session = LanguageModelSession(instructions: """
    You are a knowledgeable and friendly travel planner. Create a personalized travel plan.
    """)
    let response = try await session.respond(to: "Suggest a travel location", generating: TravelDestination.self)
    
    print(response.content)
    print(response.content.name)
    print(response.content.placesToVisit)
}
*/
