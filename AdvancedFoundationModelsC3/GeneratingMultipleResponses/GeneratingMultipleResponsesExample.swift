//
//  GeneratingMultipleResponsesExample.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/24/25.
//
import FoundationModels
import SwiftUI

struct GeneratingMultipleResponsesExample: View {
    @State private var session = LanguageModelSession(instructions: "You are a friendly essay writer. Write an essay on the given topic.")
    
    @State private var generationOptions = GenerationOptions(temperature: 1.0)
    @State private var generatedResponses: [GeneratedEssay] = []
    @State private var isGenerating: Bool = false
    @State private var currentGeneratingIndex: Int? = nil
    @State private var showError = false
    @State private var errorMessage: String = ""
    
    let topics = ["AI in classroom", "Data Privacy", "E-sports in schools", "Gig Economy"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(.systemBackground),
                             Color(.systemGray5).opacity(0.5)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        headerView
                        topicChipsView
                        responsesView
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
                .refreshable {
                    clearGeneratedResponses()
                }
            }
            .navigationTitle("AI Essay Generator")
            .toolbarTitleDisplayMode(.large)
            .safeAreaInset(edge: .bottom) {
                 generateButton
                 .padding(.horizontal)
                 .padding(.bottom, 8)
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
        }
    }
    
    @ViewBuilder
    private var headerView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Generate Essays")
                .font(.title2.bold())
                
            
            Text("Topics to generate AI Powered Essay!")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    @ViewBuilder
    private var topicChipsView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(Array(topics.enumerated()), id: \.offset) { index, topic in
                    TopicChipView(topic: topic, isGenerating: currentGeneratingIndex == index, isCompleted: generatedResponses.contains(where: { $0.topic == topic }))
                }
            }
            .padding(4)
        }
    }
    
    @ViewBuilder
    private var responsesView: some View {
        LazyVStack(spacing: 16) {
            ForEach(Array(generatedResponses.enumerated()), id: \.element) { index , essay in
                ResponseCardView(essay: essay)
                    .transition(.asymmetric(insertion: .scale(scale: 0.8), removal: .opacity))
                    .animation(.spring(response: 0.6, dampingFraction: 0.8).delay(Double(index) * 0.1), value: generatedResponses)
            }
        }
    }
    
    @ViewBuilder
    private var generateButton: some View {
        Button {
            generateEssay()
        } label: {
            HStack(spacing: 12) {
                if isGenerating {
                    ProgressView()
                        .tint(.white)
                } else {
                    Image(systemName: "sparkles")
                        .symbolEffect(.bounce, value: isGenerating)
                }
                
                Text(isGenerating ? "Generating..." : "Generate Essays")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(colors: isGenerating ? [Color.gray, Color.gray.opacity(0.8)] : [Color.blue, Color.blue.opacity(0.8)], startPoint: .leading, endPoint: .trailing)
                    )
                    .shadow(color: Color.blue.opacity(0.3), radius: 8, y: 4)
            }
            .foregroundStyle(.white)
        }
        .disabled(isGenerating)
        .scaleEffect(isGenerating ? 0.98 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isGenerating)
    }
    
    private func generateEssay() {
        isGenerating = true
        
        Task {
            do {
                for (index, topic) in topics.enumerated() {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        currentGeneratingIndex = index
                    }
                    
                    let startTime = Date()
                    
                    let response = try await session.respond(to: "Topic \(topic)", options: generationOptions)
                    
                    let endTime = Date()
                    
                    let generationTime = endTime.timeIntervalSince(startTime)
                    
                    let essay = GeneratedEssay(topic: topic, content: response.content, generationTime: generationTime)
                    
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        generatedResponses.append(essay)
                    }
                    
                    try await Task.sleep(for: .milliseconds(300))
                }
                
                withAnimation {
                    currentGeneratingIndex = nil
                    isGenerating = false
                }
            } catch LanguageModelSession.GenerationError.exceededContextWindowSize {
                handleError("Sesion context exceeded. Start fresh session.")
                session = LanguageModelSession(instructions: "You are a friendly essay writer. Write an essay on the given topic.")
            } catch {
                handleError("Failed to generate essays: \(error.localizedDescription)")
            }
        }
    }
    
    private func handleError(_ message: String) {
        errorMessage = message
        showError = true
        isGenerating = false
        currentGeneratingIndex = nil
    }
    
    private func clearGeneratedResponses() {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            generatedResponses.removeAll()
        }
    }
}

#Preview {
    GeneratingMultipleResponsesExample()
}
