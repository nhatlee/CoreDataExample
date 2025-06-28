//
//  PhotoAPIServices+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

class PhotoAPIServicesMocked: PhotoAPIServices {
    let isMockedSuccess: Bool
    
    init(isMockedSuccess: Bool = true) {
        self.isMockedSuccess = isMockedSuccess
    }
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        if isMockedSuccess {
           return PhotoModel.mocked
        }
        throw URLError(.badServerResponse)
    }
}
