//
//  String+Extensions.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 11/4/25.
//

import Foundation

extension String {
    var isBlank: Bool {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
