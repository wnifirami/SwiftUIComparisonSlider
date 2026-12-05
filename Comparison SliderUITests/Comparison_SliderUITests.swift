import XCTest

final class Comparison_SliderUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    // MARK: - Launch

    func testNavigationTitleIsVisible() {
        XCTAssertTrue(app.navigationBars["Comparison Slider"].exists)
    }

    // MARK: - Sheet flow

    func testThemeButtonOpensConfigurationSheet() {
        app.buttons["Theme"].tap()
        XCTAssertTrue(app.navigationBars["Configuration"].waitForExistence(timeout: 2))
    }

    func testDoneButtonDismissesConfigurationSheet() {
        app.buttons["Theme"].tap()
        _ = app.navigationBars["Configuration"].waitForExistence(timeout: 2)
        app.buttons["Done"].tap()
        XCTAssertTrue(app.navigationBars["Comparison Slider"].waitForExistence(timeout: 2))
    }

    // MARK: - Toggle state

    func testHandleToggleIsOnByDefault() {
        app.buttons["Theme"].tap()
        let toggle = app.switches["Handle"]
        _ = toggle.waitForExistence(timeout: 2)
        XCTAssertEqual(toggle.value as? String, "1")
    }

    func testTogglingHandleChangesItsState() {
        app.buttons["Theme"].tap()
        let toggle = app.switches["Handle"]
        _ = toggle.waitForExistence(timeout: 2)
        tapSwitchControl(toggle)
        XCTAssertEqual(toggle.value as? String, "0")
    }

    // MARK: - Preset selection

    func testSelectingOceanPresetShowsCheckmark() {
        app.buttons["Theme"].tap()
        let ocean = app.buttons["Ocean"]
        _ = ocean.waitForExistence(timeout: 2)
        ocean.tap()
        XCTAssertTrue(ocean.isSelected)
    }

    // MARK: - Helpers

    // Tapping a Toggle's centre hits its label, which does not flip the switch on iOS 26.
    private func tapSwitchControl(_ toggle: XCUIElement) {
        toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.95, dy: 0.5)).tap()
    }
}
