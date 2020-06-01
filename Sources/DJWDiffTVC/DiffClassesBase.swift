//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import DeepDiff

//public protocol DiffableDataP {
//
//    var items:[DiffableDataP] {get set}
//    var reuseID:String   {get set}
//    var height:CGFloat?  {get set}
//
//}
open class DiffableData:DiffAware, Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
    public var items:[DiffableData] = []
    
    // MARK: - Config
    open var reuseID:String {return ""}
    open var height:CGFloat? {return nil}
    
    // MARK: - init
    public init() {}
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffableData, rhs: DiffableData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    open func hash(into hasher: inout Hasher) {
         hasher.combine(diffId)
    }
}
