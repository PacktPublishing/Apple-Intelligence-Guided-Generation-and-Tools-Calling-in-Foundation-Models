//
//  WeatherToolExample.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/6/25.
//

import SwiftUI
import FoundationModels

struct WeatherToolExample: View {
    @State private var session = LanguageModelSession(tools: [WeatherTool()], instructions: "Weather information assistant")
    @State private var userInput: String = ""
    @State private var output: String = "Weather results will go here."
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                
                Text(output)
                
                Spacer()
            }
            .safeAreaInset(edge: .bottom) {
                HStack {
                    TextField("Ask me about weather...", text: $userInput)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Send") {
                        guard !userInput.isEmpty else { return }
                        Task {
                            let response = try await session.respond(to: userInput)
                            output = response.content
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("DT Weather Tool")
        }
    }
}

#Preview {
    WeatherToolExample()
}
