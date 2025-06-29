//
//  PhotoListViewError.swift
//  PhotoEase
//
//  Created by Alex on 29/6/25.
//

import SwiftUI
enum PhotoListViewAlert {
    case fetchPhotoFailed(message: String)
    case confirmRemovedFavorite(confirmedAction: () -> Void)
    case fetchFavoritePhotosFailed(message: String)
}

extension PhotoListViewAlert: CustomAlertProtocol {
    var title: String {
        switch self {
        case .fetchPhotoFailed,
                .fetchFavoritePhotosFailed:
            return "Error"
        case .confirmRemovedFavorite:
            return ""
        }
    }
    var subtitle: String? {
        switch self {
        case .fetchPhotoFailed(let message),
                .fetchFavoritePhotosFailed(let message):
            return message
        case .confirmRemovedFavorite:
            return "Are you sure to\ndislike this photo?"
        }
    }
    var buttons: AnyView {
        AnyView(getButtons)
    }
    
    @ViewBuilder private var getButtons: some View {
        switch self {
        case .fetchPhotoFailed,
                .fetchFavoritePhotosFailed:
            Button("Close") {}
        case .confirmRemovedFavorite(let onconfirmPressed):
            Button("Cancel", role: .cancel) {}
            Button("Sure", role: .destructive) {
                onconfirmPressed()
            }
            
        }
    }
}
