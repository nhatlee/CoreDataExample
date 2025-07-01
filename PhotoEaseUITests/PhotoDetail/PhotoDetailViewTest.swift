//
//  PhotoDetailViewTest.swift
//  PhotoEaseUITests
//
//  Created by Alex on 1/7/25.
//

import XCTest
@testable import PhotoEase

final class PhotoDetailViewTest: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    /// Testing photo detail view with mocked isFavirite equal to `true`
    /// Find code mocked:
    /// `photo.isFavorite = index == 0`
    /// `static var preview: PhotoEntity { makePreviews(count: 1)[0] }`
    func testPhotoDetailView() throws {
        let app = XCUIApplication()
        app.launchArguments = ["UITest-PhotoDetail"]
        app.launch()
        let navigationTile = app.navigationBars["Photo Detail"].waitForExistence(timeout: 3)
        let photoImage = app.images["photoImage"]
        let photoTitle = app.staticTexts["Title: accusamus beatae ad facilis cum similique qui sunt 0"]
        let favoriteButtonView = app.descendants(matching: .any)["favoriteToggleButton"]
        let favoriteBarButton = favoriteButtonView.buttons.firstMatch
        XCTAssertTrue(navigationTile)
        XCTAssertTrue(photoImage.exists)
        XCTAssertTrue(photoTitle.exists)
        XCTAssertTrue(favoriteButtonView.exists)
        XCTAssertTrue(favoriteBarButton.exists)
        favoriteBarButton.tap()
        let customAlertView = app.alerts.firstMatch
        XCTAssertTrue(customAlertView.waitForExistence(timeout: 3))
        let alertCancelbutton = app.alerts.firstMatch.buttons["Cancel"]
        let alertSureButton = app.alerts.firstMatch.buttons["Sure"]
        XCTAssertTrue(alertCancelbutton.exists)
        XCTAssertTrue(alertSureButton.exists)
        
        /// Is favorite = true, tap the star button on navigation bar will show alert
        /// Cancel button tap
        alertCancelbutton.tap()
        let alertDisappearedWhenTapCancel = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "exists == false"),
            object: customAlertView
        )
        let cancelResult = XCTWaiter().wait(for: [alertDisappearedWhenTapCancel], timeout: 3)
        XCTAssertEqual(cancelResult, .completed, "Alert did not disappear after tapping Cancel")
        
        /// Sure button tap
        favoriteBarButton.tap()
        let confirmAlertShowAgain = app.alerts.firstMatch
        XCTAssertTrue(confirmAlertShowAgain.waitForExistence(timeout: 3))
        alertSureButton.tap()
        let alertDisappearedWhenTapSure = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "exists == false"),
            object: customAlertView
        )
        let sureResult = XCTWaiter().wait(for: [alertDisappearedWhenTapSure], timeout: 3)
        XCTAssertEqual(sureResult, .completed, "Alert did not disappear after tapping Sure")
        
        /// Now isFavorite = false(pressed sure button above remove the favorite),
        /// tap the star button on navigation bar will NOT show alert
        favoriteBarButton.tap()
        let optionalAlert = app.alerts.firstMatch
        XCTAssertFalse(optionalAlert.exists)
    }

    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
