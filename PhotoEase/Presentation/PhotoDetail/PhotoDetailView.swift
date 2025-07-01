//
//  PhotoDetailView.swift
//  PhotoEase
//
//  Created by Alex on 30/6/25.
//

import SwiftUI

struct PhotoDetailView: View {
    let photo: PhotoEntity
    @State private var isFavorite: Bool = false
    
    var body: some View {
        VStack(spacing: 60) {
            PhotoImageLoaderView(photo.url)
                .accessibilityIdentifier("photoImage")
            Text("Title: \(photo.title)")
                .font(.title3)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityIdentifier("photoTitle")
        }
        .padding(.horizontal, 30)
        .navigationTitle("Photo Detail")
        .toolbar(content: toolbarContent)
        .onAppear {
            isFavorite = photo.isFavorite
        }
        .onChange(of: isFavorite) { oldValue, newValue in
            photo.isFavoriteBinding.wrappedValue = newValue
        }
    }
    
    private func toolbarContent() -> some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            FavoriteToggleButtonView(isFavorite: $isFavorite)
                .accessibilityLabel("favoriteToggleButton")
        }
    }
}

#Preview {
    NavigationStack {
        PhotoDetailView(photo: .preview)
    }
}
