//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import DeepDiff

public protocol DiffData {
    var getHashValue:Int {get}
}


public class DiffContainer:Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
//    public var title = ""
    public var diffData:DiffData?
    public var items:[DiffContainer] = []
    
    // MARK: - Config
    public var selectable:Bool = true
    public var reuseID = ""
    public var height:CGFloat = 44
    
    // MARK: - init
    public init(diffData:DiffData? = nil) {
        self.diffData = diffData
    }
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffContainer, rhs: DiffContainer) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffData?.getHashValue)
    }
    
}
