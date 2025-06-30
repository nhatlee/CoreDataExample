//
//  PhotoRepository.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
protocol PhotoRepository {
    func fetchPhotos() async throws
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws
}

final class PhotoRepositoryImplement: PhotoRepository {
    let remote: PhotoAPIServices
    let database: PhotoDatabaseService
    
    init(remote: PhotoAPIServices, database: PhotoDatabaseService) {
        self.remote = remote
        self.database = database
    }
    
    func fetchPhotos() async throws {
        let photos = try await remote.fetchPhotoList()
        try await database.importPhotos(from: photos)
    }
    
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws {
        try await database.togglePhotoFavorite(photo)
    }
}
