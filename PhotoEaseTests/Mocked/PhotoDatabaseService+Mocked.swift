//
//  PhotoDatabaseService+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase
import CoreData

class PhotDatabaseServiceMocked: PhotoDatabaseService {
    let databaseManager = DataBaseManager.preview
    
    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        try await databaseManager.importData(from: propertiesList)
    }
    
    func togglePhotoFavorite(_ photo: PhotoEntity) async throws {
       try await databaseManager.update {
            photo.isFavorite.toggle()
        }
    }
    
    func fetchFavoritePhotos() async throws -> [PhotoEntity] {
        let request = PhotoEntity.fetchFavoriteRequest()
        return try await databaseManager.fetchList(request: request)
    }
}
