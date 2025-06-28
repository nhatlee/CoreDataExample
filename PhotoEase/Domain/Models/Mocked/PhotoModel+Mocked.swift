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
            url: "https://via.placeholder.com/600/92c952",
            thumbnailUrl: "https://via.placeholder.com/150/92c952"
        ),
        .init(
            albumId: 1,
            id: 2,
            title: "reprehenderit est deserunt velit ipsam",
            url: "https://via.placeholder.com/600/771796",
            thumbnailUrl: "https://via.placeholder.com/150/771796"
        )
    ]
}
