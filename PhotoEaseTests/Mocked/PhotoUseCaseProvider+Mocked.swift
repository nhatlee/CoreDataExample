//
//  PhotoUseCaseProvider+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

class PhotoUseCaseProviderMocked: PhotoUseCaseProvider {
    private let photoRepository: PhotoRepository
    init(photoRepository: PhotoRepository) {
        self.photoRepository = photoRepository
    }
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        try await photoRepository.fetchPhotos()
    }
}
