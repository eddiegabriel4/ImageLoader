//
//  ContentView.swift
//  ImageLoader
//
//  Created by Eddie Gabriel on 12/18/25.
//

import SwiftUI

struct ContentView: View {
  @StateObject var viewModel = ViewModel()
  
  var columns: [GridItem] {
    return [GridItem(.flexible()), GridItem(.flexible())]
  }
  
  var body: some View {
    ScrollView {
      LazyVGrid(columns: columns, spacing: 8) {
        ForEach(viewModel.imageURLs.indices, id: \.self) { index in
          // Decided to use GeometryReader to get an exact reading for frame sizes below
          GeometryReader { geometry in
            AsyncImage(url: viewModel.imageURLs[index]) { image in
              image
                .resizable()
                .scaledToFill()
                .frame(width: geometry.size.width, height: geometry.size.width)
                .clipped()
                .cornerRadius(14)
            } placeholder: {
              RoundedRectangle(cornerRadius: 14)
                .frame(width: geometry.size.width, height: geometry.size.width)
                .foregroundStyle(.black)
            }
          }
          .aspectRatio(1, contentMode: .fit)
        }
      }
      .padding(.horizontal, 20)
    }
    .scrollClipDisabled(true)
    
    Spacer()
  }
}

#Preview {
  ContentView()
}
