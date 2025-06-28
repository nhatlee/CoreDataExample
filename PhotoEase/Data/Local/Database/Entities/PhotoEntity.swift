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
