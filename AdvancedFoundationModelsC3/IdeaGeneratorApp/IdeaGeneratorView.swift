//
//  IdeaGeneratorView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/2/25.
//

import SwiftUI
import FoundationModels

struct IdeaGeneratorView: View {
    @State private var idea: IdeaGeneator?
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    
                    if let idea {
                        Text("\(idea.appName)")
                            .font(.largeTitle)
                        Text("\(idea.company)")
                        Text("Target Age: \(idea.age)")
                        //StarRatingView(rating: idea.rating)
                        Divider()
                        ForEach(idea.features, id: \.self) { feature in
                            Text("➡ \(feature)")
                        }
                        Divider()
                        ForEach(idea.developmentPlan, id: \.self) { devPlan in
                            Text("➡ \(devPlan)")
                        }
                        Text(idea.supportedLanguage)
                    } else {
                        Text("Generate new idea by clicking on the button")
                    }
                    
                    
                }
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button("Generate Idea") {
                        Task {
                            let instructions = "You are a friendly app idea generator. Suggest some app ideas."
                            let session = LanguageModelSession(instructions: instructions)
                            let options = GenerationOptions(temperature: 1.0)
                            let response = try await session.respond(to: "suggest an app name", generating: IdeaGeneator.self, options: options)
                            
                            idea = response.content
                        }
                    }
                    .controlSize(.large)
                    .buttonStyle(.glassProminent)
                }
            }
            .navigationTitle("DT Idea Generator")
        }
    }
}

#Preview {
    IdeaGeneratorView()
}

