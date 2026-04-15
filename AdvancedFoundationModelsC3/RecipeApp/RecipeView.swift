//
//  RecipeView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import SwiftUI

struct RecipeView: View {
    let recipe: Recipe.PartiallyGenerated
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            headerSection
            metadataSection
            ingredientsSection
            instructionsSection
        }
        .animation(.bouncy, value: recipe)
        .padding()
        .background(Color.gray.opacity(0.05))
        .clipShape(.rect(cornerRadius: 10))
    }
    
    @ViewBuilder
    private var headerSection: some View {
        if let title = recipe.title {
            Text(title)
                .font(.title)
                .transition(.slide)
        }
        
        if let cuisine = recipe.cuisine {
            Text(cuisine)
                .font(.title3)
                .foregroundStyle(.secondary)
                .transition(.slide)
        }
    }
    
    @ViewBuilder
    private var metadataSection: some View {
        if let servings = recipe.servings {
            Text("Serves: \(servings)")
                .font(.subheadline)
                .transition(.slide)
        }
        
        if let prepTime = recipe.prepTime {
            Text("Prep Time: \(prepTime)")
                .font(.subheadline)
                .transition(.slide)
        }
        
        if let cookTime = recipe.cookTime {
            Text("Cook Time: \(cookTime)")
                .font(.subheadline)
                .transition(.slide)
        }
    }
    
    
    @ViewBuilder
    private var ingredientsSection: some View {
        if let ingredients = recipe.ingrediants, !ingredients.isEmpty {
            Text("Ingredients")
                .font(.headline)
                .transition(.slide)
            
            ForEach(ingredients, id: \.self) { ingredient in
                Text("• \(ingredient)")
                    .transition(.slide)
            }
        }
    }
    
    
    @ViewBuilder
    private var instructionsSection: some View {
        if let steps = recipe.steps, !steps.isEmpty {
            Text("Instructions")
                .font(.headline)
                .transition(.slide)
            
            ForEach(steps.indices, id: \.self) { index in
                Text("\(index + 1). \(steps[index])")
                    .transition(.slide)
            }
        }
    }
}
