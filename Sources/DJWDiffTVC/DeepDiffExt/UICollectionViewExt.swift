//
//  CVCExt.swift
//  DeepDiffDemo
//
//  Created by dejaWorks on 10/11/2018.
//  Copyright © 2018 Hyper Interaktiv AS. All rights reserved.
//

import UIKit
import DeepDiff

public extension UICollectionView {
    
    /// Animate reload in a batch update
    ///
    /// - Parameters:
    ///   - changes: The changes from diff
    ///   - section: The section that all calculated IndexPath belong
    ///   - completion: Called when operation completes
    public func reloadSection<T: Hashable>(
        changes: [Change<T>],
        completion: ((Bool) -> Void)? = nil) {
    
    
        
        let changesWithIndexSet = IndexSetConverter().convert(changes: changes)
        
        // reloadRows needs to be called outside the batch
        
        performBatchUpdates({
            internalBatchUpdates(changesWithIndexSet: changesWithIndexSet)
        }, completion: { finished in
            completion?(finished)
        })
        
        reloadSections(changesWithIndexSet.replaces)

    }
    
    
    // MARK: - Helper
    private func internalBatchUpdates(changesWithIndexSet: ChangeWithIndexSet) {
        if changesWithIndexSet.deletes.count > 0 {
            deleteSections(changesWithIndexSet.deletes)
        }
        
        if changesWithIndexSet.inserts.count > 0 {
            insertSections(changesWithIndexSet.inserts)
        }
        
        
        if changesWithIndexSet.moves.count > 0 {
            changesWithIndexSet.moves.executeIfPresent {
                $0.forEach { move in
                    moveSection(move.from, toSection: move.to)
                }
            }
        }
        
        
        
    }
}
