//
//  ViewModel.swift
//  ImageLoader
//
//  Created by Eddie Gabriel on 12/18/25.
//

import Foundation
import Combine


@MainActor
@Observable
class ViewModel: ObservableObject {
  
  var imageURLs: [URL] = []
  
  var networkService = NetworkService()
  
  init() {
    Task {
      await getImages(count: 5000)
    }
  }
  
  func getImageURL() async {    
    do {
      if let url = try await networkService.fetchRandomImage() {
        imageURLs.append(url)
      }
    } catch {
      print(error.localizedDescription)
    }
  }
  
  func getImages(count: Int) async {
    // Creating a task group to run multiple network requests concurrently
    // Each task returns an optional URL (nil if the request fails)
    await withTaskGroup(of: URL?.self) { group in
      
      // Submit all tasks immediately, then they start running in parallel
      for _ in 0...count {
        group.addTask {
          do {
            return try await self.networkService.fetchRandomImage()
          } catch {
            print(error.localizedDescription)
            return nil
          }
        }
      }
      
      // Collect results as they complete, overcoming all the inherent issues with sequential loading
      for await url in group {
        if let url = url {
          imageURLs.append(url)
        }
      }
    }
  }
}
