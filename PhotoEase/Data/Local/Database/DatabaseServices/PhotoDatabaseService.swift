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
    func togglePhotoFavorite(_ photo: PhotoEntity)
    func fetchFavoritePhotos() async throws -> [PhotoEntity]
}

final class PhotoDataBaseServiceImplement: PhotoDatabaseService {
    private let manager = DataBaseManager.shared
    
    func fetchFavoritePhotos() async throws -> [PhotoEntity] {
        let request: NSFetchRequest<PhotoEntity> = PhotoEntity.fetchFavoriteRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \PhotoEntity.id, ascending: true)]
        request.predicate = NSPredicate(format: "isFavorite == true")
        let viewContext = manager.container.viewContext
        return try await viewContext.perform {
            try viewContext.fetch(request)
        }
    }
    
    func togglePhotoFavorite(_ photo: PhotoEntity) {
        let viewContext = manager.container.viewContext
        manager.logger.debug("Start updating favorite >>> \(photo.isFavorite) ...")

        viewContext.perform { [weak self] in
            photo.isFavorite.toggle()
            self?.save(viewContext)
        }
        manager.logger.debug("Successfully update favorite data isFavorite >>> \(photo.isFavorite)")
    }
    
    private func save(_ viewContext: NSManagedObjectContext) {
        do {
            try viewContext.save()
        } catch {
            manager.logger.debug("Save error: \(error)")
        }
    }
    
    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        try await manager.importData(from: propertiesList)
    }
}
