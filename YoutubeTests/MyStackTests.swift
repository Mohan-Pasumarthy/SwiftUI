//
//  MyStackTests.swift
//  YoutubeTests
//
//  Created by Mohan Pasumarthy on 31/01/26.
//

import Foundation
import XCTest
import Youtube


class MyStackTests: XCTestCase {
    var iStack: MyStack<Int>!
    var sStack: MyStack<String>!
    
    override func setUp() {
        iStack = MyStack<Int>()
        sStack = MyStack<String>()
    }
    
    override func tearDown() {
        iStack = nil
        sStack = nil
    }
    
    
    func test_IntegerStackEmpty() {
        // Assert
        let result = iStack.topItem
        XCTAssertNil(result, "Stack should be empty")
    }
    
    func test_AppendTwoIntegers() {
        //Action
        iStack.push(element: 10)
        iStack.push(element: 20)
        
        //Assert
        let result = iStack.topItem
        XCTAssertEqual(result, 20, "Top item should be 20")
    }
    
    func test_removeOneInteger() {
        //Action
        iStack.push(element: 10)
        iStack.push(element: 20)
        iStack.pop()
                
        //Assert
        let result = iStack.topItem
        XCTAssertEqual(result, 10, "Top item should be 10")
    }
    
    func test_removeoneIntegerFromEmptyStack() {
        //Action
        iStack.push(element: 10)
        iStack.push(element: 20)
        iStack.pop()
        iStack.pop()
        
        //Assert
        let result = iStack.topItem
        XCTAssertNil(result, "top item should be nil")
    }
    
    
    
    func test_StringStackEmpty() {
        //Assert
        let result = sStack.topItem
        XCTAssertNil(result, "Stack should be empty")
    }
    
    func test_AppendTwoStrings() {
        //Action
        sStack.push(element: "sample1")
        sStack.push(element: "sample2")
        
        //Assert
        let result = sStack.topItem
        XCTAssertEqual(result, "sample2", "Top item should be sample2")
    }
    
    func test_removeOneString() {
        //Action
        sStack.push(element: "sample1")
        sStack.push(element: "sample2")
        sStack.pop()
        
        //Assert
        let result = sStack.topItem
        XCTAssertEqual(result, "sample1", "Top item should be sample1")
    }
    
    func test_removeoneStringFromEmptyStack() {
        //Action
        sStack.push(element: "sample1")
        sStack.push(element: "sample2")
        sStack.pop()
        sStack.pop()
        
        //Assert
        let result = sStack.topItem
        XCTAssertNil(result, "top item should be nil")
    }
}
