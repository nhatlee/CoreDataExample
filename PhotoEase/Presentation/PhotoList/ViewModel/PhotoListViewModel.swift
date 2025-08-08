//
//  PhotoListViewModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import CoreData
import SwiftUI

@MainActor @Observable
final class PhotoListViewModel {
    @ObservationIgnored
    private let photoUseCaseProvider: PhotoUseCaseProvider

    var isLoading = false

    var alert: PhotoAlert?

    var isShowFavoriteList = false {
        didSet {
            updateQuery()
            noPhotoMessage = isShowFavoriteList ? Constants.noFavoritePhotoMessage : Constants.noPhotoMessage
        }
    }

    var photoQuery: NSPredicate?

    var searchString: String = "" {
        didSet {
            updateQuery()
        }
    }

    var noPhotoMessage = Constants.noPhotoMessage

    init(photoUseCaseProvider: PhotoUseCaseProvider) {
        self.photoUseCaseProvider = photoUseCaseProvider
    }
    
    func isEmailValid(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return email.range(of: emailRegex, options: .regularExpression, range: nil, locale: nil) != nil
    }

    func fetchPhotos() async {
        do {
            isLoading = true
            try await photoUseCaseProvider.fetchPhotoList()
            isLoading = false
        } catch {
            isLoading = false
            self.alert = .fetchPhotoFailed(message: error.localizedDescription)
        }
    }

    func updateQuery() {
        let isSearching = !searchString.isEmpty
        switch (isShowFavoriteList, isSearching) {
        case (false, true):
            photoQuery = NSPredicate(format: Constants.searchQueryString, searchString)
        case (false, false):
            photoQuery = nil
        case (true, false):
            photoQuery = NSPredicate(format: Constants.favoriteQueryString)
        case (true, true):
            photoQuery = NSPredicate(format: Constants.combinedQueryString, searchString)
        }
    }
}
