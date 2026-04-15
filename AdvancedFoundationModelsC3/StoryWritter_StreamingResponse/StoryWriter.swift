//
//  StoryWriter.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/27/25.
//

import SwiftUI

struct StoryWriter: View {
    
    @State private var viewModel = StoryWriterViewModel()
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.pink.opacity(0.2), .blue.opacity(0.2)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // header
                headerView
                    .padding(.horizontal)
                    .padding(.top, 8)
                
                // content
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        if viewModel.outputText.isEmpty || viewModel.outputText.starts(with: "Model") {
                            placeholderView
                        } else {
                            storyContentView
                        }
                    }
                    .padding()
                    .animation(.easeInOut(duration: 0.3), value: viewModel.outputText)
                }
                .defaultScrollAnchor(.bottom)
                .scrollDismissesKeyboard(.interactively)
                
                // input area
                inputAreaView
            }
        }
    }
    
    @ViewBuilder
    fileprivate var headerView: some View {
        HStack {
            Text("Story Writer")
                .font(.title.bold())
            
            Spacer()
            
            Image(systemName: "doc.text.fill")
                .font(.title2)
                .foregroundStyle(.blue.gradient.opacity(0.8))
                .symbolEffect(.pulse, value: viewModel.isGenerating)
        }
        .padding(.vertical, 12)
    }
    
    @ViewBuilder
    fileprivate var placeholderView: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "sparkles.rectangle.stack")
                .font(.system(size: 60))
                .foregroundStyle(.blue.gradient)
                .symbolEffect(.bounce, value: viewModel.inputText.isEmpty)
            
            VStack(spacing: 8) {
                Text("Ready to write")
                    .font(.title2.bold())
                
                Text("Enter a topic below to generate a creative story.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
    
    @ViewBuilder
    fileprivate var storyContentView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Generating Story", systemImage: "doc.richtext")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                
                Spacer()
                
                if viewModel.isGenerating {
                    HStack(spacing: 6) {
                        ProgressView()
                            .controlSize(.small)
                        
                        Text("Writing...")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(.bottom, 4)
            
            if let text = try? AttributedString(styledMarkdown: viewModel.outputText) {
                Text(text)
                    .padding(10)
                //.font(.body)
                    .lineSpacing(6)
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
            } else {
                Text(viewModel.outputText)
                    .padding(10)
                    .font(.body)
                    .lineSpacing(6)
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .foregroundStyle(Color(.secondarySystemBackground))
                .shadow(radius: 8, y: 5)
        }
    }
    
    @ViewBuilder
    fileprivate var inputAreaView: some View {
        VStack(spacing: 0) {
            Divider()
            
            HStack(spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundStyle(.yellow.gradient)
                        .imageScale(.medium)
                    
                    TextField("Enter topic here", text: $viewModel.inputText, axis: .vertical)
                        .textFieldStyle(.plain)
                        .lineLimit(1...3)
                        .focused($isTextFieldFocused)
                        .disabled(viewModel.isGenerating)
                    
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.tertiarySystemBackground))
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isTextFieldFocused ? Color.blue.opacity(0.5) : Color.clear, lineWidth: 2)
                        .animation(.easeInOut(duration: 0.2), value: isTextFieldFocused)
                }
                
                Button {
                    isTextFieldFocused = false
                    Task {
                        await viewModel.generateStory()
                    }
                } label: {
                    Image(systemName: viewModel.isGenerating ? "stop.circle.fill" : "paperplane.circle.fill")
                        .font(.title2)
                        .foregroundStyle(viewModel.inputText.isEmpty ? Color.gray.gradient : Color.blue.gradient)
                        .rotationEffect(.degrees(45))
                        .symbolEffect(.bounce, value: viewModel.inputText)
                }
                .disabled(viewModel.inputText.isEmpty)
                .scaleEffect(viewModel.inputText.isEmpty ? 0.9 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: viewModel.inputText.isEmpty)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)
        }
    }
}

#Preview {
    StoryWriter()
}
