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
}

final class PhotoDataBaseServiceImplement: PhotoDatabaseService {
    private let manager = DataBaseManager.shared
    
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
    
    /// Uses `NSBatchInsertRequest` to import a JSON dictionary into the Core Data store on a private queue.
    func importPhotos(from propertiesList: [PhotoModel]) async throws {
        guard !propertiesList.isEmpty else { return }

        let taskContext = manager.newTaskContext()
        // Add name and author to identify source of persistent history changes.
        taskContext.name = "importContext"
        taskContext.transactionAuthor = "importQuakes"

        /// - Tag: performAndWait
        try await taskContext.perform { [weak self] in
            guard let self else { return }
            // Execute the batch insert.
            /// - Tag: batchInsertRequest
            let batchInsertRequest = newBatchInsertRequest(with: propertiesList)
            if let fetchResult = try? taskContext.execute(batchInsertRequest),
               let batchInsertResult = fetchResult as? NSBatchInsertResult,
               let success = batchInsertResult.result as? Bool, success {
                return
            }
            manager.logger.debug("Failed to execute batch insert request.")
            throw DatabaseError.batchInsertError
        }
        manager.logger.debug("Successfully inserted data.")
    }
    
    private func newBatchInsertRequest(with propertyList: [PhotoModel]) -> NSBatchInsertRequest {
        var index = 0
        let total = propertyList.count

        // Provide one dictionary at a time when the closure is called.
        let batchInsertRequest = NSBatchInsertRequest(entity: PhotoEntity.entity(), dictionaryHandler: { dictionary in
            guard index < total else { return true }
            dictionary.addEntries(from: propertyList[index].dictionaryValue)
            index += 1
            return false
        })
        return batchInsertRequest
    }
}


