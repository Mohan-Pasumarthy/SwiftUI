//
//  ContentViewModel.swift
//  Youtube
//
//  Created by Mohan Pasumarthy on 31/01/26.
//

import Foundation


public struct MySwap {
    
    public init () {
        
    }
    
    public func swapTwoValues<T>(val1 : inout T, val2 : inout T) {
        var tempVar: T = val1
        val1 = val2
        val2 = tempVar
    }
}
