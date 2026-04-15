//
//  WeatherSampleView.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/6/25.
//

import SwiftUI

struct WeatherSampleView: View {
    @State private var vm = WeatherViewModel()
    var body: some View {
        VStack {
            TextField("Enter city", text: $vm.city)
                .textFieldStyle(.roundedBorder)
                .padding()
            
            Button("Get Weather") {
                Task {
                    await vm.loadWeather()
                }
            }
            
            Text(vm.tempreature)
                .font(.system(size: 50, weight: .bold))
            
            Text(vm.description)
                .font(.title2)
        }
        .padding()
    }
}

#Preview {
    WeatherSampleView()
}
