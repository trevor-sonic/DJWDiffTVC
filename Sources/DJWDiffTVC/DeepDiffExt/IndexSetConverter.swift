//
//  IndexSetConverter.swift
//  DeepDiffDemo
//
//  Created by dejaWorks on 10/11/2018.
//  Copyright © 2018 Hyper Interaktiv AS. All rights reserved.
//

import UIKit
import DeepDiff

public struct ChangeWithIndexSet {
    
    public let inserts: IndexSet
    public let deletes: IndexSet
    public let replaces: IndexSet
    public let moves: [(from: Int, to: Int)]
    
    public init(
        inserts: IndexSet,
        deletes: IndexSet,
        replaces:IndexSet,
        moves: [(from: Int, to: Int)]) {
        
        self.inserts = inserts
        self.deletes = deletes
        self.replaces = replaces
        self.moves = moves
    }
}

public class IndexSetConverter {
    
    public init() {
        
    }
    
    public func convert<T>(changes: [Change<T>]) -> ChangeWithIndexSet {
        //let inserts = changes.compactMap({ $0.insert }).map({ $0.index.toIndexSet() })
        
        let minsertSet = NSMutableIndexSet()
        let _ = changes.compactMap({ $0.insert }).map({ $0.index }).forEach(minsertSet.add)
        let insertSet = IndexSet.init(minsertSet)
        
        
        let mdeleteSet = NSMutableIndexSet()
        let _ = changes.compactMap({ $0.delete }).map({ $0.index }).forEach(mdeleteSet.add)
        let deleteSet = IndexSet.init(mdeleteSet)
        
        let mreplaceSet = NSMutableIndexSet()
        let _ = changes.compactMap({ $0.replace }).map({ $0.index }).forEach(mreplaceSet.add)
        let replaceSet = IndexSet.init(mreplaceSet)
        
        
        
        let moves = changes.compactMap({ $0.move }).map({
            (
                from: $0.fromIndex,
                to: $0.toIndex
            )
        })
        
        print("🧠insert: \(insertSet.count)  delete: \(deleteSet.count) replace: \(replaceSet.count)  moves: \(moves.count)")
        
        return ChangeWithIndexSet(inserts: insertSet,
                                  deletes: deleteSet,
                                  replaces: replaceSet,
                                  moves: moves)
        
        
//        return ChangeWithIndexSet(
//            inserts: inserts,
//            deletes: deletes,
//            replaces: replaces,
//            moves: moves
//        )
    }
}

//extension Int {
//    fileprivate func toIndexSet() -> IndexSet {
//        return IndexSet(integer: self)
//    }
//}
