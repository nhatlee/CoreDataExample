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
    
    func togglePhotoFavorite(_ photo: PhotoEntity) {
        let viewContext = databaseManager.container.viewContext
        databaseManager.logger.debug("Start updating mocked favorite >>> \(photo.isFavorite) ...")

        viewContext.perform { [weak self] in
            photo.isFavorite.toggle()
            self?.save(viewContext)
        }
    }
    
    private func save(_ viewContext: NSManagedObjectContext) {
        do {
            try viewContext.save()
            databaseManager.logger.debug("Save mocked Successfully")
        } catch {
            databaseManager.logger.debug("Save mocked error: \(error)")
        }
    }
    
    func fetchFavoritePhotos() async throws -> [PhotoEntity] {
        let request = PhotoEntity.fetchFavoriteRequest()
        return try await databaseManager.fetchList(request: request)
    }
}
