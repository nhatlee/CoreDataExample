//
//  PhotoListViewModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
enum PhotoListViewError: Equatable {
    case fetchPhotoFailed(message: String)
}

@Observable
final class PhotoListViewModel {
    @ObservationIgnored
    private let photoUseCaseProvider: PhotoUseCaseProvider
    
    var isLoading = false
    var isFavoriteOnly: Bool = false
    var error: PhotoListViewError?
    
    init(photoUseCaseProvider: PhotoUseCaseProvider) {
        self.photoUseCaseProvider = photoUseCaseProvider
    }
    
    func fetchPhotos() async {
        do {
            isLoading = true
            try await photoUseCaseProvider.fetchPhotoList()
            isLoading = false
        } catch {
            isLoading = false
            self.error = .fetchPhotoFailed(message: error.localizedDescription)
        }
    }
    
    func toggleFavorite(_ photo: PhotoEntity) {
        photoUseCaseProvider.togglePhotoFavorite(photo)
    }
}
