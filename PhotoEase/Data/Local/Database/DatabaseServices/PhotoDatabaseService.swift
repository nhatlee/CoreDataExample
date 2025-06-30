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
}

final class PhotoDataBaseServiceImplement: PhotoDatabaseService {
    private let manager = DataBaseManager.shared
    
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws {
        try await manager.update {
            photo.isFavorite.toggle()
        }
    }
    
    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        try await manager.importData(from: propertiesList)
    }
}
