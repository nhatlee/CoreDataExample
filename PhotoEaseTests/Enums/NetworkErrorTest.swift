//
//  NetworkError.swift
//  PhotoEase
//
//  Created by Alex on 1/7/25.
//


import Testing
@testable import PhotoEase

struct NetworkErrorTests {
    @Test("Test network errors", arguments: NetworkError.allCases)
    func testNetworkErrors(error: NetworkError) async throws {
        switch error {
        case .unauthorized:
            #expect(error.localizedDescription == "Unauthorized access, please check your token!")
        case .serverError:
            #expect(error.localizedDescription == "Server error, please retry later!")
        case .invalidURL:
            #expect(error.localizedDescription == "Invalid URL!")
        case .decodeFailed:
            #expect(error.localizedDescription == "Decode failed, please check your data model")
        }
    }

}
