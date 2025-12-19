//
//  NetworkService.swift
//  ImageLoader
//
//  Created by Eddie Gabriel on 12/18/25.
//

import Foundation

class NetworkService {
  var url = "https://dog.ceo/api/breeds/image/random"
  
  func fetchRandomImage() async throws -> URL? {
    guard let url = URL(string: url) else {
      throw NetworkError.invalidURL
    }
    
    let (data, response) = try await URLSession.shared.data(from: url)
    
    guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
      throw NetworkError.requestFailed
    }
    
    do {
      let decodedData = try JSONDecoder().decode(ImageResponse.self, from: data)
      return URL(string: decodedData.message)
    } catch {
      throw NetworkError.decodingError
    }
  }
}

struct ImageResponse: Codable {
  var message: String
}

enum NetworkError: Error, LocalizedError {
  case invalidURL
  case decodingError
  case requestFailed
  
  var errorDescription: String? {
    switch self {
    case .invalidURL:
      return "url invalid"
    case .decodingError:
      return "error decoding"
    case .requestFailed:
      return "request failed"
    }
  }
}
