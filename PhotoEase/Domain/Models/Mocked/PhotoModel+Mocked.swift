//
//  PhotoModel+Mocked.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
extension PhotoModel {
    static let mocked: [PhotoModel] = [
        .init(
            albumId: 1,
            id: 1,
            title: "accusamus beatae ad facilis cum similique qui sunt",
            url: "https://dummyimage.com/600/92c952",
            thumbnailUrl: "https://dummyimage.com/150/92c952"
        ),
        .init(
            albumId: 1,
            id: 2,
            title: "reprehenderit est deserunt velit ipsam",
            url: "https://dummyimage.com/600/771796",
            thumbnailUrl: "https://dummyimage.com/150/771796"
        )
    ]
}

extension PhotoModel {
    func asMockedPhotoEntity() -> PhotoEntity {
        let entity = PhotoEntity()
        entity.albumId = albumId
        entity.id = id
        entity.title = title
        entity.url = url
        entity.thumbnailUrl = thumbnailUrl
        return entity
    }
}
