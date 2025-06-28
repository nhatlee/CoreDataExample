//
//  PhotoAPIServices.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
protocol PhotoAPIServices {
    func fetchPhotoList() async throws -> [PhotoModel]
}

final class PhotoAPIServicesImplement: PhotoAPIServices {
    let networkManager = NetworkManager.shared
    
    func fetchPhotoList() async throws -> [PhotoModel] {
        PhotoModel.mocked
//        try await networkManager.fetch(PhotosRequest.fetchPhotoList)
    }
}
