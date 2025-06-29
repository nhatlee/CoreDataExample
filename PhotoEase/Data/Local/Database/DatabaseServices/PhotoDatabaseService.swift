//
//  PhotoDatabaseService.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import CoreData
import OSLog

protocol PhotoDatabaseService {
    func importPhotos(from propertiesList: [PhotoModel]) async throws
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws
    func fetchFavoritePhotos() async throws -> [PhotoEntity]
}

final class PhotoDataBaseServiceImplement: PhotoDatabaseService {
    private let manager = DataBaseManager.shared
    
    func fetchFavoritePhotos() async throws -> [PhotoEntity] {
        let request: NSFetchRequest<PhotoEntity> = PhotoEntity.fetchFavoriteRequest()
        return try await manager.fetchList(request: request)
    }
    
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws {
        try await manager.update {
            photo.isFavorite.toggle()
        }
    }
    
    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        try await manager.importData(from: propertiesList)
    }
}
