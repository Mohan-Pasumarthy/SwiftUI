//
//  MyStack.swift
//  Youtube
//
//  Created by Mohan Pasumarthy on 31/01/26.
//

import Foundation

public struct MyStack<Element> {
    
    var item:[Element] = []
    
    public init() {
        
    }
    
    public mutating func push(element: Element) {
        item.append(element)
    }
    
    public mutating func pop() {
        if item.count > 0 {
            item.removeLast()
        }
    }
    
    public var topItem: Element? {
        return item.isEmpty ? nil : item.last
    }
}
