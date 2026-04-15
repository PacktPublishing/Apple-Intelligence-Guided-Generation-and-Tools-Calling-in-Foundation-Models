//
//  ResponseCardView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/25/25.
//

import SwiftUI

struct ResponseCardView: View {
    let essay: GeneratedEssay
    @State private var isExpanded: Bool = false
    @State private var attributedContent: AttributedString?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "doc.text.fill")
                    .foregroundStyle(.blue)
                    .symbolEffect(.pulse, value: isExpanded)
                
                if let styledTopic = try? AttributedString(styledMarkdown: essay.topic) {
                    Text(styledTopic)
                        .font(.headline)
                        .fontWeight(.semibold)
                } else {
                    Text(essay.topic)
                        .font(.headline)
                        .fontWeight(.semibold)
                }
                
                Spacer()
                
                Button {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                        isExpanded.toggle()
                    }
                } label: {
                    Image(systemName: isExpanded ? "chevron.up.circle.fill" : "chevron.down.circle.fill")
                        .foregroundStyle(.blue)
                        .symbolEffect(.bounce, value: isExpanded)
                }
            }
            
            Divider()
            
            if let attributedContent = attributedContent {
                Text(attributedContent)
                    .lineLimit(isExpanded ? nil : 3)
                    .animation(.easeInOut(duration: 0.3), value: isExpanded)
            } else {
                Text(essay.content)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineLimit(isExpanded ? nil : 3)
                    .animation(.easeInOut(duration: 0.3), value: isExpanded)
            }
            
            HStack(spacing: 4) {
                Image(systemName: "clock.fill")
                    .font(.caption2)
                
                Text(formatGenerationTime(essay.generationTime))
                    .font(.caption)
            }
            .foregroundStyle(.secondary)
        }
        .padding(20)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.5), radius: 10, y: 5)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color(.systemGray5), lineWidth: 1)
        }
        .onAppear {
            attributedContent = try? AttributedString(styledMarkdown: essay.content)
        }
    }
    
    private func formatGenerationTime(_ time: TimeInterval) -> String {
        if time < 1 {
            return String(format: "%.0fms", time * 1000)
        } else if time < 60 {
            return String(format: "%.0fs", time)
        } else {
            let minute = Int(time) / 60
            let seconds = Int(time.truncatingRemainder(dividingBy: 60))
            return String(format: "%dm : %ds", minute, seconds)
        }
    }
}

#Preview {
    ResponseCardView(essay: .init(topic: "AI in Education", content: "Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.Some sample essay data will go here.", generationTime: 90))
}
