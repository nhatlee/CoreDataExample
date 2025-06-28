//
//  PhotoModel+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

extension PhotoModel {
    static let mocked: [PhotoModel] = [
        .init(
            albumId: 1,
            id: 1,
            title: "ab necessitatibus est laudantium ipsam est sed",
            url: "https://via.placeholder.com/600/1673fc",
            thumbnailUrl: "https://via.placeholder.com/150/1673fc"
        ),
        .init(
            albumId: 1,
            id: 2,
            title: "ab necessitatibus est laudantium ipsam est sed",
            url: "https://via.placeholder.com/600/1673fc",
            thumbnailUrl: "https://via.placeholder.com/150/1673fc"
        ),
        .init(
            albumId: 2,
            id: 3,
            title: "ab necessitatibus est laudantium ipsam est sed",
            url: "https://via.placeholder.com/600/1673fc",
            thumbnailUrl: "https://via.placeholder.com/150/1673fc"
        ),
        .init(
            albumId: 2,
            id: 4,
            title: "ab necessitatibus est laudantium ipsam est sed",
            url: "https://via.placeholder.com/600/1673fc",
            thumbnailUrl: "https://via.placeholder.com/150/1673fc"
        ),
        .init(
            albumId: 2,
            id: 5,
            title: "ab necessitatibus est laudantium ipsam est sed",
            url: "https://via.placeholder.com/600/1673fc",
            thumbnailUrl: "https://via.placeholder.com/150/1673fc"
        )
    ]
}
