//
//  File.swift
//  
//
//  Created by dejaWorks on 03/06/2020.
//

import Foundation

public struct BaseDiffData:DiffDataP, Hashable{
    
    // MARK: - data
    var title:String = ""

    
    // MARK: - init
    init(title:String) {
        self.title = title
    }
    
    // MARK: - compare
    public var getHashValue: Int {return hashValue}
    public static func == (lhs: BaseDiffData, rhs: BaseDiffData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(title)
    }
}
