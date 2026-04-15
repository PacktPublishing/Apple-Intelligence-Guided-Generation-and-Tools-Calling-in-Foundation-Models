//
//  Quote.swift
//  AdvancedFoundationModelsC3
//
//  Created by DevTechie on 10/30/25.
//

import Foundation
import FoundationModels
import Playgrounds

@Generable
struct Quote: Decodable {
    let quote: String
    let author: String
}

#Playground {
  let session = LanguageModelSession()
  let response = try await session.respond(to: "Give me a JSON with quote and author for a random inpirational quote. ")
  let text = response.content
  let data = text.data(using: .utf8)!
  let quotes: [Quote] = try JSONDecoder().decode([Quote].self, from: data)
  print(quotes)
  print(text)
}
