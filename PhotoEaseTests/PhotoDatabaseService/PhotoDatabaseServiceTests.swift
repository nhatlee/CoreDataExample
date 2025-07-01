//
//  PhotoDatabaseServiceTests.swift
//  PhotoEaseTests
//
//  Created by Alex on 1/7/25.
//

import Testing
@testable import PhotoEase

@Suite(.serialized)
struct PhotoDatabaseServiceTests {
    let mockDatabaseManager = DataBaseManager.preview
    
    @Test("Test import empty data to database")
    func testImportEmptyDataToDatabase() async throws {
        let service: PhotoDatabaseService = PhotoDataBaseServiceImplement(manager: mockDatabaseManager)
        try await #require(throws: DatabaseError.missingData) {
            try await service.importPhotos(from: [])
        }
        let expectedPhotos = try mockDatabaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(expectedPhotos.count == 0)
    }
    
    @Test("Test import data to database")
    func testImportDataToDatabase() async throws {
        let service: PhotoDatabaseService = PhotoDataBaseServiceImplement(manager: mockDatabaseManager)
        try await service.importPhotos(from: PhotoModel.mocked)
        let expectedPhotos = try mockDatabaseManager.container.viewContext.fetch(PhotoEntity.fetchRequest())
        #expect(expectedPhotos.count == PhotoModel.mocked.count)
    }
}
