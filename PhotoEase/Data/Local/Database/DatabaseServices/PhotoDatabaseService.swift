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
}

final class PhotoDataBaseServiceImplement: PhotoDatabaseService {
    private let manager: DataBaseManager
    
    init(manager: DataBaseManager = DataBaseManager.shared) {
        self.manager = manager
    }

    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        try await manager.importData(from: propertiesList)
    }
}
