import XCTest

final class AnimalTests: AppTestCase {
    func testTappingAnAnimalShowsItsSound() throws {
        waitFor(app.staticTexts["Choose your animal"])
        try screenshot("animals")

        app.buttons["Play Lion sound"].tap()
        waitFor(app.staticTexts["Animal sound: Roar!!!"])
        try screenshot("lion")

        // The message goes away after the sound.
        waitFor(app.staticTexts["Choose your animal"])
    }
}
