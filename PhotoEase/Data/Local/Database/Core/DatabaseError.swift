//
//  DatabaseError.swift
//  PhotoEase
//
//  Created by Alex on 28/6/25.
//

import Foundation

enum DatabaseError {
    case missingData
    case batchInsertError
    case persistentHistoryChangeError
}

extension DatabaseError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .missingData:
            return NSLocalizedString("Data is empty.", comment: "")
        case .batchInsertError:
            return NSLocalizedString("Failed to execute a batch insert request.", comment: "")
        case .persistentHistoryChangeError:
            return NSLocalizedString("Failed to execute a persistent history change request.", comment: "")
        }
    }
}
