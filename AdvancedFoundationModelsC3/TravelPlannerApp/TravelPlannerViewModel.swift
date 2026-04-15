//
//  TravelPlannerViewModel.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/30/25.
//

import Foundation
import FoundationModels
import Observation

@Observable
final class TravelPlannerViewModel {
    enum ModelStatus {
        case available
        case unavailable(reason: String)
        case checking
    }
    
    // MARK: - Published Properties
    var modelStatus: ModelStatus = .checking
    var destination: TravelDestination = .init()
    var isLoading: Bool = false
    
    // MARK: - Private Properties
    private let model = SystemLanguageModel.default
    private var session: LanguageModelSession?
    
    init() {
        Task {
            await checkModelAvailability()
            initializeSession()
        }
    }
    
    // MARK: - Public Methods
    func initializeSession() {
        if case .available = modelStatus {
            session = LanguageModelSession(model: model, instructions: "You are a knowledgeable and friendly travel planner.")
        }
    }
    
    func generateResponse() async {
        guard let session else {
            destination.name = "The AI model session is not available. Please check your device settings."
            destination.placesToVisit = []
            return
        }
        
        isLoading = true
        destination.name = ""
        destination.placesToVisit = []
        
        do {
            let prompt = "Suggest a travel location."
            let response = try await session.respond(to: prompt, generating: TravelDestination.self)
            destination.name = response.content.name
            destination.placesToVisit = response.content.placesToVisit
        } catch {
            print(error.localizedDescription)
            destination.name = "An unknown error occurred while creating a response.\(error.localizedDescription)"
            destination.placesToVisit = []
            initializeSession()
        }
        
        isLoading = false
    }
    
    // MARK: - Private Methods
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
