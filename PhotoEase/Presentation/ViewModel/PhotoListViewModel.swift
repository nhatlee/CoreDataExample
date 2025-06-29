//
//  PhotoListViewModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import CoreData
import Combine

@MainActor @Observable
final class PhotoListViewModel {
    @ObservationIgnored
    private let photoUseCaseProvider: PhotoUseCaseProvider
    
    var isLoading = false

    var alert: PhotoListViewAlert?
    
    var isShowFavoriteList = false {
        didSet {
            fetchFavoritePhotosFromDataBase()
        }
    }
    var favoritePhotos: [PhotoEntity] = []
    
    @ObservationIgnored
    var tasks: [Task<Void, Never>] = []
    
    init(photoUseCaseProvider: PhotoUseCaseProvider) {
        self.photoUseCaseProvider = photoUseCaseProvider
    }
    
    func onViewDisappear() {
        tasks.forEach { $0.cancel() }
        tasks.removeAll()
    }
    
    func fetchFavoritePhotosFromDataBase() {
        guard isShowFavoriteList else { return }
        
        let task = Task {
            guard !Task.isCancelled else { return }
            do {
                favoritePhotos = try await photoUseCaseProvider.fetchFavoritePhotos()
            } catch {
                alert = .fetchFavoritePhotosFailed(message: error.localizedDescription)
            }
        }
        tasks.append(task)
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
    
    func perforToggleFavorite(_ photo: PhotoEntity) async {
        do {
            try await photoUseCaseProvider.togglePhotoFavorite(photo)
            /// We fetch favotire photos from database, each time user togle the start button on toolbar
            /// So that: if the app displaying the favorite list and user remove the favorite of the specific item
            /// Then we only need removed that item insted of fetch all from database(by call: fetchFovritePhotosFromDataBase())
            if isShowFavoriteList,
               let index = favoritePhotos.firstIndex(where: { $0.id == photo.id }) {
                favoritePhotos.remove(at: index)
            }
        } catch {
            alert = .toggleFavoriteFailed(message: error.localizedDescription)
        }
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
    
    private func toggleFavorite(_ photo: PhotoEntity) {
        let task = Task {
            guard !Task.isCancelled else { return }
            await perforToggleFavorite(photo)
        }
        tasks.append(task)
    }
}
