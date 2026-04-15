//
//  MesageView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import SwiftUI

struct MessageView: View {
    let message: RecipeMessage
    
    var body: some View {
        HStack(alignment: .top) {
            if message.role == .assistant {
                assistantContent
                    .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                userContent
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
    }
    
    @ViewBuilder
    private var assistantContent: some View {
        if let recipe = message.recipe {
            RecipeView(recipe: recipe)
            //Text(recipe.title ?? "")
        } else {
            Text(message.text)
                .padding()
                .background(Color.gray.opacity(0.1))
                .clipShape(.rect(cornerRadius: 10))
        }
    }
    
    @ViewBuilder
    private var userContent: some View {
        Text(message.text)
            .padding()
            .background(Color.blue.opacity(0.2))
            .clipShape(.rect(cornerRadius: 10))
    }
    
}

#Preview {
    MessageView(message: .init(role: .user, text: "Hello", recipe: nil))
}
