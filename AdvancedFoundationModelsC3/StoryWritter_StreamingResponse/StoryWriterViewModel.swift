//
//  StoryWriterViewModel.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/27/25.
//

import Foundation
import FoundationModels
import Observation

@Observable
final class StoryWriterViewModel {
    var inputText = ""
    var outputText = ""
    var isGenerating: Bool = false
    private var model = SystemLanguageModel.default
    
    init() {
        checkModelAvailability()
    }
    
    func checkModelAvailability() {
        switch model.availability {
        case .available:
            outputText = "Model is available. New Story will appear here."
            
        case .unavailable(.deviceNotEligible):
            outputText = "Model is not available. Device is not eligible for Apple Intelligence."
            
        case .unavailable(.appleIntelligenceNotEnabled):
            outputText = "Model is not available. Apple Intelligence is not enabled on this device."
            
        case .unavailable(.modelNotReady):
            outputText = "Model is not ready yet, please try again in few minutes."
            
        case .unavailable:
            outputText = "Model is not available due to unknown error. Please try again."
        }
    }
    
    func generateStory() async {
        let instructions =  """
    You are a friendly children story writing assistant. Write a creative, engaging story on the given topic with a clear introduction, body, and conclusion. Don't add greeting.
    """
        
        let session = LanguageModelSession(instructions: instructions)
        isGenerating = true
        
        do {
            outputText = ""
            let streamData = session.streamResponse(to: inputText)
            
            for try await stream in streamData {
                outputText = stream.content
                
                /*
                 
                 I
                 I like
                 I like to
                 I like to learn
                 I like to learn on
                 I like to learn on DevTechie.com
                 
                 */
            }
            
        } catch {
            outputText = "Error generating story. Please try again. \(error.localizedDescription)"
        }
        
        isGenerating = false
    }
}
