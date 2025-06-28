//
//  PhotoModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

struct PhotoModel: Decodable, DataBaseConvertible {
    let albumId: Int64
    let id: Int64
    let title: String
    let url: String
    let thumbnailUrl: String
    
    // The keys must have the same name as the attributes of the PhotoDB entity.
    var dictionaryValue: [String: Any] {
        [
            "albumId": albumId,
            "id": id,
            "title": title,
            "url": url,
            "thumbnailUrl": thumbnailUrl
        ]
    }
}
