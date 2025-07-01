//
//  NetworkError.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

enum NetworkError: LocalizedError, CaseIterable {
    case unauthorized
    case serverError
    case invalidURL
    case decodeFailed
    
    var errorDescription: String? {
        switch self {
        case .unauthorized:
            return "Unauthorized access, please check your token!"
        case .serverError:
            return "Server error, please retry later!"
        case .invalidURL:
            return "Invalid URL!"
        case .decodeFailed:
            return "Decode failed, please check your data model"
        }
    }
}
