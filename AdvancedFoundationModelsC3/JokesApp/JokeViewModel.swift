//
//  JokeViewModel.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/28/25.
//

import Foundation
import FoundationModels
import Observation

@Observable
@MainActor
final class JokeViewModel {
    enum ModelStatus {
        case checking
        case available
        case unavailable(reason: String)
    }
    
    // MARK: - Published Properties
    var modelStatus: ModelStatus = .checking
    var jokeText: String = "Tap the button to get a joke!"
    var isLoading: Bool = false
    
    // MARK: - Private properties
    private let model = SystemLanguageModel.default
    private var session: LanguageModelSession?
    
    init() {
        Task {
            await checkModelAvailability()
            if case .available = modelStatus {
                self.session = LanguageModelSession(model: model)
            }
        }
    }
    
    // Mark: - Public Functions
    func generateJoke() async {
        guard let session else {
            jokeText = "AI Model is not ready so I can't generate a joke right now. Try again later."
            return
        }
        
        isLoading = true
        
        jokeText = ""
        
        do {
            let prompt = "Tell me a short, clever programming joke."
            let response = try await session.respond(to: prompt)
            jokeText = response.content
            
        } catch {
            jokeText = "Sorry, I couldn't generate a joke for you. Error \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    // MARK: - Private Functions
    private func checkModelAvailability() async {
        switch model.availability {
        case .available:
            modelStatus = .available
            print("AI Model is available.")
        case .unavailable(let reason):
            let reasonText: String
            switch reason {
            case .modelNotReady:
                reasonText = "The AI model is still being prepared. Please try again later."
            case .appleIntelligenceNotEnabled:
                reasonText = "Apple Intelligence is not enabled. Please enable it in your device's Settings."
            case .deviceNotEligible:
                reasonText = "Apple Intelligence is not enabled. Please enable it in your device's Settings."
            @unknown default:
                reasonText = "An unknown error occurred while checking for model availability."
            }
            modelStatus = .unavailable(reason: reasonText)
            print("AI Model is unavailable: \(reasonText)")
        }
    }
    
}
