//
//  File.swift
//  
//
//  Created by dejaWorks on 29/05/2020.
//

import UIKit
import DeepDiff







public struct DiffContainer:DiffAware, Hashable{
    
    // MARK: - ID
    public typealias DiffId = String
    public var diffId: DiffId = UUID().uuidString
    
    
    // MARK: - Data
    public var diffData:AnyHashable?
    public var items:[DiffContainer] = []
    
    // MARK: - Config
    public var reuseID:String = ""
    public var height:CGFloat? //= 44
    public var isSelectable:Bool = true
    
    // MARK: - init
    public init(
        diffData:AnyHashable? = nil,
        reuseID:String = "",
        height: CGFloat? = nil) {
        
        self.diffData = diffData
        self.reuseID = reuseID
        self.height = height
    }
    
    
    // MARK: - Hasable
    public static func == (lhs: DiffContainer, rhs: DiffContainer) -> Bool {
        return
            lhs.diffId == rhs.diffId &&
            lhs.diffData == rhs.diffData &&
            lhs.items == rhs.items
    }
    
    public func hash(into hasher: inout Hasher) {
         hasher.combine(diffData)
    }
}
