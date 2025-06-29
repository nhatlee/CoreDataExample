//
//  PhotoRepository+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

class PhotoRepositoryMocked: PhotoRepository {
    let remote: PhotoAPIServices
    let databaseService: PhotoDatabaseService
    init(
        remote: PhotoAPIServices,
        databaseService: PhotoDatabaseService = PhotDatabaseServiceMocked()
    ) {
        self.remote = remote
        self.databaseService = databaseService
    }
    
    func fetchPhotos() async throws {
        let photos = try await remote.fetchPhotoList()
        try await databaseService.importPhotos(from: photos)
    }
    
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws {
        try await databaseService.togglePhotoFavorite(photo)
    }
    
    func fetchFavoritePhotos() async throws -> [PhotoEntity] {
        try await databaseService.fetchFavoritePhotos()
    }
}
