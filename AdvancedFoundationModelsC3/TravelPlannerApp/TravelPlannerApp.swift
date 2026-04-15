//
//  TravelPlannerApp.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/30/25.
//

import SwiftUI

struct TravelPlannerApp: View {
    @State private var viewModel = TravelPlannerViewModel()
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.pink.opacity(0.2), .blue.opacity(0.2)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    switch viewModel.modelStatus {
                    case .available:
                        destinationDisplayView
                            .transition(.opacity)
                    case .unavailable(let reason):
                        ContentUnavailableView("AI Model is not available.", systemImage: "exclamationmark.triangle", description: Text(reason))
                    case .checking:
                        ProgressView()
                            .scaleEffect(1.5)
                        Text("Checking if the AI Model is ready...")
                            .foregroundStyle(.secondary)
                            .padding(.top)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("AI Travel Planner")
            .safeAreaInset(edge: .bottom) {
                Button {
                    Task {
                        await viewModel.generateResponse()
                    }
                } label: {
                    Text(viewModel.isLoading ? "Generating..." : "Find a New Travel Destination")
                        .font(.headline)
                        .padding()
                        
                }
                .buttonStyle(.glassProminent)
                .disabled(viewModel.isLoading)
                .padding(.bottom)
            }
        }
    }
    
    @ViewBuilder
    private var destinationDisplayView: some View {
        VStack(spacing: 20) {
            ZStack(alignment: .bottom) {
                if viewModel.isLoading {
                    ProgressView("Finding next vacation spot...")
                        .font(.headline)
                        .padding()
                } else {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(viewModel.destination.name)
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.leading)
                            .transition(.opacity)
                            .padding(.bottom, 5)
                        
                        Text("Places to visit:")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        ScrollView {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(viewModel.destination.placesToVisit, id: \.self) { place in
                                    HStack(alignment: .top) {
                                        Image(systemName: "mappin.circle.fill")
                                            .foregroundStyle(.blue.gradient)
                                        
                                        Text(place)
                                            .font(.body)
                                    }
                                }
                            }
                        }
                    }
                    .padding()
                    .transition(.opacity)
                }
            }
            .frame(maxWidth: .infinity)
            .animation(.easeInOut(duration: 0.5), value: viewModel.isLoading)
        }
    }
}

#Preview {
    TravelPlannerApp()
}
