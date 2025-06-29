//
//  PhotoListViewModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import CoreData
import Combine

@Observable
final class PhotoListViewModel {
    @ObservationIgnored
    private let photoUseCaseProvider: PhotoUseCaseProvider
    
    var isLoading = false
    var isFavoriteOnly: Bool = false
    var alert: PhotoListViewAlert?
    
    var isShowFavoriteList = false {
        didSet {
            fetchFovritePhotosFromDataBase()
        }
    }
    var favoritePhotos: [PhotoEntity] = []
    
    @ObservationIgnored
    var favoriteTask: Task<Void, Never>? {
        didSet {
            oldValue?.cancel()
        }
    }
    
    init(photoUseCaseProvider: PhotoUseCaseProvider) {
        self.photoUseCaseProvider = photoUseCaseProvider
    }
    
    func onViewDisappear() {
        favoriteTask?.cancel()
    }
    
    private func fetchFovritePhotosFromDataBase() {
        guard isFavoriteOnly else { return }
        
        favoriteTask = Task {
            guard !Task.isCancelled else { return }
            do {
                favoritePhotos = try await photoUseCaseProvider.fetchFavoritePhotos()
            } catch {
                alert = .fetchFavoritePhotosFailed(message: error.localizedDescription)
            }
        }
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
