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
    
    var photos: [PhotoModel] = []
    var isLoading = false
    var isFavoriteOnly: Bool = false
    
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
            print("Handle error: \(error)")
        }
    }
    
    func toggleFavorite(_ photo: PhotoEntity) {
        photoUseCaseProvider.togglePhotoFavorite(photo)
    }
}
