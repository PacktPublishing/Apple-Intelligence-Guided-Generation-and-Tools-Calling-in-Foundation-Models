//
//  RecipeMessage.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import Foundation

struct RecipeMessage: Identifiable {
    
    enum Role {
        case user
        case assistant
    }
    
    let id = UUID()
    let role: Role
    var text: String
    var recipe: Recipe.PartiallyGenerated?
}
