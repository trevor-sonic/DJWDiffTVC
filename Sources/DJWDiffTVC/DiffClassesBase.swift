//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import DeepDiff

public protocol DiffableDataP {
    
    var items:[DiffableDataP] {get set}
    var reuseID:String   {get set}
    var height:CGFloat?  {get set}
    
    
 typealias DiffId = String
    var diffId: DiffId { get }
//    static func compareContent(_ a: Self, _ b: Self) -> Bool
}
public class DiffableData:DiffableDataP, DiffAware, Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
    public var items:[DiffableDataP] = []
    
    // MARK: - Config
    public var reuseID = ""
    public var height:CGFloat?
    
    // MARK: - init
    public init() {}
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffableData, rhs: DiffableData) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffId)
    }
}
