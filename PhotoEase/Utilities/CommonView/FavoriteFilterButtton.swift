//
//  FavoriteButtton.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import SwiftUI

struct FavoriteFilterButtton: View {
    @Binding var isFavorite: Bool
    var body: some View {
        Button {
            withAnimation {
                isFavorite.toggle()
            }
        } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
        }
    }
}

#Preview {
    FavoriteFilterButtton(isFavorite: .constant(true))
}
