//
//  MoneyLabUITests.swift
//  MoneyLabUITests
//
//  Created by Mousa, Anastasia on 2/12/26.
//

import XCTest

final class MoneyLabUITests: XCTestCase {
    
    func testDashboardDisplaysMainSections() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["MoneyLab"].exists)
        XCTAssertTrue(app.staticTexts["Balance"].exists)
        XCTAssertTrue(app.staticTexts["Income"].exists)
        XCTAssertTrue(app.staticTexts["Expenses"].exists)
        XCTAssertTrue(app.staticTexts["Recent Transactions"].exists)
    }
}
