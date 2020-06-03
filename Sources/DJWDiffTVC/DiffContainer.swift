//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import DeepDiff


public protocol DiffDataP {
    var getHashValue:Int {get}
}




public struct DiffContainer:DiffAware, Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
    public var diffData:DiffDataP?
    public var items:[DiffContainer] = []
    
    // MARK: - Config
    public var reuseID:String = ""
    public var height:CGFloat? = 44
    
    // MARK: - init
    public init(diffData:DiffDataP? = nil, reuseID:String = "") {
        self.diffData = diffData
        self.reuseID = reuseID
    }
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffContainer, rhs: DiffContainer) -> Bool {
        return
            lhs.diffData?.getHashValue == rhs.diffData?.getHashValue &&
            lhs.items == rhs.items
    }
    
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffData?.getHashValue)
    }
}
