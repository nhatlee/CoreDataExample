//
//  PhotoRow.swift
//  PhotoEase
//
//  Created by Alex on 30/6/25.
//
import SwiftUI

struct PhotoRow: View {
    let title: String
    let thumbnailUrl: String
    @Binding var isFavorite: Bool
    
    var onFavoriteButtonPressed: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 8) {
            PhotoImageLoaderView(thumbnailUrl)
                .frame(maxWidth: 60, maxHeight: 60)
                .clipShape(Circle())
            
            Text(title)
                .font(.title3)
                .fontWeight(.regular)
            Spacer()
            favoriteButtonView()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .listRowInsets(EdgeInsets())
    }
    
    private func favoriteButtonView() -> some View {
        Button {
            onFavoriteButtonPressed?()
        } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
        }
        .symbolEffect(.bounce, value: isFavorite)
    }
}

#Preview {
    @Previewable @State var photo = PhotoEntity.preview
    PhotoRow(title: photo.title, thumbnailUrl: photo.thumbnailUrl, isFavorite: photo.isFavoriteBinding, onFavoriteButtonPressed: nil)
}
