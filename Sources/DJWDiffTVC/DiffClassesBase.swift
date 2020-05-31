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
public class DiffSection: Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString

    // MARK: - Data
//    public var title = ""
    public var diffData:DiffData?
    public var items:[DiffItem] = []
    
    // MARK: - Config
    public var selectable:Bool = true
    public var reuseID = ""
    public var height:CGFloat = 44
    public var isHeaderVisible:Bool = true
    
    
    // MARK: - init
    public init(diffData:DiffData? = nil) {
        self.diffData = diffData
    }
    
    // MARK: - Hasable
    public static func == (lhs: DiffSection, rhs: DiffSection) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffData?.getHashValue)
    }
}



public class DiffItem:Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
//    public var title = ""
    public var diffData:DiffData?
    
    // MARK: - Config
    public var selectable:Bool = true
    public var reuseID = ""
    public var height:CGFloat = 44
    
    // MARK: - init
    public init(diffData:DiffData? = nil) {
        self.diffData = diffData
    }
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffItem, rhs: DiffItem) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffData?.getHashValue)
    }
    
    
    
    //    // MARK: - Encode
    //    public func encode(with coder: NSCoder) {
    //        coder.encode(title, forKey: "title")
    //    }
    //
    //    // MARK: - Decode
    //    public required init?(coder: NSCoder) {
    //        title = coder.decodeObject(forKey: "title") as? String ?? ""
    //    }
    //
    //    static func == (lhs: DiffItem, rhs: DiffItem) -> Bool {
    //        return lhs.hashValue == rhs.hashValue
    //    }
    //    func hash(into hasher: inout Hasher) {
    //        hasher.combine(title)
    //
    //    }
}
