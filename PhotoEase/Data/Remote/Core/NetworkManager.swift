//
//  NetworkManager.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation
import Alamofire
import OSLog

enum NetworkErrorCode: Int {
    case unauthorized = 401
    case serverError = 500
}

final class NetworkManager {
    private let logger = Logger(subsystem: "com.slasify.PhotoEase", category: "NetworkManager")
    static let shared = NetworkManager()
    
    private lazy var session: Session = {
        let config = URLSessionConfiguration.af.default
        config.timeoutIntervalForRequest = 60
        return Session(configuration: config)
    }()
    
    func fetch<T: Decodable>(_ router: APIRouter) async throws(NetworkError) -> T {
        #if DEBUG
        logger.debug("Fetch mocked data.")
        return parseMockedData()
        #else
        
        let response = await session.request(router)
            .validate()
            .serializingDecodable(T.self)
            .response
        switch response.result {
        case .success(let result):
            return result
        case .failure(let error):
            logger.debug("Fetch data failure: \(error)")
            guard let afError = error.asAFError else {
                throw NetworkError.serverError
            }
            switch afError {
            case .responseSerializationFailed(reason: .decodingFailed):
                throw NetworkError.decodeFailed
            default:
                let statusCode = response.response?.statusCode ?? (afError.responseCode ?? NetworkErrorCode.serverError.rawValue)
                if statusCode == NetworkErrorCode.unauthorized.rawValue {
                    throw .unauthorized
                }
                throw NetworkError.serverError
            }
        }
        #endif
    }
    
    /// When call real api many time we'll reach the rate limit
    /// So we mocked data while testing
    func parseMockedData<T: Decodable>() -> T {
        let url = Bundle.main.url(forResource: "PhotosMocked", withExtension: "json")!
        let data = try! Data(contentsOf: url)
        let decoder = JSONDecoder()
        let jsonData = try! decoder.decode(T.self, from: data)
        return jsonData
    }
}
