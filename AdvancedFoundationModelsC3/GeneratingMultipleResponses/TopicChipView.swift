//
//  TopicChipView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/24/25.
//

import SwiftUI

struct TopicChipView: View {
    let topic: String
    let isGenerating: Bool
    let isCompleted: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            if isGenerating {
                ProgressView()
                    .scaleEffect(0.7)
            } else if isCompleted {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
                    .symbolEffect(.bounce, value: isCompleted)
            } else {
                Image(systemName: "circle")
                    .foregroundStyle(.secondary)
            }
            
            Text(topic)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .foregroundStyle(isGenerating ? Color.blue.opacity(0.1) : Color(.systemGray6))
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isGenerating ? Color.blue.opacity(0.5) : Color.clear, lineWidth: 1.5)
                }
        }
        .scaleEffect(isGenerating ? 1.05 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isGenerating)
    }
}

#Preview {
    TopicChipView(topic: "AI in SwiftUI", isGenerating: false, isCompleted: true)
}
