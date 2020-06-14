//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import Foundation

public struct BaseDiffData:Hashable{
    
    // MARK: - data
    public var title:String = ""

    
    // MARK: - init
    public init(title:String) {
        self.title = title
    }
    
    // MARK: - compare
    public static func == (lhs: BaseDiffData, rhs: BaseDiffData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(title)
    }
}
