//
//  PhotosRequestTest.swift
//  PhotoEaseTests
//
//  Created by Alex on 1/7/25.
//

import Testing
@testable import PhotoEase
import Alamofire

struct PhotosRequestTest {
    @Test("Test photo request")
    func testPhotoRequestValidURL() async throws {
        let request = PhotosRequest.fetchPhotoList
        #expect(request.host == Constants.photoListHostUrl)
        #expect(request.path == "/photos")
        #expect(request.method == .get)
        let expectedHeader = [
            "Content-Type":"application/json",
            "Accept": "application/json",
            "Accept-Encoding": "gzip, deflate, br",
            "Connection": "keep-alive"
        ]
        #expect(request.headers == expectedHeader)
        let urlRequest = try request.asURLRequest()
        try #require(urlRequest.url?.absoluteString == "https://jsonplaceholder.typicode.com/photos")
    }
    
    enum MockedAPIRouter: APIRouter {
        case invalidRequet
        
        var host: String { "invalid host" }
        
        var path: String { "" }
        var method: Alamofire.HTTPMethod { .post }
    }
    
    @Test("Test invalid request")
    func testInvalidRequest() async throws {
        #expect(throws: NetworkError.invalidURL) {
            try MockedAPIRouter.invalidRequet.asURLRequest()
        }
    }
}
