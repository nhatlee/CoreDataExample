//
//  PhotoEntity.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import CoreData
import SwiftUI

final class PhotoEntity: NSManagedObject {
    @NSManaged var albumId: Int64
    @NSManaged var id: Int64
    @NSManaged var title: String
    @NSManaged var url: String
    @NSManaged var thumbnailUrl: String
    @NSManaged var isFavorite: Bool
}

extension PhotoEntity {
    var isFavoriteBinding: Binding<Bool> {
        Binding<Bool>(
            get: { self.isFavorite },
            set: { newValue in
                self.isFavorite = newValue
                try? self.managedObjectContext?.save()
            }
        )
    }
    
    @discardableResult
    static func makePreviews(count: Int) -> [PhotoEntity] {
        var photosEntites = [PhotoEntity]()
        let viewContext = DataBaseManager.preview.container.viewContext
        for index in 0..<count {
            let photo = PhotoEntity(context: viewContext)
            photo.albumId = Int64(index)
            photo.id = Int64(index)
            photo.title = "accusamus beatae ad facilis cum similique qui sunt \(index)"
            photo.url = "https://dummyimage.com/600/92c952"
            photo.thumbnailUrl = "https://dummyimage.com/150/92c952"
            photosEntites.append(photo)
        }
        return photosEntites
    }
    
    static func fetchFavoriteRequest() -> NSFetchRequest<PhotoEntity> {
        let fetchRequest = NSFetchRequest<PhotoEntity>(entityName: "PhotoEntity")
        fetchRequest.predicate = NSPredicate(format: "isFavorite == true")
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \PhotoEntity.id, ascending: true)]
        return fetchRequest
    }
    
    static func fetchRequest(id: Int64) -> NSFetchRequest<PhotoEntity> {
        let fetchRequest = NSFetchRequest<PhotoEntity>(entityName: "PhotoEntity")
        fetchRequest.predicate = NSPredicate(format: "id == %lld", id)
        return fetchRequest
    }
    
    static var preview: PhotoEntity {
        makePreviews(count: 1)[0]
    }

}
