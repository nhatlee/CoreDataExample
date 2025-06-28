//
//  PhotoRepository.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
protocol PhotoRepository {
    func fetchPhotos() async throws -> [PhotoModel]
}

final class PhotoRepositoryImplement: PhotoRepository {
    let remote: PhotoAPIServices
    init(remote: PhotoAPIServices) {
        self.remote = remote
    }
    
    func fetchPhotos() async throws -> [PhotoModel] {
        try await remote.fetchPhotoList()
    }
}
