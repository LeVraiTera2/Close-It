import XCTest
@testable import J1

final class PercentageTests: XCTestCase {
    func testPercentageRounding() {
        XCTAssertEqual(PercentageFormatter.percentage(1, total: 3), 33)
    }
    func testZeroDivision() {
        XCTAssertEqual(PercentageFormatter.percentage(1, total: 0), 0)
    }
}
