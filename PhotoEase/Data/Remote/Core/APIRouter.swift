//
//  APIRouter.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import Alamofire

protocol APIRouter: URLRequestConvertible {
    var host: String { get }
    var path: String { get }
    var headers: [String: String] { get }
    var method: HTTPMethod { get }
}

extension APIRouter {
    var headers: [String: String] {
        [
            "Content-Type":"application/json",
            "Accept": "application/json",
            "Accept-Encoding": "gzip, deflate, br",
            "Connection": "keep-alive"
        ]
    }
    
    func asURLRequest() throws -> URLRequest {
        var components = URLComponents()
        components.scheme = "https"
        components.host = host
        components.path = path
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        var request = URLRequest(url: url)
        request.method = method
        if !headers.isEmpty {
            headers.forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }
        }
        return request
    }
}
