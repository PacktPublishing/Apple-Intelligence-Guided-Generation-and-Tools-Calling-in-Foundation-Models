//
//  StarRatingView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/3/25.
//
import SwiftUI

struct StarRatingView: View {
    
    let rating: Double // range 0.0 to 5.0
    @State private var animatedRating: Double = 0.0
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<5) { index in
                starView(for: index)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.6)) {
                animatedRating = rating
            }
        }
        .onChange(of: rating) { _, newRating in
            withAnimation(.easeInOut(duration: 0.6)) {
                animatedRating = rating
            }
        }
    }
    
    @ViewBuilder
    private func starView(for index: Int) -> some View {
        let fillAmount = min(max(animatedRating - Double(index) , 0), 1)
        
        ZStack {
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.gray.gradient.opacity(0.3))
            
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(
                    LinearGradient(colors: [.yellow, .orange], startPoint: .leading, endPoint: .trailing)
                )
                .mask {
                    GeometryReader { geometry in
                        Rectangle()
                            .frame(width: geometry.size.width * fillAmount)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
        }
        .frame(width: 30, height: 30)
    }
}

#Preview {
    VStack(spacing: 20) {
        StarRatingView(rating: 4.7)
        StarRatingView(rating: 3.9)
        StarRatingView(rating: 2.9)
        StarRatingView(rating: 1.5)
        StarRatingView(rating: 2.9)
    }
    .padding()
}
