//
//  PhotoRepository+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

class PhotoRepositoryMocked: PhotoRepository {
    let remote: PhotoAPIServices
    init(remote: PhotoAPIServices) {
        self.remote = remote
    }
    
    func fetchPhotos() async throws -> [PhotoEase.PhotoModel] {
        try await remote.fetchPhotoList()
    }
    
    
}
