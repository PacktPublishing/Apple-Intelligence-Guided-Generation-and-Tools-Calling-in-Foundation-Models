//
//  Recipe.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import Foundation
import FoundationModels

@Generable(description: "A struct describing a complete cooking recipe.")
struct Recipe: Equatable {
    
    @Guide(description: "The title or name of the recipe, such as 'Spaghetti Carbonara'.")
    var title: String
    
    @Guide(description: "A list of ingredients with quantities, like '200g spaghetti, 100g pancetta, 1 egg, salt and pepper.'")
    var ingrediants: [String]
    
    @Guide(description: "A step by step list of instructions to prepare the dish.")
    var steps: [String]
    
    @Guide(description: "Prepared time for the dish, like '20 minutes'")
    var prepTime: String
    
    @Guide(description: "Cooking time for the dish, like '40 minutes'")
    var cookTime: String
    
    @Guide(description: "Approximate number of people the dish is suitable for, like '4'")
    var servings: Int
    
    @Guide(description: "Type of cuisine, like 'Italian'")
    var cuisine: String
    
}
