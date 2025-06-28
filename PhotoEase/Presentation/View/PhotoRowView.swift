//
//  PhotoRowView.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import SwiftUI

struct PhotoRowView: View {
    let photo: PhotoEntity
    @State private var isFavorite: Bool = false
    
    var body: some View {
        HStack(spacing: 8) {
            PhotoImageLoaderView(photo.thumbnailUrl)
                .frame(maxWidth: 60, maxHeight: 60)
                .clipShape(Circle())
            
            Text(photo.title)
                .font(.title3)
                .fontWeight(.regular)
            Spacer()
            FavoriteButtton(isFavorite: $isFavorite) {
                
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
    }
}

#Preview {
    PhotoRowView(photo: PhotoModel.mocked.first!.asMockedPhotoEntity())
}
