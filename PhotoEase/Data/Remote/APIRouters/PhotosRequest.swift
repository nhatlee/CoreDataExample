//
//  PhotosRequest.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import Alamofire

struct Constants {
    static let photoListHostUrl = "jsonplaceholder.typicode.com"
}

enum PhotosRequest {
    case fetchPhotoList
}

extension PhotosRequest: APIRouter {
    var host: String {
        Constants.photoListHostUrl
    }
    
    var path: String {
        switch self {
        case .fetchPhotoList:
            return "/photos"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .fetchPhotoList:
            return .get
        }
    }
}
