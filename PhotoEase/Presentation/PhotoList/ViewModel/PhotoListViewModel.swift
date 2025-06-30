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
            photoQuery = isShowFavoriteList ? NSPredicate(format: "isFavorite == true") : nil
        }
    }
    
    var photoQuery: NSPredicate?

    var photos: [PhotoEntity] = []
    
    @ObservationIgnored
    var tasks: [Task<Void, Never>] = []
    
    init(photoUseCaseProvider: PhotoUseCaseProvider) {
        self.photoUseCaseProvider = photoUseCaseProvider
    }
    
    func onViewDisappear() {
        tasks.forEach { $0.cancel() }
        tasks.removeAll()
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
    
    func onFavoriteButtonPressed(_ photo: PhotoEntity) {
        if photo.isFavorite {
            alert = .confirmRemovedFavorite(confirmedAction: { [weak self] in
                guard let self else { return }
                asyncTask {
                    await self.toggleFavorite(photo)
                }
            })
        } else {
            asyncTask {
                await self.toggleFavorite(photo)
            }
        }
    }
    
    func toggleFavorite(_ photo: PhotoEntity) async {
        do {
            try await photoUseCaseProvider.togglePhotoFavorite(photo)
        } catch {
            alert = .toggleFavoriteFailed(message: error.localizedDescription)
        }
    }
    
    private func asyncTask(_ perform: @Sendable @escaping () async -> Void) {
        let task = Task {
            guard !Task.isCancelled else { return }
            await perform()
        }
        tasks.append(task)
    }
}
