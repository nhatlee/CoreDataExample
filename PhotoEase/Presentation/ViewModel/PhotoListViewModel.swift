//
//  PhotoListViewModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

@Observable
final class PhotoListViewModel {
    @ObservationIgnored
    private let photoUseCaseProvider: PhotoUseCaseProvider
    
    var isLoading = false
    var isFavoriteOnly: Bool = false
    var alert: PhotoListViewAlert?
    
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
            self.alert = .fetchPhotoFailed(message: error.localizedDescription)
        }
    }
    
    func toggleFavorite(_ photo: PhotoEntity) {
        photoUseCaseProvider.togglePhotoFavorite(photo)
    }
    
    func onFavoriteButtonPressed(_ photo: PhotoEntity) {
        if photo.isFavorite {
            alert = .confirmRemovedFavorite(confirmedAction: { [weak self] in
                self?.toggleFavorite(photo)
            })
        } else {
            toggleFavorite(photo)
        }
    }
}
