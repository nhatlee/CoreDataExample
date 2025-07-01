//
//  PhotoListViewError.swift
//  PhotoEase
//
//  Created by Alex on 29/6/25.
//

import SwiftUI
enum PhotoAlert {
    case fetchPhotoFailed(message: String)
    case confirmRemovedFavorite(confirmedAction: () -> Void)
}

extension PhotoAlert: CustomAlertProtocol {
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
    
    var buttons: [AlertButton] {
        switch self {
        case .fetchPhotoFailed:
            return [AlertButton(title: "Close")]
        case .confirmRemovedFavorite(let onconfirmPressed):
            return [
                AlertButton(title: "Cancel"),
                AlertButton(title: "Sure", role: .destructive, action: {
                    onconfirmPressed()
                })
            ]
        }
    }
}
