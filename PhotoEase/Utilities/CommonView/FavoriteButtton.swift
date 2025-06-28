//
//  FavoriteButtton.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import SwiftUI

struct FavoriteButtton: View {
    @Binding var isFavorite: Bool
    var action: () -> Void
    var body: some View {
        Button {
            withAnimation {
                isFavorite.toggle()
                action()
            }
        } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
        }
    }
}

#Preview {
    FavoriteButtton(isFavorite: .constant(true)) {
        
    }
}
