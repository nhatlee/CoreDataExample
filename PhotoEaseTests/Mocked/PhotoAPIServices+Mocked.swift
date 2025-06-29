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
    let dataMocked: [PhotoModel]
    
    init(isMockedSuccess: Bool = true, dataMocked: [PhotoModel] = []) {
        self.isMockedSuccess = isMockedSuccess
        self.dataMocked = dataMocked
    }
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        guard isMockedSuccess else {
            throw MockedAPIError.fooError
        }
        if dataMocked.isEmpty {
            return PhotoModel.mocked
        }
        return dataMocked
    }
}
