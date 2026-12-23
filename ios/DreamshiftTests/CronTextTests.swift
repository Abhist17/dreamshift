import XCTest
@testable import Dreamshift

/// A Bot's wake-up schedule in a few words (BotSheet.swift CronText; Android BotRules.cronWords runs the same cases).
final class CronTextTests: XCTestCase {
    func testPlainSchedules() {
        XCTAssertEqual(CronText.words("0 7 * * *"), "Every day 07:00")
        XCTAssertEqual(CronText.words("0 9 * * 1-5"), "Weekdays 09:00")
        XCTAssertEqual(CronText.words("*/30 * * * *"), "Every 30 min")
        XCTAssertEqual(CronText.words("5 * * * *"), "Every hour at :05")
        XCTAssertEqual(CronText.words("15 */2 * * *"), "Every 2 h at :15")
        XCTAssertEqual(CronText.words("0 17 * * 5"), "Fri 17:00")
    }

    /// A step of 1 is every hour; every few minutes or hours on some days only shows the line as it is.
    func testStepsOnSomeDays() {
        XCTAssertEqual(CronText.words("0 */1 * * *"), "Every hour at :00")
        XCTAssertEqual(CronText.words("0 */2 * * 1-5"), "0 */2 * * 1-5")
        XCTAssertEqual(CronText.words("30 * * * 1-5"), "30 * * * 1-5")
        XCTAssertEqual(CronText.words("*/30 * * * 6"), "*/30 * * * 6")
    }

    /// A step that does not divide the hour or the day leaves uneven gaps: the line shows as it is.
    func testUnevenSteps() {
        XCTAssertEqual(CronText.words("*/45 * * * *"), "*/45 * * * *")
        XCTAssertEqual(CronText.words("0 */5 * * *"), "0 */5 * * *")
        XCTAssertEqual(CronText.words("*/0 * * * *"), "*/0 * * * *")
        XCTAssertEqual(CronText.words("*/20 * * * *"), "Every 20 min")
        XCTAssertEqual(CronText.words("0 */6 * * *"), "Every 6 h at :00")
    }
}
