//
//  PhotoAlertTests.swift
//  PhotoEaseTests
//
//  Created by Alex on 30/6/25.
//

import Testing
@testable import PhotoEase

struct PhotoAlertTests {
    @Test("Test photo alerts", arguments: [
        PhotoAlert.fetchPhotoFailed(message: "Network error"),
        PhotoAlert.confirmRemovedFavorite(confirmedAction: {})
    ])
    func testFetchPhotosFailed(alert: PhotoAlert) async throws {
        switch alert {
        case .fetchPhotoFailed(let message):
            #expect(alert.title == "Error")
            #expect(message == "Network error")
            #expect(alert.buttons.count == 1)
            #expect(alert.buttons[0].title == "Close")
        case .confirmRemovedFavorite:
            #expect(alert.title == "")
            #expect(alert.subtitle == "Are you sure to\ndislike this photo?")
            #expect(alert.buttons.count == 2)
            #expect(alert.buttons[0].title == "Cancel")
            #expect(alert.buttons[1].title == "Sure")
        }
    }

}
