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
    func fetchPhotos() async throws -> [PhotoModel] {
        PhotoModel.mocked
    }
}
