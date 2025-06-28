//
//  PhotoAPIServices+Mocked.swift
//  PhotoEaseTests
//
//  Created by Alex on 28/6/25.
//

import Foundation
@testable import PhotoEase

enum MockedAPIError: Error, LocalizedError {
    case fooError
    
    var errorDescription: String? {
        return "Mocked fetch photos api failed"
    }
}

class PhotoAPIServicesMocked: PhotoAPIServices {
    let isMockedSuccess: Bool
    
    init(isMockedSuccess: Bool = true) {
        self.isMockedSuccess = isMockedSuccess
    }
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        if isMockedSuccess {
           return PhotoModel.mocked
        }
        throw MockedAPIError.fooError
    }
}
