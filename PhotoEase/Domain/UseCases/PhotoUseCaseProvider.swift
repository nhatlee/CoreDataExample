//
//  FetchPhotoListUseCase.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
protocol PhotoUseCaseProvider {
    func fetchPhotoList() async throws -> [PhotoModel]
}

final class PhotoUseCaseProviderImplement: PhotoUseCaseProvider {
    private let photoRepository: PhotoRepository
    
    init(photoRepository: PhotoRepository) {
        self.photoRepository = photoRepository
    }
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        try await photoRepository.fetchPhotos()
    }
}
