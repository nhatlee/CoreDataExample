//
//  Constants.swift
//  PhotoEase
//
//  Created by Alex on 30/6/25.
//

struct Constants {
    static let photoListHostUrl = "jsonplaceholder.typicode.com"
    static let noPhotoMessage = "Photos not found."
    static let noFavoritePhotoMessage = "Favorite photos is empty."
    static let favoriteQueryString = "isFavorite == true"
    static let searchQueryString = "title CONTAINS[c] %@"
    static let combinedQueryString = "isFavorite == true AND title CONTAINS[c] %@"
}
