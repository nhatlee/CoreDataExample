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

    var alert: PhotoListViewAlert?
    
    var isShowFavoriteList = false {
        didSet {
            photoQuery = isShowFavoriteList ? NSPredicate(format: "isFavorite == true") : nil
            noPhotoMessage = isShowFavoriteList ? Constants.noFavoritePhotoMessage : Constants.noPhotoMessage
        }
    }
    
    var photoQuery: NSPredicate?
    
    var searchString: String = "" {
        didSet {
            photoQuery = searchString.isEmpty ? nil : NSPredicate(format: "title CONTAINS[c] %@", searchString)
        }
    }
    
    var noPhotoMessage = Constants.noPhotoMessage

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
                self?.toggleFavorite(photo)
            })
        } else {
            toggleFavorite(photo)
        }
    }
    
    func toggleFavorite(_ photo: PhotoEntity) {
        withAnimation {
            photo.isFavoriteBinding.wrappedValue.toggle()
        }
    }
}
