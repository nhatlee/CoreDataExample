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
}

extension PhotoListViewAlert: CustomAlertProtocol {
    var title: String {
        switch self {
        case .fetchPhotoFailed:
            return "Error"
        case .confirmRemovedFavorite:
            return ""
        }
    }
    var subtitle: String? {
        switch self {
        case .fetchPhotoFailed(let message):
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
        case .fetchPhotoFailed:
            Button("Close") {}
        case .confirmRemovedFavorite(let onconfirmPressed):
            Button("Cancel", role: .cancel) {}
            Button("Sure", role: .destructive) {
                onconfirmPressed()
            }

        }
    }
}
