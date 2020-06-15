//
//  UITableViewExt.swift
//  
//
//  Created by dejaWorks on 02/06/2020.
//

import UIKit
import DeepDiff

public extension UITableView {
    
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
        
        
        if #available(iOS 11.0, *) {
            performBatchUpdates({
                internalBatchUpdates(changesWithIndexSet: changesWithIndexSet)
            }, completion: { finished in
                completion?(finished)
            })
        } else {
            
            self.beginUpdates()
            internalBatchUpdates(changesWithIndexSet: changesWithIndexSet)
            completion?(true)
            self.endUpdates()
        }
        
        reloadSections(changesWithIndexSet.replaces, with: .automatic)

    }
    
    
    // MARK: - Helper
    private func internalBatchUpdates(changesWithIndexSet: ChangeWithIndexSet) {
        if changesWithIndexSet.deletes.count > 0 {
            deleteSections(changesWithIndexSet.deletes, with: .automatic)
        }
        
        if changesWithIndexSet.inserts.count > 0 {
            insertSections(changesWithIndexSet.inserts, with: .automatic)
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
