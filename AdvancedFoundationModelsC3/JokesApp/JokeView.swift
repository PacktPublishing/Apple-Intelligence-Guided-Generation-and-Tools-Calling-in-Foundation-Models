//
//  JokeView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/28/25.
//

import SwiftUI

struct JokeView: View {
    @State private var viewModel = JokeViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                
                switch viewModel.modelStatus {
                case .checking:
                    ProgressView()
                    Text("Checking AI Model's Availability...")
                        .foregroundStyle(.secondary)
                case .available:
                    jokeDisplayView
                case .unavailable(let reason):
                    ContentUnavailableView("AI Model is not available", systemImage: "exclamationmark.triangle", description: Text(reason))
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("AI Joke Generator")
        }
    }
    
    @ViewBuilder
    private var jokeDisplayView: some View {
        VStack(spacing: 30) {
            ZStack {
                Text(" ")
                    .font(.title2)
                    .padding()
                    .frame(minHeight: 200)
                
                if viewModel.isLoading {
                    VStack {
                        ProgressView()
                        Text("Thinking of a good one...")
                            .foregroundStyle(.secondary)
                            .padding(.top, 8)
                    }
                } else {
                    Text(viewModel.jokeText)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .transition(.opacity)
                }
            }
            .animation(.easeInOut, value: viewModel.isLoading)
            
            Button("Generate Joke") {
                Task {
                    await viewModel.generateJoke()
                }
            }
            .buttonStyle(.glassProminent)
            .controlSize(.large)
            .disabled(viewModel.isLoading)
        }
    }
}

#Preview {
    JokeView()
}
