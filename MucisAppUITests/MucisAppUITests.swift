import XCTest

final class MucisAppUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testSearchDisplaysMockedResults() {
        let app = XCUIApplication()
        app.launchArguments.append("UI_TESTING")
        app.launch()

        let searchField = app.textFields["search_input"]
        XCTAssertTrue(searchField.waitForExistence(timeout: 3))

        searchField.tap()
        searchField.typeText("weeknd\n")

        XCTAssertTrue(app.staticTexts["Blinding Lights"].waitForExistence(timeout: 3))
    }

    func testLikedSongAppearsInLibrary() {
        let app = XCUIApplication()
        app.launchArguments.append("UI_TESTING")
        app.launch()

        let searchField = app.textFields["search_input"]
        XCTAssertTrue(searchField.waitForExistence(timeout: 3))
        searchField.tap()
        searchField.typeText("weeknd\n")

        let likeButton = app.buttons["song_row_like_1"]
        XCTAssertTrue(likeButton.waitForExistence(timeout: 3))
        likeButton.tap()

        app.tabBars.buttons["Library"].tap()

        XCTAssertTrue(app.staticTexts["Blinding Lights"].waitForExistence(timeout: 3))
    }
}
