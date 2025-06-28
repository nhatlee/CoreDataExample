//
//  NetworkError.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidResponse
    case unauthorized
    case serverError
    case badRequest
    case invalidURL
    case decodeFailed
    
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid response format!"
        case .unauthorized:
            return "Unauthorized access, please check your token!"
        case .serverError:
            return "Server error, please retry later!"
        case .badRequest:
            return "Bad request!"
        case .invalidURL:
            return "Invalid URL!"
        case .decodeFailed:
            return "Decode failed, please check your data model"
        }
    }
}
