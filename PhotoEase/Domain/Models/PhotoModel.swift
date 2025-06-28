//
//  PhotoModel.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

struct PhotoModel: Encodable {
    let albumId: Int
    let id: Int
    let title: String
    let url: String
    let thumbnailUrl: String
}
