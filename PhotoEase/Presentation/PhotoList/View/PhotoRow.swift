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
    
    var onPhotoSelected: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 8) {
            content
            FavoriteToggleButtonView(isFavorite: $isFavorite)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .listRowInsets(EdgeInsets())
    }
    
    private var content: some View {
        Group {
            PhotoImageLoaderView(thumbnailUrl)
                .frame(maxWidth: 60, maxHeight: 60)
                .clipShape(Circle())
            
            Text(title)
                .font(.title3)
                .fontWeight(.regular)
            Spacer()
        }
        .onTapGesture {
            onPhotoSelected?()
        }
    }
}

#Preview {
    @Previewable @State var photo = PhotoEntity.preview
    PhotoRow(title: photo.title, thumbnailUrl: photo.thumbnailUrl, isFavorite: photo.isFavoriteBinding)
}
