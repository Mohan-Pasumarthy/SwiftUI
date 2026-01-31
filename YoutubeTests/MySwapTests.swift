//
//  ContentViewModelTests.swift
//  YoutubeTests
//
//  Created by Mohan Pasumarthy on 31/01/26.
//

import Foundation
import XCTest
import Youtube

class MySwapTests: XCTestCase {
    
    var vm: MySwap!
    
    override func setUp() {
        vm = MySwap()
    }
    
    override func tearDown() {
        vm = nil
    }
    
    func test_swap_two_integers() {
        //Action
        var val1 = 10
        var val2 = 20
        vm.swapTwoValues(val1: &val1, val2: &val2)
        
        //Assert
        XCTAssertEqual(val1, 20, "val1 should be 20")
        XCTAssertEqual(val2, 10, "val2 should be 10")
    }
    
    func test_swap_two_strings() {
        var val1 = "Mohan"
        var val2 = "Sai"
        vm.swapTwoValues(val1: &val1, val2: &val2)
        XCTAssertEqual(val1, "Sai", "val1 should be Sai")
        XCTAssertEqual(val2, "Mohan", "val2 should be Mohan")
    }
    
    func test_swap_two_doubles() {
        var val1 = 22.345
        var val2 = 45.534
        vm.swapTwoValues(val1: &val1, val2: &val2)
        XCTAssertEqual(val1, 45.534, "val1 should be 45.534")
        XCTAssertEqual(val2, 22.345, "val2 should be 22.345")
    }
}
