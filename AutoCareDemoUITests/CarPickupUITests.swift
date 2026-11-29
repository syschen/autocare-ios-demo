import XCTest

final class CarPickupUITests: XCTestCase {
    func testCarPickupDetailScreenshot() throws {
        let app = XCUIApplication()
        app.launch()

        let tile = app.staticTexts["取车"]
        XCTAssertTrue(tile.waitForExistence(timeout: 10), "取车 tile not found on home screen")
        tile.tap()

        XCTAssertTrue(app.navigationBars["取车"].waitForExistence(timeout: 10), "取车 detail page did not appear")
        let body = app.staticTexts["这里是取车的静态占位页，暂无实际功能。"]
        XCTAssertTrue(body.waitForExistence(timeout: 10), "取车 detail body text not found")
        // Let the push transition finish before capturing.
        Thread.sleep(forTimeInterval: 1)

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "car-pickup-detail"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
