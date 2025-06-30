//
//  FavoriteToggleButton.swift
//  PhotoEase
//
//  Created by Alex on 30/6/25.
//

import SwiftUI

struct FavoriteToggleButtonView: View {
    @State private var alert: PhotoAlert?
    @Binding var isFavorite: Bool
    
    var body: some View {
        Button {
            onFavoriteButtonPressed()
        } label: {
            Image(systemName: isFavorite ? "star.fill" : "star")
        }
        .symbolEffect(.bounce, value: isFavorite)
        .customAlert(alert: $alert)
    }
    
    func onFavoriteButtonPressed() {
        if isFavorite {
            alert = .confirmRemovedFavorite(confirmedAction: {
                toggleFavorite()
            })
        } else {
            toggleFavorite()
        }
    }
    
    func toggleFavorite() {
        withAnimation {
            isFavorite.toggle()
        }
    }
    
}

#Preview {
    @Previewable @State var isFavorite: Bool = false
    FavoriteToggleButtonView(isFavorite: $isFavorite)
}
