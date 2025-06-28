//
//  PhotoEntity.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import CoreData

final class PhotoEntity: NSManagedObject {
    @NSManaged var albumId: Int64
    @NSManaged var id: Int64
    @NSManaged var title: String
    @NSManaged var url: String
    @NSManaged var thumbnailUrl: String
    @NSManaged var isFavorite: Bool
}

extension PhotoEntity {
    @discardableResult
    static func makePreviews(count: Int) -> [PhotoEntity] {
        var photosEntites = [PhotoEntity]()
        let viewContext = DataBaseManager.preview.container.viewContext
        for index in 0..<count {
            let photo = PhotoEntity(context: viewContext)
            photo.albumId = Int64(index)
            photo.id = Int64(index)
            photo.title = "Photo title \(index)"
            photo.url = "https://dummyimage.com/600/92c952"
            photo.thumbnailUrl = "https://dummyimage.com/150/92c952"
            photosEntites.append(photo)
        }
        return photosEntites
    }
    
    static func fetchRequest(for photoId: Int64) -> NSFetchRequest<PhotoEntity> {
        let fetchRequest = NSFetchRequest<PhotoEntity>(entityName: "PhotoEntity")
        fetchRequest.predicate = NSPredicate(format: "id == %d", photoId)
        return fetchRequest
    }
}

extension NSManagedObject {
    // Override default init to ensure entities are inserted into the correct context:
    // https://stackoverflow.com/questions/51851485/multiple-nsentitydescriptions-claim-nsmanagedobject-subclass/
    convenience init(context: NSManagedObjectContext) {
        let name = String(describing: type(of: self))
        let entity = NSEntityDescription.entity(forEntityName: name, in: context)!
        self.init(entity: entity, insertInto: context)
    }
}
