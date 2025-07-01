//
//  DatabaseErrorTests.swift
//  PhotoEaseTests
//
//  Created by Alex on 1/7/25.
//

import Testing
@testable import PhotoEase

struct DatabaseErrorTests {
    @Test("Test database errors", arguments: [
        DatabaseError.missingData,
        DatabaseError.batchInsertError,
        DatabaseError.persistentHistoryChangeError,
    ])
    func testDatabseErrors(error: DatabaseError) async throws {
        switch error {
            case .missingData:
            #expect("Data is empty." == error.localizedDescription)
        case .batchInsertError:
            #expect("Failed to execute a batch insert request." == error.localizedDescription)
        case .persistentHistoryChangeError:
            #expect("Failed to execute a persistent history change request." == error.localizedDescription)
        }
    }
}
