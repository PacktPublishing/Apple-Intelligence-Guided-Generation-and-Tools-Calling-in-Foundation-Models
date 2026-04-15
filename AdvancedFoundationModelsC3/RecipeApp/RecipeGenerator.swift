//
//  RecipeGenerator.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import SwiftUI
import FoundationModels

struct RecipeGenerator: View {
    
    @State private var session = LanguageModelSession()
    @State private var messages: [RecipeMessage] = []
    @State private var userInput = ""
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                messageScrollView
                inputBar
            }
            .navigationTitle("DT Recipe Generator")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("New chat", systemImage: "square.and.pencil") {
                        startNewChat()
                    }
                    .disabled(messages.isEmpty)
                }
            }
        }
    }
    
    @ViewBuilder
    private var messageScrollView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(messages) { message in
                        MessageView(message: message)
                                .id(message.id)
                    }
                }
                .padding()
            }
            .onChange(of: messages.count) { _, _ in
                scrollToBottom(proxy: proxy)
            }
            .onChange(of: messages.last?.recipe) { _, _ in
                scrollToBottom(proxy: proxy)
            }
        }
    }
    
    private var inputBar: some View {
        HStack {
            TextField("Ask for a recipe", text: $userInput)
                .textFieldStyle(.roundedBorder)
                .focused($isInputFocused)
                .onSubmit {
                    sendMessage()
                }
            
            Button("Send", systemImage: "paperplane.fill") {
                sendMessage()
            }
            .disabled(userInput.isBlank)
        }
        .padding()
    }
    
    private func scrollToBottom(proxy: ScrollViewProxy) {
        guard let lastMessage = messages.last else { return }
        withAnimation {
            proxy.scrollTo(lastMessage.id, anchor: .bottom)
        }
    }
    
    private func sendMessage() {
        guard !userInput.isBlank else { return }
        
        let userMessage = RecipeMessage(role: .user, text: userInput)
        messages.append(userMessage)
        
        let prompt = "Generate a \(userInput) recipe."
        userInput = ""
        isInputFocused = false
        
        Task {
            await generateRecipe(with: prompt)
        }
    }
    
    private func generateRecipe(with prompt: String) async {
        do {
            let stream = session.streamResponse(generating: Recipe.self) {
                prompt
            }
            
            var assistantMessageIndex: Int?
            
            for try await update in stream {
                if let index = assistantMessageIndex {
                    messages[index].recipe = update.content
                } else {
                    messages.append(RecipeMessage(role: .assistant, text: "", recipe: update.content))
                    assistantMessageIndex = messages.count - 1
                }
            }
        } catch {
            messages.append(RecipeMessage(role: .assistant, text: "❌ Error: \(error.localizedDescription)"))
        }
    }
    
    private func startNewChat() {
        messages.removeAll()
        userInput = ""
        session = LanguageModelSession()
    }
}

#Preview {
    RecipeGenerator()
}
