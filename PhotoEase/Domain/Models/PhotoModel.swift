//
//  PhotoModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
private struct PhotoConstants {
    static let imageHost = "dummyimage.com"
}

struct PhotoModel: Decodable, DataBaseConvertible {
    let albumId: Int64
    let id: Int64
    let title: String
    let url: String
    let thumbnailUrl: String
    
    // The keys must have the same name as the attributes of the PhotoDB entity.
    //https://via.placeholder.com/150/1673fc to https://via.placeholder.com/150/1673fc
    //
    var dictionaryValue: [String: Any] {
        [
            "albumId": albumId,
            "id": id,
            "title": title,
            "url": url.updateHost(),
            "thumbnailUrl": thumbnailUrl.updateHost()
        ]
    }
}

private extension String {
    func updateHost() -> String {
        guard var components = URLComponents(string: self) else {
            return self
        }
        components.host = PhotoConstants.imageHost
        return components.url?.absoluteString ?? self
    }
}
